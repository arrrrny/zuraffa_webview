#ifndef FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_GTK_SIGNALS_H_
#define FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_GTK_SIGNALS_H_

#include <flutter_linux/flutter_linux.h>

#include <string>

#include "webview_host.h"

namespace zuraffa_webview {

/// Applies a WebViewSettings JSON payload to [web].
void ApplySettings(WebKitWebView* web, const std::string& json);

/// Forwards the back/forward state of [view] to Dart.
void EmitHistory(WebViewHost::View* view);

/// Connects the WebKitGTK load/title/uri/progress listeners of [view].
void ConnectViewSignals(WebViewHost::View* view);

/// Serves one history operation; false when [op] is not a history operation.
bool HandleHistoryCall(FlMethodCall* call, WebKitWebView* web,
                       const std::string& op, FlValue* payload);

}  // namespace zuraffa_webview

#endif  // FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_GTK_SIGNALS_H_
