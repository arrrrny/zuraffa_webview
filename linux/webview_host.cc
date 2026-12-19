#include "webview_host.h"

#include <gtk/gtk.h>
#include <libsoup/soup.h>

#include <cstring>

#include "webview_async_ops.h"
#include "webview_gtk_signals.h"
#include "webview_host_internal.h"
#include "webview_json_utils.h"

using zuraffa_webview::ApplySettings;
using zuraffa_webview::ConnectViewSignals;
using zuraffa_webview::EvaluateJs;
using zuraffa_webview::HandleCookieCall;
using zuraffa_webview::HandleHistoryCall;
using zuraffa_webview::HandleStorageCall;
using zuraffa_webview::IntField;
using zuraffa_webview::JsString;
using zuraffa_webview::MapField;
using zuraffa_webview::ReplyDisposed;
using zuraffa_webview::ReplyError;
using zuraffa_webview::ReplyTake;
using zuraffa_webview::StringField;
using zuraffa_webview::StringListField;

WebViewHost::WebViewHost(FlMethodChannel* channel) : channel_(channel) {}

WebViewHost::~WebViewHost() {
  while (!views_.empty()) {
    DestroyView(views_.begin()->second);
  }
}

WebViewHost::View* WebViewHost::FindView(const std::string& id) {
  auto found = views_.find(id);
  return found == views_.end() ? nullptr : found->second;
}

void WebViewHost::DestroyView(View* view) {
  if (view == nullptr) return;
  views_.erase(view->id);
  if (view->cancellable != nullptr) {
    g_cancellable_cancel(view->cancellable);
    g_object_unref(view->cancellable);
    view->cancellable = nullptr;
  }
  if (view->web != nullptr) {
    g_signal_handlers_disconnect_by_data(view->web, view);
    g_object_unref(view->web);
    view->web = nullptr;
  }
  delete view;
}

void WebViewHost::Emit(const std::string& web_view_id, const gchar* type,
                       FlValue* payload) {
  g_autoptr(FlValue) args = fl_value_new_map();
  fl_value_set_string_take(args, "webViewId",
                          fl_value_new_string(web_view_id.c_str()));
  fl_value_set_string_take(args, "type", fl_value_new_string(type));
  fl_value_set_string_take(args, "payload",
                          payload != nullptr ? fl_value_ref(payload)
                                             : fl_value_new_map());
  fl_method_channel_invoke_method(channel_, "event", args, nullptr, nullptr,
                                  nullptr);
}

void WebViewHost::CreateView(FlMethodCall* call, FlValue* payload) {
  const std::string initial_url = StringField(payload, "initialUrl");
  const std::string settings_json = StringField(payload, "settingsJson");

  WebKitUserContentManager* manager = webkit_user_content_manager_new();
  WebKitWebView* web = WEBKIT_WEB_VIEW(
      webkit_web_view_new_with_user_content_manager(manager));
  g_object_unref(manager);  // the WebView holds its own reference
  ApplySettings(web, settings_json);

  const std::string id = "linux-" + std::to_string(next_id_++);
  auto* view = new View();
  view->host = this;
  view->id = id;
  // The WebView is a GInitiallyUnowned: sink its floating reference so the
  // view owns exactly one strong reference, released in DestroyView.
  view->web = static_cast<WebKitWebView*>(g_object_ref_sink(web));
  view->cancellable = g_cancellable_new();
  views_[id] = view;

  ConnectViewSignals(view);

  if (!initial_url.empty()) {
    webkit_web_view_load_uri(web, initial_url.c_str());
  }
  Emit(id, "created", nullptr);
  ReplyTake(call, fl_value_new_string(id.c_str()));
}

void WebViewHost::DisposeView(FlMethodCall* call, FlValue* payload) {
  const std::string id = StringField(payload, "webViewId");
  View* view = FindView(id);
  if (view != nullptr) {
    DestroyView(view);
    Emit(id, "disposed", nullptr);
  }
  // Idempotent: disposing twice is a no-op success.
  ReplyTake(call, fl_value_new_null());
}

