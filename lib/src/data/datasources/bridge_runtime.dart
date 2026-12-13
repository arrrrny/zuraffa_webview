import 'dart:async';
import 'dart:convert';

import '../../domain/entities/bridge_direction/bridge_direction.dart';
import '../../domain/entities/bridge_message/bridge_message.dart';
import '../../domain/entities/web_view_event/web_view_event.dart';
import '../platforms/webview_content_host.dart';
import 'bridge_protocol.dart';

/// Connects one page's bridge traffic to [BridgeProtocol].
///
/// It listens to the host's event stream for page calls, runs the protocol's
/// policy, and posts the typed reply back to the page. All decisions live in the
/// protocol; this class only moves messages and owns the subscription.
final class BridgeRuntime {
  BridgeRuntime({
    required WebViewContentHost host,
    required String webViewId,
    required BridgeProtocol protocol,
  }) : this._(host, webViewId, protocol);

  BridgeRuntime._(this._host, this._webViewId, this._protocol);

  final WebViewContentHost _host;
  final String _webViewId;
  final BridgeProtocol _protocol;
  StreamSubscription<WebViewEvent>? _subscription;
  bool _attached = false;
  bool _closed = false;

  /// Subscribes to the page's events. Idempotent.
  void attach() {
    if (_attached || _closed) return;
    _attached = true;
    _subscription = _host.eventsOf(_webViewId).listen(_onEvent);
  }

  Future<void> _onEvent(WebViewEvent event) async {
    if (_closed || event is! BridgeMessageReceived) return;
    final message = BridgeMessage.fromTrusted(
      id: event.messageId,
      handler: event.handler,
      origin: event.origin,
      payloadJson: event.payloadJson,
      direction: const PageToApp(),
      replyTo: null,
      errorCode: null,
    );
    final reply = await _protocol.handlePageRequest(message);
    if (_closed) return;
    final replyJson = jsonEncode(
      reply.isOk
          ? {'replyTo': event.messageId, 'payloadJson': reply.valueOrNull!}
          : {
              'replyTo': event.messageId,
              'error': {'code': reply.errorOrNull!.code ?? 'webview.unknown'},
            },
    );
    await _host.sendBridgeMessage(_webViewId, event.handler, replyJson);
  }

  /// Cancels the subscription and disposes the protocol. Idempotent.
  Future<void> dispose() async {
    if (_closed) return;
    _closed = true;
    await _subscription?.cancel();
    _subscription = null;
    _protocol.dispose();
  }
}
