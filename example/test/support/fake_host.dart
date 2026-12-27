import 'dart:async';

import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

// WORKAROUND(arrrrny/zuraffa_webview#287): https://github.com/arrrrny/zuraffa_webview/issues/287 — .workarounds/zuraffa-webview-287/workaround.md — `BridgeRuntime`'s public
// constructor takes the non-exported `WebViewContentHost`, so the offline
// bridge host implements the source interface until #287 lands.
import 'package:zuraffa_webview/src/data/platforms/webview_content_host.dart';

/// A minimal deterministic [WebViewContentHost] for the bridge runtime.
///
/// Only the event stream and the reply sink are implemented; every other
/// member is forwarded to `noSuchMethod`, so nothing touches a native engine.
final class FakeContentHost implements WebViewContentHost {
  final StreamController<WebViewEvent> _events =
      StreamController<WebViewEvent>.broadcast();

  /// `(webViewId, handler, payloadJson)` of every posted bridge message.
  final List<(String, String, String)> bridgeMessages =
      <(String, String, String)>[];

  void emit(WebViewEvent event) => _events.add(event);

  Future<void> close() => _events.close();

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) => _events.stream;

  @override
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) async {
    bridgeMessages.add((webViewId, handler, payloadJson));
    return Result<void, AppFailure>.ok(null);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
