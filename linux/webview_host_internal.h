#ifndef FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_HOST_INTERNAL_H_
#define FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_HOST_INTERNAL_H_

#include <map>
#include <string>
#include <vector>

#include "webview_host.h"

/// The view definition shared by the Linux host's translation units.
///
/// `WebViewHost::View` is only forward-declared in the public header; every
/// host unit that touches a live view needs the full definition, so it lives
/// here instead of inside one implementation file.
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
  /// Cancelled when the view is destroyed: in-flight async JS and cookie
  /// operations see G_IO_ERROR_CANCELLED instead of calling back into a dead
  /// view.
  GCancellable* cancellable = nullptr;
  std::map<std::string, Script> scripts;
};

#endif  // FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_HOST_INTERNAL_H_
