#ifndef FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_PLUGIN_H_
#define FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>

#include "messages.g.h"

namespace zuraffa_webview {

class ZuraffaWebviewPlugin : public flutter::Plugin, public ZuraffaWebviewPluginApi {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  ZuraffaWebviewPlugin();

  virtual ~ZuraffaWebviewPlugin();

  // Disallow copy and assign.
  ZuraffaWebviewPlugin(const ZuraffaWebviewPlugin&) = delete;
  ZuraffaWebviewPlugin& operator=(const ZuraffaWebviewPlugin&) = delete;

  ErrorOr<std::string> GetPlatformVersion() override;
};

}  // namespace zuraffa_webview

#endif  // FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_PLUGIN_H_
