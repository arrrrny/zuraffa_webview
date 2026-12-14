#include "include/zuraffa_webview/zuraffa_webview_plugin.h"

#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>
#include <sys/utsname.h>

#include <cstring>

#include "messages.g.h"
#include "webview_host.h"
#include "zuraffa_webview_plugin_private.h"

#define ZURAFFA_WEBVIEW_PLUGIN(obj) \
  (G_TYPE_CHECK_INSTANCE_CAST((obj), zuraffa_webview_plugin_get_type(), \
                              ZuraffaWebviewPlugin))

/// The method channel the Linux WebView host answers.
static constexpr char kWebViewChannelName[] = "dev.zuraffa.webview/linux";

struct _ZuraffaWebviewPlugin {
  GObject parent_instance;
  FlMethodChannel* webview_channel;
  WebViewHost* host;
};

G_DEFINE_TYPE(ZuraffaWebviewPlugin, zuraffa_webview_plugin, g_object_get_type())

gchar* zuraffa_webview_plugin_get_platform_version() {
  struct utsname uname_data = {};
  uname(&uname_data);
  return g_strdup_printf("Linux %s", uname_data.version);
}

static ZuraffaWebviewZuraffaWebviewPluginApiGetPlatformVersionResponse *handle_get_platform_version(gpointer user_data) {
  // The plugin instance is unused in this simple example, but more complex
  // plugins may have plugin state to access here.
  // ZuraffaWebviewPlugin* self = ZURAFFA_WEBVIEW_PLUGIN(user_data);

  g_autofree gchar *version = zuraffa_webview_plugin_get_platform_version();
  return zuraffa_webview_zuraffa_webview_plugin_api_get_platform_version_response_new(version);
}

static void webview_method_call_cb(FlMethodChannel* channel,
                                   FlMethodCall* method_call,
                                   gpointer user_data) {
  (void)channel;
  static_cast<WebViewHost*>(user_data)->HandleMethodCall(method_call);
}

static void zuraffa_webview_plugin_dispose(GObject* object) {
  ZuraffaWebviewPlugin* self = ZURAFFA_WEBVIEW_PLUGIN(object);
  if (self->webview_channel != nullptr) {
    fl_method_channel_set_method_call_handler(self->webview_channel, nullptr,
                                              nullptr, nullptr);
  }
  delete self->host;
  self->host = nullptr;
  g_clear_object(&self->webview_channel);
  G_OBJECT_CLASS(zuraffa_webview_plugin_parent_class)->dispose(object);
}

static void zuraffa_webview_plugin_class_init(ZuraffaWebviewPluginClass* klass) {
  G_OBJECT_CLASS(klass)->dispose = zuraffa_webview_plugin_dispose;
}

static void zuraffa_webview_plugin_init(ZuraffaWebviewPlugin* self) {
  self->webview_channel = nullptr;
  self->host = nullptr;
}

void zuraffa_webview_plugin_register_with_registrar(FlPluginRegistrar* registrar) {
  ZuraffaWebviewPlugin* plugin = ZURAFFA_WEBVIEW_PLUGIN(
      g_object_new(zuraffa_webview_plugin_get_type(), nullptr));

  static ZuraffaWebviewZuraffaWebviewPluginApiVTable api_vtable = {
    .get_platform_version = handle_get_platform_version
  };
  zuraffa_webview_zuraffa_webview_plugin_api_set_method_handlers(
    fl_plugin_registrar_get_messenger(registrar), nullptr,
    &api_vtable, g_object_ref(plugin), g_object_unref);

  plugin->webview_channel = fl_method_channel_new(
      fl_plugin_registrar_get_messenger(registrar), kWebViewChannelName,
      FL_METHOD_CODEC(fl_standard_method_codec_new()));
  plugin->host = new WebViewHost(plugin->webview_channel);
  fl_method_channel_set_method_call_handler(plugin->webview_channel,
                                            webview_method_call_cb,
                                            plugin->host, nullptr);

  g_object_unref(plugin);
}
