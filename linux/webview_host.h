#ifndef FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_HOST_H_
#define FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_HOST_H_

#include <flutter_linux/flutter_linux.h>
#include <webkit2/webkit2.h>

#include <map>
#include <string>
#include <vector>

/// Owns the live WebKitGTK views of the Linux host.
///
/// One method channel carries commands as versioned envelopes and forwards
/// engine events back to Dart, matching the macOS host protocol. Every failure
/// crosses the channel as a typed envelope, never as a raw error.
class WebViewHost {
 public:
  /// One live view. Defined in the implementation file; public so the GTK
  /// signal handlers there can name it.
  struct View;

  explicit WebViewHost(FlMethodChannel* channel);
  ~WebViewHost();

  WebViewHost(const WebViewHost&) = delete;
  WebViewHost& operator=(const WebViewHost&) = delete;

  /// Serves one `invoke` envelope.
  void HandleMethodCall(FlMethodCall* method_call);

  /// Forwards an engine event to Dart.
  void Emit(const std::string& web_view_id, const gchar* type,
            FlValue* payload);

  /// The view registered under [id], or null.
  View* FindView(const std::string& id);

  /// Drops [view] from the registry and releases its engine resources.
  void DestroyView(View* view);

  FlMethodChannel* channel() const { return channel_; }

 private:
  void CreateView(FlMethodCall* call, FlValue* payload);
  void DisposeView(FlMethodCall* call, FlValue* payload);

  FlMethodChannel* channel_;
  std::map<std::string, View*> views_;
  int next_id_ = 0;
};

/// The operations this host answers.
///
/// It is the single native registry: the Dart capability descriptor
/// (`linuxWebViewCapabilities`) declares exactly these, and the native unit
/// test pins the list so a drift on either side is a failing job.
std::vector<std::string> WebViewHostOperations();

#endif  // FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_HOST_H_
