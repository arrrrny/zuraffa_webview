#include "webview_host.h"

#include <gtk/gtk.h>
#include <jsc/jsc.h>
#include <libsoup/soup.h>

#include <cctype>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <utility>
#include <vector>

namespace {

// ---------------------------------------------------------------------------
// Envelope replies
// ---------------------------------------------------------------------------

void ReplyTake(FlMethodCall* call, FlValue* value) {
  g_autoptr(FlValue) reply = fl_value_new_map();
  fl_value_set_string_take(reply, "ok", fl_value_new_bool(TRUE));
  fl_value_set_string_take(reply, "value",
                          value != nullptr ? value : fl_value_new_null());
  fl_method_call_respond_success(call, reply, nullptr);
}

void ReplyError(FlMethodCall* call, const gchar* code, const gchar* message) {
  g_autoptr(FlValue) reply = fl_value_new_map();
  fl_value_set_string_take(reply, "ok", fl_value_new_bool(FALSE));
  fl_value_set_string_take(reply, "code", fl_value_new_string(code));
  fl_value_set_string_take(reply, "message", fl_value_new_string(message));
  fl_method_call_respond_success(call, reply, nullptr);
}

void ReplyDisposed(FlMethodCall* call) {
  ReplyError(call, "disposed", "Unknown WebView");
}

// ---------------------------------------------------------------------------
// FlValue reading
// ---------------------------------------------------------------------------

FlValue* MapField(FlValue* map, const gchar* key) {
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return nullptr;
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_MAP) {
    return nullptr;
  }
  return value;
}

std::string StringField(FlValue* map, const gchar* key) {
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return std::string();
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_STRING) {
    return std::string();
  }
  return std::string(fl_value_get_string(value));
}

bool BoolField(FlValue* map, const gchar* key, bool fallback) {
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return fallback;
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_BOOL) {
    return fallback;
  }
  return fl_value_get_bool(value) != FALSE;
}

int64_t IntField(FlValue* map, const gchar* key, int64_t fallback) {
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return fallback;
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_INT) {
    return fallback;
  }
  return fl_value_get_int(value);
}

std::vector<std::string> StringListField(FlValue* map, const gchar* key) {
  std::vector<std::string> out;
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return out;
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_LIST) {
    return out;
  }
  for (size_t index = 0; index < fl_value_get_length(value); index++) {
    FlValue* item = fl_value_get_list_value(value, index);
    if (item != nullptr && fl_value_get_type(item) == FL_VALUE_TYPE_STRING) {
      out.push_back(fl_value_get_string(item));
    }
  }
  return out;
}

// ---------------------------------------------------------------------------
// A minimal JSON field reader for the settings payload
// ---------------------------------------------------------------------------

/// The raw JSON token of [key] in [json], or "" when absent.
std::string JsonToken(const std::string& json, const std::string& key) {
  const std::string quoted = "\"" + key + "\"";
  size_t pos = json.find(quoted);
  if (pos == std::string::npos) return std::string();
  pos = json.find(':', pos + quoted.size());
  if (pos == std::string::npos) return std::string();
  size_t start = pos + 1;
  while (start < json.size() &&
         std::isspace(static_cast<unsigned char>(json[start]))) {
    start++;
  }
  if (start >= json.size()) return std::string();
  if (json[start] == '"') {
    size_t end = start + 1;
    while (end < json.size()) {
      if (json[end] == '\\') {
        end += 2;
        continue;
      }
      if (json[end] == '"') break;
      end++;
    }
    if (end >= json.size()) return std::string();
    return json.substr(start, end - start + 1);
  }
  size_t end = start;
  while (end < json.size() && json[end] != ',' && json[end] != '}' &&
         json[end] != ']') {
    end++;
  }
  std::string raw = json.substr(start, end - start);
  while (!raw.empty() && std::isspace(static_cast<unsigned char>(raw.back()))) {
    raw.pop_back();
  }
  return raw;
}

bool JsonBool(const std::string& json, const std::string& key, bool fallback) {
  const std::string token = JsonToken(json, key);
  if (token == "true") return true;
  if (token == "false") return false;
  return fallback;
}

