//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <zuraffa_webview/zuraffa_webview_plugin.h>

void fl_register_plugins(FlPluginRegistry* registry) {
  g_autoptr(FlPluginRegistrar) zuraffa_webview_registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry, "ZuraffaWebviewPlugin");
  zuraffa_webview_plugin_register_with_registrar(zuraffa_webview_registrar);
}
