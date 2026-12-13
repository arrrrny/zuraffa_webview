#include "include/zuraffa_webview/zuraffa_webview_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "zuraffa_webview_plugin.h"

void ZuraffaWebviewPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  zuraffa_webview::ZuraffaWebviewPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