/// An integer field, or [fallback] when absent or not an integer.
int64_t JsonInt(const std::string& json, const std::string& key,
                int64_t fallback) {
  const std::string token = JsonToken(json, key);
  if (token.empty()) return fallback;
  char* end = nullptr;
  const long long value = std::strtoll(token.c_str(), &end, 10);
  if (end == token.c_str() || *end != '\0') return fallback;
  return value;
}

unsigned int ReadHex4(const std::string& token, size_t at) {
  unsigned int value = 0;
  for (size_t k = 0; k < 4; k++) {
    if (at + k >= token.size()) return 0xFFFFFFFFu;
    const char c = token[at + k];
    value <<= 4;
    if (c >= '0' && c <= '9') {
      value |= static_cast<unsigned int>(c - '0');
    } else if (c >= 'a' && c <= 'f') {
      value |= static_cast<unsigned int>(c - 'a' + 10);
    } else if (c >= 'A' && c <= 'F') {
      value |= static_cast<unsigned int>(c - 'A' + 10);
    } else {
      return 0xFFFFFFFFu;
    }
  }
  return value;
}

void AppendUtf8(std::string* out, unsigned int code) {
  if (code <= 0x7F) {
    *out += static_cast<char>(code);
  } else if (code <= 0x7FF) {
    *out += static_cast<char>(0xC0 | (code >> 6));
    *out += static_cast<char>(0x80 | (code & 0x3F));
  } else if (code <= 0xFFFF) {
    *out += static_cast<char>(0xE0 | (code >> 12));
    *out += static_cast<char>(0x80 | ((code >> 6) & 0x3F));
    *out += static_cast<char>(0x80 | (code & 0x3F));
  } else {
    *out += static_cast<char>(0xF0 | (code >> 18));
    *out += static_cast<char>(0x80 | ((code >> 12) & 0x3F));
    *out += static_cast<char>(0x80 | ((code >> 6) & 0x3F));
    *out += static_cast<char>(0x80 | (code & 0x3F));
  }
}

/// Decodes a quoted JSON string token, including `\uXXXX` escapes.
std::string JsonUnquote(const std::string& token) {
  if (token.size() < 2 || token.front() != '"' || token.back() != '"') {
    return std::string();
  }
  std::string out;
  for (size_t i = 1; i + 1 < token.size(); i++) {
    if (token[i] != '\\' || i + 2 >= token.size()) {
      out += token[i];
      continue;
    }
    const char next = token[++i];
    switch (next) {
      case 'n':
        out += '\n';
        break;
      case 'r':
        out += '\r';
        break;
      case 't':
        out += '\t';
        break;
      case 'b':
        out += '\b';
        break;
      case 'f':
        out += '\f';
        break;
      case 'u': {
        const unsigned int high = ReadHex4(token, i + 1);
        if (high == 0xFFFFFFFFu) {
          out += 'u';
          break;
        }
        i += 4;
        unsigned int code = high;
        if (high >= 0xD800 && high <= 0xDBFF && i + 6 < token.size() &&
            token[i + 1] == '\\' && token[i + 2] == 'u') {
          const unsigned int low = ReadHex4(token, i + 3);
          if (low >= 0xDC00 && low <= 0xDFFF) {
            code = 0x10000 + ((high - 0xD800) << 10) + (low - 0xDC00);
            i += 6;
          }
        }
        AppendUtf8(&out, code);
        break;
      }
      default:
        out += next;
    }
  }
  return out;
}

std::string JsonString(const std::string& json, const std::string& key) {
  return JsonUnquote(JsonToken(json, key));
}

/// A double-quoted JavaScript string literal.
std::string JsString(const std::string& value) {
  std::string out = "\"";
  for (const char c : value) {
    switch (c) {
      case '\\':
        out += "\\\\";
        break;
      case '"':
        out += "\\\"";
        break;
      case '\n':
        out += "\\n";
        break;
      case '\r':
        out += "\\r";
        break;
      case '\t':
        out += "\\t";
        break;
      default:
        out += c;
    }
  }
  out += "\"";
  return out;
}

/// The JavaScript storage object for a port area name.
const gchar* StoreFor(const std::string& area) {
  return area == "session" ? "sessionStorage" : "localStorage";
}

