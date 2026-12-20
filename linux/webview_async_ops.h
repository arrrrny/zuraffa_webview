#ifndef FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_ASYNC_OPS_H_
#define FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_ASYNC_OPS_H_

#include <flutter_linux/flutter_linux.h>
#include <webkit2/webkit2.h>

#include <string>

#include "webview_host.h"

namespace zuraffa_webview {

/// Evaluates [script] in [web] and replies with its result.
///
/// When [tagged] is true the result crosses as a tagged JSON string so
/// containers keep their shape (`__zuraffaJson`).
void EvaluateJs(WebViewHost* host, FlMethodCall* call, WebKitWebView* web,
                GCancellable* cancellable, const std::string& script,
                bool tagged);

/// Serves one storage operation; false when [op] is not a storage operation.
bool HandleStorageCall(WebViewHost* host, FlMethodCall* call,
                       WebKitWebView* web, GCancellable* cancellable,
                       const std::string& op, FlValue* payload);

/// Serves one cookie operation; false when [op] is not a cookie operation.
bool HandleCookieCall(FlMethodCall* call, WebKitWebView* web,
                      GCancellable* cancellable, const std::string& op,
                      FlValue* payload);

}  // namespace zuraffa_webview

#endif  // FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_ASYNC_OPS_H_
