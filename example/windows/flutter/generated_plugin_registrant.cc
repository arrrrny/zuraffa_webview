//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <webview_cef/webview_cef_plugin_c_api.h>
#include <webview_windows/webview_windows_plugin.h>
#include <zuraffa_webview/zuraffa_webview_plugin_c_api.h>

void RegisterPlugins(flutter::PluginRegistry* registry) {
  WebviewCefPluginCApiRegisterWithRegistrar(
      registry->GetRegistrarForPlugin("WebviewCefPluginCApi"));
  WebviewWindowsPluginRegisterWithRegistrar(
      registry->GetRegistrarForPlugin("WebviewWindowsPlugin"));
  ZuraffaWebviewPluginCApiRegisterWithRegistrar(
      registry->GetRegistrarForPlugin("ZuraffaWebviewPluginCApi"));
}