// ---------------------------------------------------------------------------
// Settings
// ---------------------------------------------------------------------------

void ApplySettings(WebKitWebView* web, const std::string& json) {
  WebKitSettings* settings = webkit_web_view_get_settings(web);
  if (!JsonToken(json, "javaScriptEnabled").empty()) {
    webkit_settings_set_enable_javascript(
        settings, JsonBool(json, "javaScriptEnabled", true));
  }
  if (!JsonToken(json, "domStorageEnabled").empty()) {
    const bool enabled = JsonBool(json, "domStorageEnabled", true);
    webkit_settings_set_enable_html5_local_storage(settings, enabled);
    webkit_settings_set_enable_html5_database(settings, enabled);
  }
  if (!JsonToken(json, "mediaPlaybackRequiresUserGesture").empty()) {
    webkit_settings_set_media_playback_requires_user_gesture(
        settings, JsonBool(json, "mediaPlaybackRequiresUserGesture", true));
  }
  if (!JsonToken(json, "debuggingEnabled").empty()) {
    webkit_settings_set_enable_developer_extras(
        settings, JsonBool(json, "debuggingEnabled", false));
  }
  const std::string user_agent = JsonString(json, "userAgent");
  if (!user_agent.empty()) {
    webkit_settings_set_user_agent(settings, user_agent.c_str());
  }
  // WebViewSettings.backgroundColor is a Flutter Color (0xAARRGGBB).
  const int64_t argb = JsonInt(json, "backgroundColor", -1);
  if (argb >= 0) {
    GdkRGBA color{};
    color.alpha = static_cast<float>((argb >> 24) & 0xFF) / 255.0f;
    color.red = static_cast<float>((argb >> 16) & 0xFF) / 255.0f;
    color.green = static_cast<float>((argb >> 8) & 0xFF) / 255.0f;
    color.blue = static_cast<float>(argb & 0xFF) / 255.0f;
    webkit_web_view_set_background_color(web, &color);
  }
}

// ---------------------------------------------------------------------------
// JavaScript results
// ---------------------------------------------------------------------------

/// One pending JavaScript call.
struct JsCall {
  WebViewHost* host;
  FlMethodCall* call;
  /// True for `evaluateJavaScript`: the result crosses as a tagged JSON
  /// string so containers keep their shape (`__zuraffaJson`).
  bool tagged;
};

void EvaluateJs(WebViewHost* host, FlMethodCall* call, WebKitWebView* web,
                const std::string& script, bool tagged) {
  JsCall* context = new JsCall{host, static_cast<FlMethodCall*>(
                                         g_object_ref(call)),
                              tagged};
  webkit_web_view_evaluate_javascript(
      web, script.c_str(), static_cast<gssize>(script.size()), nullptr, nullptr,
      nullptr,
      [](GObject* source, GAsyncResult* result, gpointer user_data) {
        JsCall* context = static_cast<JsCall*>(user_data);
        GError* error = nullptr;
        JSCValue* value = webkit_web_view_evaluate_javascript_finish(
            WEBKIT_WEB_VIEW(source), result, &error);
        if (error != nullptr) {
          ReplyError(context->call, "javascriptException", error->message);
          g_error_free(error);
        } else if (context->tagged) {
          g_autofree gchar* json =
              value != nullptr ? jsc_value_to_json(value, 0) : nullptr;
          g_autoptr(FlValue) reply = fl_value_new_map();
          fl_value_set_string_take(reply, "__zuraffaJson",
                                  fl_value_new_string(json != nullptr
                                                          ? json
                                                          : "null"));
          ReplyTake(context->call, g_steal_pointer(&reply));
        } else {
          g_autofree gchar* text =
              value != nullptr ? jsc_value_to_string(value) : nullptr;
          ReplyTake(context->call,
                    fl_value_new_string(text != nullptr ? text : ""));
        }
        if (value != nullptr) g_object_unref(value);
        g_object_unref(context->call);
        delete context;
      },
      context);
}

// ---------------------------------------------------------------------------
// Cookies
// ---------------------------------------------------------------------------

