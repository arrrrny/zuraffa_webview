#include "zuraffa_webview_plugin.h"

// This must be included before many other Windows headers.
#include <windows.h>

// For getPlatformVersion; remove unless needed for your plugin implementation.
#include <VersionHelpers.h>

#include <flutter/plugin_registrar_windows.h>

#include <memory>
#include <sstream>

#include "messages.g.h"

namespace zuraffa_webview {

// static
void ZuraffaWebviewPlugin::RegisterWithRegistrar(
    flutter::PluginRegistrarWindows *registrar) {
  auto plugin = std::make_unique<ZuraffaWebviewPlugin>();
  ZuraffaWebviewPluginApi::SetUp(registrar->messenger(), plugin.get());
  registrar->AddPlugin(std::move(plugin));
}

ZuraffaWebviewPlugin::ZuraffaWebviewPlugin() {}

ZuraffaWebviewPlugin::~ZuraffaWebviewPlugin() {}

ErrorOr<std::string> ZuraffaWebviewPlugin::GetPlatformVersion() {
  std::ostringstream version_stream;
  version_stream << "Windows ";
  if (IsWindows10OrGreater()) {
    version_stream << "10+";
  } else if (IsWindows8OrGreater()) {
    version_stream << "8";
  }
  return version_stream.str();
}

}  // namespace zuraffa_webview