void WebViewHost::HandleMethodCall(FlMethodCall* method_call) {
  if (std::strcmp(fl_method_call_get_name(method_call), "invoke") != 0) {
    fl_method_call_respond_not_implemented(method_call, nullptr);
    return;
  }
  FlValue* args = fl_method_call_get_args(method_call);
  if (args == nullptr || fl_value_get_type(args) != FL_VALUE_TYPE_MAP) {
    ReplyError(method_call, "invalidRequest", "Missing command envelope");
    return;
  }
  const std::string op = StringField(args, "op");
  FlValue* payload = MapField(args, "payload");
  g_autoptr(FlValue) empty = fl_value_new_map();
  if (payload == nullptr) payload = empty;
  if (op == "createView") {
    CreateView(method_call, payload);
    return;
  }
  if (op == "disposeView") {
    DisposeView(method_call, payload);
    return;
  }
  View* view = FindView(StringField(payload, "webViewId"));
  if (view == nullptr) {
    ReplyDisposed(method_call);
    return;
  }
  WebKitWebView* web = view->web;

  if (HandleHistoryCall(method_call, web, op, payload)) {
    return;
  }
  if (HandleStorageCall(this, method_call, web, view->cancellable, op,
                        payload)) {
    return;
  }
  if (HandleCookieCall(method_call, web, view->cancellable, op, payload)) {
    return;
  }

  if (op == "loadRequest") {
    const std::string uri = StringField(payload, "uri");
    const std::string method = StringField(payload, "method");
    const std::string body = StringField(payload, "body");
    const std::string headers_json = StringField(payload, "headersJson");
    if (uri.empty()) {
      ReplyError(method_call, "invalidRequest", "Missing uri");
      return;
    }
    const bool is_get = method.empty() || method == "GET" || method == "get";
    if (!is_get || !body.empty()) {
      ReplyError(method_call, "unsupported",
                 "The Linux host supports GET loads without a body");
      return;
    }
    g_autoptr(FlJsonMessageCodec) codec = fl_json_message_codec_new();
    g_autoptr(GError) error = nullptr;
    g_autoptr(FlValue) headers_value =
        fl_json_message_codec_decode(codec, headers_json.c_str(), &error);
    if (headers_value == nullptr ||
        fl_value_get_type(headers_value) != FL_VALUE_TYPE_MAP) {
      ReplyError(method_call, "invalidRequest",
                 "headersJson is not a JSON object");
      return;
    }
    WebKitURIRequest* request = webkit_uri_request_new(uri.c_str());
    SoupMessageHeaders* request_headers =
        webkit_uri_request_get_http_headers(request);
    const size_t header_count = fl_value_get_length(headers_value);
    for (size_t i = 0; i < header_count; i++) {
      FlValue* name = fl_value_get_map_key(headers_value, i);
      FlValue* value = fl_value_get_map_value(headers_value, i);
      if (fl_value_get_type(name) != FL_VALUE_TYPE_STRING ||
          fl_value_get_type(value) != FL_VALUE_TYPE_STRING) {
        g_object_unref(request);
        ReplyError(method_call, "invalidRequest",
                   "headersJson values must be strings");
        return;
      }
      soup_message_headers_append(request_headers, fl_value_get_string(name),
                                  fl_value_get_string(value));
    }
    webkit_web_view_load_request(web, request);
    g_object_unref(request);
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "loadHtml") {
    const std::string html = StringField(payload, "html");
    const std::string base = StringField(payload, "baseUri");
    webkit_web_view_load_html(web, html.c_str(), base.empty() ? nullptr
                                                              : base.c_str());
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "reload") {
    webkit_web_view_reload(web);
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "stopLoading") {
    webkit_web_view_stop_loading(web);
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "goBack") {
    if (webkit_web_view_can_go_back(web)) webkit_web_view_go_back(web);
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "goForward") {
    if (webkit_web_view_can_go_forward(web)) webkit_web_view_go_forward(web);
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "reloadFromOrigin") {
    webkit_web_view_reload_bypass_cache(web);
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "readNavigationState") {
    const gchar* uri = webkit_web_view_get_uri(web);
    const gchar* title = webkit_web_view_get_title(web);
    g_autoptr(FlValue) state = fl_value_new_map();
    fl_value_set_string_take(
        state, "url", fl_value_new_string(uri != nullptr ? uri : ""));
    fl_value_set_string_take(
        state, "title", fl_value_new_string(title != nullptr ? title : ""));
    fl_value_set_string_take(state, "isLoading",
                            fl_value_new_bool(webkit_web_view_is_loading(web)));
    fl_value_set_string_take(
        state, "progress",
        fl_value_new_float(webkit_web_view_get_estimated_load_progress(web)));
    fl_value_set_string_take(
        state, "canGoBack",
        fl_value_new_bool(webkit_web_view_can_go_back(web)));
    fl_value_set_string_take(
        state, "canGoForward",
        fl_value_new_bool(webkit_web_view_can_go_forward(web)));
    ReplyTake(method_call, fl_value_ref(state));
  } else if (op == "readPageInfo") {
    const gchar* uri = webkit_web_view_get_uri(web);
    const gchar* title = webkit_web_view_get_title(web);
    GTlsCertificate* certificate = nullptr;
    GTlsCertificateFlags errors = static_cast<GTlsCertificateFlags>(0);
    const gboolean has_tls =
        webkit_web_view_get_tls_info(web, &certificate, &errors);
    g_autoptr(FlValue) info = fl_value_new_map();
    fl_value_set_string_take(
        info, "url", fl_value_new_string(uri != nullptr ? uri : ""));
    fl_value_set_string_take(
        info, "originalUrl",
        fl_value_new_string(!view->original_url.empty()
                                ? view->original_url.c_str()
                                : (uri != nullptr ? uri : "")));
    fl_value_set_string_take(
        info, "title", fl_value_new_string(title != nullptr ? title : ""));
    fl_value_set_string_take(
        info, "progress",
        fl_value_new_float(webkit_web_view_get_estimated_load_progress(web)));
    fl_value_set_string_take(
        info, "isLoading",
        fl_value_new_bool(webkit_web_view_is_loading(web)));
    fl_value_set_string_take(
        info, "hasOnlySecureContent",
        fl_value_new_bool(has_tls && errors == 0));
    ReplyTake(method_call, fl_value_ref(info));
  } else if (op == "evaluateJavaScript") {
    EvaluateJs(this, method_call, web, view->cancellable,
               StringField(payload, "script"), true);
  } else if (op == "addUserScript" || op == "removeUserScript") {
    if (op == "addUserScript") {
      FlValue* script = MapField(payload, "script");
      const std::string id = StringField(script, "id");
      const std::string source = StringField(script, "source");
      const std::string time = StringField(script, "injectionTime");
      view->scripts[id] = View::Script{
          source, time == "documentStart"
                      ? WEBKIT_USER_SCRIPT_INJECT_AT_DOCUMENT_START
                      : WEBKIT_USER_SCRIPT_INJECT_AT_DOCUMENT_END,
          StringListField(script, "allowList"),
          StringListField(script, "blockList")};
    } else {
      view->scripts.erase(StringField(payload, "scriptId"));
    }
    WebKitUserContentManager* manager =
        webkit_web_view_get_user_content_manager(web);
    webkit_user_content_manager_remove_all_scripts(manager);
    for (const auto& entry : view->scripts) {
      std::vector<const gchar*> allow_list;
      for (const auto& pattern : entry.second.allow_list) {
        allow_list.push_back(pattern.c_str());
      }
      allow_list.push_back(nullptr);
      std::vector<const gchar*> block_list;
      for (const auto& pattern : entry.second.block_list) {
        block_list.push_back(pattern.c_str());
      }
      block_list.push_back(nullptr);
      WebKitUserScript* script = webkit_user_script_new(
          entry.second.source.c_str(), WEBKIT_USER_CONTENT_INJECT_ALL_FRAMES,
          entry.second.time,
          entry.second.allow_list.empty() ? nullptr : allow_list.data(),
          entry.second.block_list.empty() ? nullptr : block_list.data());
      webkit_user_content_manager_add_script(manager, script);
      webkit_user_script_unref(script);
    }
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "applySettings") {
    ApplySettings(web, StringField(payload, "settingsJson"));
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "sendBridgeMessage") {
    const std::string handler = StringField(payload, "handler");
    const std::string payload_json = StringField(payload, "payloadJson");
    const std::string script =
        "window.dispatchEvent(new CustomEvent('zuraffaWebview.message', "
        "{detail: {handler: " +
        JsString(handler) + ", payloadJson: " + JsString(payload_json) +
        "}}));";
    EvaluateJs(this, method_call, web, view->cancellable, script, false);
  } else {
    ReplyError(method_call, "unsupported",
               ("The Linux host does not support " + op).c_str());
  }
}

std::vector<std::string> WebViewHostOperations() {
  return {
      "createView",         "disposeView",        "loadRequest",
      "loadHtml",           "reload",             "stopLoading",
      "goBack",             "goForward",          "evaluateJavaScript",
      "readNavigationState", "setCookie",         "readCookies",
      "deleteCookie",       "clearCookies",       "writeStorage",
      "readStorage",        "clearStorage",       "goToHistoryEntry",
      "readWebHistory",     "reloadFromOrigin",   "readPageInfo",
      "addUserScript",      "removeUserScript",   "applySettings",
      "sendBridgeMessage",
  };
}