const gchar* SameSiteName(SoupSameSitePolicy policy) {
  switch (policy) {
    case SOUP_SAME_SITE_POLICY_STRICT:
      return "Strict";
    case SOUP_SAME_SITE_POLICY_LAX:
      return "Lax";
    case SOUP_SAME_SITE_POLICY_NONE:
    default:
      return "None";
  }
}

FlValue* CookieToFl(SoupCookie* cookie) {
  g_autoptr(FlValue) map = fl_value_new_map();
  const gchar* name = soup_cookie_get_name(cookie);
  const gchar* value = soup_cookie_get_value(cookie);
  const gchar* domain = soup_cookie_get_domain(cookie);
  const gchar* path = soup_cookie_get_path(cookie);
  fl_value_set_string_take(map, "name",
                          fl_value_new_string(name != nullptr ? name : ""));
  fl_value_set_string_take(map, "value",
                          fl_value_new_string(value != nullptr ? value : ""));
  fl_value_set_string_take(map, "domain",
                          fl_value_new_string(domain != nullptr ? domain : ""));
  fl_value_set_string_take(map, "path",
                          fl_value_new_string(path != nullptr ? path : "/"));
  GDateTime* expires = soup_cookie_get_expires(cookie);
  if (expires != nullptr) {
    g_autofree gchar* iso =
        g_date_time_format(expires, "%Y-%m-%dT%H:%M:%SZ");
    fl_value_set_string_take(map, "expiresAt",
                            fl_value_new_string(iso != nullptr ? iso : ""));
  }
  fl_value_set_string_take(map, "secure",
                          fl_value_new_bool(soup_cookie_get_secure(cookie)));
  fl_value_set_string_take(
      map, "httpOnly", fl_value_new_bool(soup_cookie_get_http_only(cookie)));
  fl_value_set_string_take(
      map, "sameSite",
      fl_value_new_string(
          SameSiteName(soup_cookie_get_same_site_policy(cookie))));
  return fl_value_ref(map);
}

WebKitCookieManager* CookieManagerOf(WebKitWebView* web) {
  return webkit_web_context_get_cookie_manager(webkit_web_view_get_context(web));
}

/// One pending cookie write.
struct CookieCall {
  FlMethodCall* call;
};

/// Deletes every cookie in a fetched list, replying when the last one lands.
struct CookieDeleteBatch {
  FlMethodCall* call;
  int remaining = 0;
};

void FinishDeleteOne(GObject* source, GAsyncResult* result, gpointer data) {
  CookieDeleteBatch* batch = static_cast<CookieDeleteBatch*>(data);
  GError* error = nullptr;
  gboolean ok = webkit_cookie_manager_delete_cookie_finish(
      WEBKIT_COOKIE_MANAGER(source), result, &error);
  if (error != nullptr) g_error_free(error);
  (void)ok;
  if (--batch->remaining > 0) return;
  ReplyTake(batch->call, fl_value_new_null());
  g_object_unref(batch->call);
  delete batch;
}

}  // namespace

// The view definition lives here so the signal handlers below can name it.
struct WebViewHost::View {
  struct Script {
    std::string source;
    WebKitUserScriptInjectionTime time;
    std::vector<std::string> allow_list;
    std::vector<std::string> block_list;
  };

  WebViewHost* host = nullptr;
  std::string id;
  std::string original_url;
  WebKitWebView* web = nullptr;
  std::map<std::string, Script> scripts;
};

