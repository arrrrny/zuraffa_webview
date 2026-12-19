#include "webview_gtk_signals.h"

#include <gtk/gtk.h>

#include "webview_host_internal.h"
#include "webview_json_utils.h"

namespace zuraffa_webview {

namespace {

WebViewHost::View* ViewOf(gpointer user_data) {
  return static_cast<WebViewHost::View*>(user_data);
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

void ConnectViewSignals(WebViewHost::View* view) {
  WebKitWebView* web = view->web;
  g_signal_connect(web, "load-changed", G_CALLBACK(OnLoadChanged), view);
  g_signal_connect(web, "load-failed", G_CALLBACK(OnLoadFailed), view);
  g_signal_connect(web, "notify::title", G_CALLBACK(OnNotifyTitle), view);
  g_signal_connect(web, "notify::uri", G_CALLBACK(OnNotifyUri), view);
  g_signal_connect(web, "notify::estimated-load-progress",
                   G_CALLBACK(OnNotifyProgress), view);
}

bool HandleHistoryCall(FlMethodCall* call, WebKitWebView* web,
                       const std::string& op, FlValue* payload) {
  if (op == "readWebHistory") {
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
    ReplyTake(call, fl_value_ref(history));
    return true;
  }
  if (op == "goToHistoryEntry") {
    const int64_t target = IntField(payload, "index", -1);
    int current_index = -1;
    g_autoptr(GPtrArray) items = HistoryItems(web, &current_index);
    if (target < 0 || target >= static_cast<int64_t>(items->len)) {
      ReplyError(call, "invalidRequest", "History index is out of range");
      return true;
    }
    auto* item =
        WEBKIT_BACK_FORWARD_LIST_ITEM(g_ptr_array_index(items, target));
    webkit_web_view_go_to_back_forward_list_item(web, item);
    ReplyTake(call, fl_value_new_null());
    return true;
  }
  return false;
}

}  // namespace zuraffa_webview