namespace {

WebViewHost::View* ViewOf(gpointer user_data) {
  return static_cast<WebViewHost::View*>(user_data);
}

void EmitHistory(WebViewHost::View* view) {
  FlValue* payload = fl_value_new_map();
  fl_value_set_string_take(
      payload, "canGoBack",
      fl_value_new_bool(webkit_web_view_can_go_back(view->web)));
  fl_value_set_string_take(
      payload, "canGoForward",
      fl_value_new_bool(webkit_web_view_can_go_forward(view->web)));
  view->host->Emit(view->id, "historyChanged", payload);
  fl_value_unref(payload);
}

void OnLoadChanged(WebKitWebView* web, WebKitLoadEvent event,
                   gpointer user_data) {
  WebViewHost::View* view = ViewOf(user_data);
  const gchar* uri = webkit_web_view_get_uri(web);
  switch (event) {
    case WEBKIT_LOAD_STARTED: {
      view->original_url = uri != nullptr ? uri : "";
      FlValue* payload = fl_value_new_map();
      fl_value_set_string_take(
          payload, "url", fl_value_new_string(uri != nullptr ? uri : ""));
      view->host->Emit(view->id, "loadStarted", payload);
      fl_value_unref(payload);
      break;
    }
    case WEBKIT_LOAD_COMMITTED:
      EmitHistory(view);
      break;
    case WEBKIT_LOAD_FINISHED: {
      const gchar* title = webkit_web_view_get_title(web);
      FlValue* payload = fl_value_new_map();
      fl_value_set_string_take(
          payload, "url", fl_value_new_string(uri != nullptr ? uri : ""));
      fl_value_set_string_take(
          payload, "title",
          fl_value_new_string(title != nullptr ? title : ""));
      view->host->Emit(view->id, "loadStopped", payload);
      fl_value_unref(payload);
      EmitHistory(view);
      break;
    }
    case WEBKIT_LOAD_REDIRECTED:
      break;
  }
}

gboolean OnLoadFailed(WebKitWebView* web, WebKitLoadEvent event,
                      const gchar* failing_uri, GError* error,
                      gpointer user_data) {
  (void)web;
  (void)event;
  (void)failing_uri;
  WebViewHost::View* view = ViewOf(user_data);
  FlValue* payload = fl_value_new_map();
  fl_value_set_string_take(
      payload, "code",
      fl_value_new_string(error != nullptr && error->code != 0
                              ? g_quark_to_string(error->domain)
                              : "webview.loadFailed"));
  fl_value_set_string_take(
      payload, "message",
      fl_value_new_string(error != nullptr ? error->message : "Load failed"));
  view->host->Emit(view->id, "loadFailed", payload);
  fl_value_unref(payload);
  // Keep the current page: the typed event is the failure report.
  return TRUE;
}

void OnNotifyTitle(GObject* object, GParamSpec* pspec, gpointer user_data) {
  (void)pspec;
  WebViewHost::View* view = ViewOf(user_data);
  const gchar* title = webkit_web_view_get_title(WEBKIT_WEB_VIEW(object));
  FlValue* payload = fl_value_new_map();
  fl_value_set_string_take(
      payload, "title", fl_value_new_string(title != nullptr ? title : ""));
  view->host->Emit(view->id, "pageTitleChanged", payload);
  fl_value_unref(payload);
}

void OnNotifyUri(GObject* object, GParamSpec* pspec, gpointer user_data) {
  (void)pspec;
  WebViewHost::View* view = ViewOf(user_data);
  const gchar* uri = webkit_web_view_get_uri(WEBKIT_WEB_VIEW(object));
  FlValue* payload = fl_value_new_map();
  fl_value_set_string_take(
      payload, "url", fl_value_new_string(uri != nullptr ? uri : ""));
  view->host->Emit(view->id, "pageUrlChanged", payload);
  fl_value_unref(payload);
}

void OnNotifyProgress(GObject* object, GParamSpec* pspec, gpointer user_data) {
  (void)pspec;
  WebViewHost::View* view = ViewOf(user_data);
  gdouble progress = 0;
  g_object_get(object, "estimated-load-progress", &progress, nullptr);
  FlValue* payload = fl_value_new_map();
  fl_value_set_string_take(payload, "progress", fl_value_new_float(progress));
  view->host->Emit(view->id, "progressChanged", payload);
  fl_value_unref(payload);
}

/// The back-forward list flattened to absolute indices.
GPtrArray* HistoryItems(WebKitWebView* web, int* current_index) {
  WebKitBackForwardList* list = webkit_web_view_get_back_forward_list(web);
  GPtrArray* items = g_ptr_array_new();
  // The list containers are owned by the caller; their items are borrowed.
  GList* back = webkit_back_forward_list_get_back_list(list);
  for (GList* item = back; item != nullptr; item = item->next) {
    g_ptr_array_add(items, item->data);
  }
  g_list_free(back);
  WebKitBackForwardListItem* current =
      webkit_back_forward_list_get_current_item(list);
  *current_index = current != nullptr ? static_cast<int>(items->len) : -1;
  if (current != nullptr) g_ptr_array_add(items, current);
  GList* forward = webkit_back_forward_list_get_forward_list(list);
  for (GList* item = forward; item != nullptr; item = item->next) {
    g_ptr_array_add(items, item->data);
  }
  g_list_free(forward);
  return items;
}

}  // namespace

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
  view->web = static_cast<WebKitWebView*>(g_object_ref(web));
  views_[id] = view;

  g_signal_connect(web, "load-changed", G_CALLBACK(OnLoadChanged), view);
  g_signal_connect(web, "load-failed", G_CALLBACK(OnLoadFailed), view);
  g_signal_connect(web, "notify::title", G_CALLBACK(OnNotifyTitle), view);
  g_signal_connect(web, "notify::uri", G_CALLBACK(OnNotifyUri), view);
  g_signal_connect(web, "notify::estimated-load-progress",
                   G_CALLBACK(OnNotifyProgress), view);

  if (!initial_url.empty()) {
    webkit_web_view_load_uri(web, initial_url.c_str());
  }
  Emit(id, "created", nullptr);
  ReplyTake(call, fl_value_new_string(id.c_str()));
  g_object_unref(web);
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

  if (op == "loadRequest") {
    const std::string uri = StringField(payload, "uri");
    if (uri.empty()) {
      ReplyError(method_call, "invalidRequest", "Missing uri");
      return;
    }
    webkit_web_view_load_uri(web, uri.c_str());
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
  } else if (op == "evaluateJavaScript") {
    EvaluateJs(this, method_call, web, StringField(payload, "script"), true);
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
  } else if (op == "readWebHistory") {
    int current_index = -1;
    g_autoptr(GPtrArray) items = HistoryItems(web, &current_index);
    g_autoptr(FlValue) entries = fl_value_new_list();
    for (guint index = 0; index < items->len; index++) {
      auto* item =
          WEBKIT_BACK_FORWARD_LIST_ITEM(g_ptr_array_index(items, index));
      g_autoptr(FlValue) entry = fl_value_new_map();
      fl_value_set_string_take(entry, "index",
                              fl_value_new_int(static_cast<int64_t>(index)));
      const gchar* uri = webkit_back_forward_list_item_get_uri(item);
      fl_value_set_string_take(
          entry, "url", fl_value_new_string(uri != nullptr ? uri : ""));
      const gchar* title = webkit_back_forward_list_item_get_title(item);
      fl_value_set_string_take(
          entry, "title", fl_value_new_string(title != nullptr ? title : ""));
      fl_value_set_string_take(
          entry, "isCurrent",
          fl_value_new_bool(static_cast<int>(index) == current_index));
      fl_value_append_take(entries, fl_value_ref(entry));
    }
    g_autoptr(FlValue) history = fl_value_new_map();
    fl_value_set_string_take(history, "currentIndex",
                            fl_value_new_int(current_index));
    fl_value_set_string_take(history, "entries", fl_value_ref(entries));
    ReplyTake(method_call, fl_value_ref(history));
  } else if (op == "goToHistoryEntry") {
    const int64_t target = IntField(payload, "index", -1);
    int current_index = -1;
    g_autoptr(GPtrArray) items = HistoryItems(web, &current_index);
    if (target < 0 || target >= static_cast<int64_t>(items->len)) {
      ReplyError(method_call, "invalidRequest", "History index is out of range");
      return;
    }
    auto* item =
        WEBKIT_BACK_FORWARD_LIST_ITEM(g_ptr_array_index(items, target));
    webkit_web_view_go_to_back_forward_list_item(web, item);
    ReplyTake(method_call, fl_value_new_null());
  } else if (op == "writeStorage" || op == "readStorage" ||
             op == "clearStorage") {
    const std::string area = StringField(payload, "area");
    const gchar* store = StoreFor(area);
    std::string script;
    if (op == "writeStorage") {
      FlValue* entries = MapField(payload, "entries");
      script = "";
      if (entries != nullptr) {
        const size_t length = fl_value_get_length(entries);
        for (size_t index = 0; index < length; index++) {
          FlValue* key = fl_value_get_map_key(entries, index);
          FlValue* value = fl_value_get_map_value(entries, index);
          if (fl_value_get_type(key) != FL_VALUE_TYPE_STRING ||
              fl_value_get_type(value) != FL_VALUE_TYPE_STRING) {
            continue;
          }
          script += std::string(store) + ".setItem(" +
                    JsString(fl_value_get_string(key)) + ", " +
                    JsString(fl_value_get_string(value)) + ");";
        }
      }
    } else if (op == "readStorage") {
      script = std::string("JSON.stringify(Object.fromEntries(Object.entries(") +
               store + ")))";
    } else {
      script = std::string(store) + ".clear()";
    }
    EvaluateJs(this, method_call, web, script, false);
  } else if (op == "setCookie") {
    FlValue* cookie = MapField(payload, "cookie");
    if (cookie == nullptr) {
      ReplyError(method_call, "invalidRequest", "Missing cookie");
      return;
    }
    const std::string name = StringField(cookie, "name");
    const std::string value = StringField(cookie, "value");
    std::string domain = StringField(cookie, "domain");
    const std::string path = StringField(cookie, "path");
    if (domain.empty()) {
      const gchar* uri = webkit_web_view_get_uri(web);
      if (uri != nullptr) {
        g_autoptr(GUri) parsed = g_uri_parse(uri, G_URI_FLAGS_NONE, nullptr);
        if (parsed != nullptr) {
          const gchar* host = g_uri_get_host(parsed);
          if (host != nullptr) domain = host;
        }
      }
    }
    if (name.empty() || domain.empty()) {
      ReplyError(method_call, "invalidRequest",
                 "A cookie needs a name and a domain");
      return;
    }
    SoupCookie* soup =
        soup_cookie_new(name.c_str(), value.c_str(), domain.c_str(),
                        path.empty() ? "/" : path.c_str(), -1);
    const std::string expires = StringField(cookie, "expiresAt");
    if (!expires.empty()) {
      g_autoptr(GDateTime) date = g_date_time_new_from_iso8601(
          expires.c_str(), nullptr);
      if (date != nullptr) soup_cookie_set_expires(soup, date);
    }
    if (BoolField(cookie, "secure", false)) soup_cookie_set_secure(soup, TRUE);
    if (BoolField(cookie, "httpOnly", false)) {
      soup_cookie_set_http_only(soup, TRUE);
    }
    auto* context =
        new CookieCall{static_cast<FlMethodCall*>(g_object_ref(method_call))};
    webkit_cookie_manager_add_cookie(
        CookieManagerOf(web), soup, nullptr,
        [](GObject* source, GAsyncResult* result, gpointer data) {
          CookieCall* context = static_cast<CookieCall*>(data);
          GError* error = nullptr;
          gboolean ok = webkit_cookie_manager_add_cookie_finish(
              WEBKIT_COOKIE_MANAGER(source), result, &error);
          if (error != nullptr) {
            ReplyError(context->call, "storage", error->message);
            g_error_free(error);
          } else if (!ok) {
            ReplyError(context->call, "storage",
                       "The cookie store refused the write");
          } else {
            ReplyTake(context->call, fl_value_new_null());
          }
          g_object_unref(context->call);
          delete context;
        },
        context);
    soup_cookie_free(soup);
  } else if (op == "readCookies") {
    const std::string raw = StringField(payload, "url");
    g_autoptr(GUri) uri = g_uri_parse(raw.c_str(), G_URI_FLAGS_NONE, nullptr);
    if (uri == nullptr) {
      ReplyError(method_call, "invalidRequest", "Missing url");
      return;
    }
    struct CookieRead {
      FlMethodCall* call;
    };
    auto* context =
        new CookieRead{static_cast<FlMethodCall*>(g_object_ref(method_call))};
    webkit_cookie_manager_get_cookies(
        CookieManagerOf(web), raw.c_str(), nullptr,
        [](GObject* source, GAsyncResult* result, gpointer data) {
          CookieRead* context = static_cast<CookieRead*>(data);
          GError* error = nullptr;
          GList* cookies = webkit_cookie_manager_get_cookies_finish(
              WEBKIT_COOKIE_MANAGER(source), result, &error);
          if (error != nullptr) {
            ReplyError(context->call, "storage", error->message);
            g_error_free(error);
          } else {
            g_autoptr(FlValue) list = fl_value_new_list();
            for (GList* item = cookies; item != nullptr; item = item->next) {
              fl_value_append_take(
                  list, CookieToFl(static_cast<SoupCookie*>(item->data)));
            }
            g_list_free_full(cookies,
                             reinterpret_cast<GDestroyNotify>(soup_cookie_free));
            ReplyTake(context->call, fl_value_ref(list));
          }
          g_object_unref(context->call);
          delete context;
        },
        context);
  } else if (op == "deleteCookie") {
    const std::string name = StringField(payload, "name");
    const std::string domain = StringField(payload, "domain");
    const std::string path = StringField(payload, "path");
    struct CookieDeleteFetch {
      FlMethodCall* call;
      std::string name;
      std::string domain;
      std::string path;
    };
    auto* context = new CookieDeleteFetch{
        static_cast<FlMethodCall*>(g_object_ref(method_call)), name, domain,
        path};
    webkit_cookie_manager_get_all_cookies(
        CookieManagerOf(web), nullptr,
        [](GObject* source, GAsyncResult* result, gpointer data) {
          auto* context = static_cast<CookieDeleteFetch*>(data);
          GError* error = nullptr;
          GList* cookies = webkit_cookie_manager_get_all_cookies_finish(
              WEBKIT_COOKIE_MANAGER(source), result, &error);
          if (error != nullptr) {
            ReplyError(context->call, "storage", error->message);
            g_error_free(error);
            g_object_unref(context->call);
            delete context;
            return;
          }
          auto* batch = new CookieDeleteBatch{
              static_cast<FlMethodCall*>(g_object_ref(context->call)), 0};
          for (GList* item = cookies; item != nullptr; item = item->next) {
            auto* cookie = static_cast<SoupCookie*>(item->data);
            const gchar* cookie_name = soup_cookie_get_name(cookie);
            const gchar* cookie_domain = soup_cookie_get_domain(cookie);
            const gchar* cookie_path = soup_cookie_get_path(cookie);
            const bool name_match =
                cookie_name != nullptr && context->name == cookie_name;
            const bool domain_match =
                context->domain.empty() ||
                (cookie_domain != nullptr && context->domain == cookie_domain);
            const bool path_match =
                context->path.empty() ||
                (cookie_path != nullptr && context->path == cookie_path);
            if (!(name_match && domain_match && path_match)) continue;
            batch->remaining++;
            webkit_cookie_manager_delete_cookie(
                WEBKIT_COOKIE_MANAGER(source),
                static_cast<SoupCookie*>(soup_cookie_copy(cookie)), nullptr,
                FinishDeleteOne, batch);
          }
          g_list_free_full(cookies,
                           reinterpret_cast<GDestroyNotify>(soup_cookie_free));
          if (batch->remaining == 0) {
            ReplyTake(batch->call, fl_value_new_null());
            g_object_unref(batch->call);
            delete batch;
          }
          g_object_unref(context->call);
          delete context;
        },
        context);
  } else if (op == "clearCookies") {
    struct ClearCall {
      FlMethodCall* call;
    };
    auto* context =
        new ClearCall{static_cast<FlMethodCall*>(g_object_ref(method_call))};
    webkit_website_data_manager_clear(
        webkit_web_context_get_website_data_manager(
            webkit_web_view_get_context(web)),
        WEBKIT_WEBSITE_DATA_COOKIES, 0, nullptr,
        [](GObject* source, GAsyncResult* result, gpointer data) {
          ClearCall* context = static_cast<ClearCall*>(data);
          GError* error = nullptr;
          gboolean ok = webkit_website_data_manager_clear_finish(
              WEBKIT_WEBSITE_DATA_MANAGER(source), result, &error);
          if (error != nullptr) {
            ReplyError(context->call, "storage", error->message);
            g_error_free(error);
          } else if (!ok) {
            ReplyError(context->call, "storage",
                       "The cookie store refused the clear");
          } else {
            ReplyTake(context->call, fl_value_new_null());
          }
          g_object_unref(context->call);
          delete context;
        },
        context);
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
    EvaluateJs(this, method_call, web, script, false);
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
