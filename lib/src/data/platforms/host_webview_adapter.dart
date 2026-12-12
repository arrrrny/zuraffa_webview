import 'dart:convert';

import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/navigation_state/navigation_state.dart';
import '../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../domain/entities/web_view_event/web_view_event.dart';
import '../../domain/entities/web_view_handle/web_view_handle.dart';
import '../../domain/intents/create_webview_intent.dart';
import '../../domain/intents/dispose_webview_intent.dart';
import '../../domain/intents/go_back_intent.dart';
import '../../domain/intents/go_forward_intent.dart';
import '../../domain/intents/load_request_intent.dart';
import '../../domain/intents/read_navigation_state_intent.dart';
import '../../domain/intents/reload_intent.dart';
import '../../domain/intents/stop_loading_intent.dart';
import '../../domain/ports/webview_platform_port.dart';
import '../datasources/webview_event_stream.dart';
import 'webview_content_host.dart';

/// The host-backed platform adapter: one implementation of the port over a
/// [WebViewContentHost].
///
/// It owns lifecycle policy only (live-view tracking, typed refusals, event
/// stream teardown); the engine work belongs to the host (an iframe on Web, a
/// method channel on native platforms). A host that cannot perform an
/// operation answers with a typed failure instead of pretending.
final class HostWebViewAdapter implements WebViewPlatformPort {
  HostWebViewAdapter(this._host);

  final WebViewContentHost _host;
  final Set<String> _live = <String>{};
  final Map<String, WebViewEventStream> _events = <String, WebViewEventStream>{};

  @override
  String get platform => 'web';

  @override
  PlatformCapabilities get capabilities => _host.capabilities;

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      _events.putIfAbsent(
        webViewId,
        () => WebViewEventStream(_host.eventsOf(webViewId)),
      ).stream;

  @override
  Future<Result<WebViewHandle, AppFailure>> createView(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_isJsonObject(intent.settingsJson)) {
      return Result.err(
        AppFailure.unexpected(
          message: 'settingsJson is not a JSON object',
          code: 'webview.invalidRequest',
        ),
      );
    }
    final created = await _host.createView(
      initialUrl: intent.initialUrl ?? 'about:blank',
      settingsJson: intent.settingsJson,
    );
    if (created.isErr) return Result.err(created.errorOrNull!);
    final id = created.valueOrNull!;
    _live.add(id);
    return Result.ok(WebViewHandle.fromTrusted(id: id));
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> disposeView(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    final id = intent.webViewId;
    if (!_live.remove(id)) {
      // Idempotent: a second dispose is a no-op success (FR-007).
      return Result.ok(WebViewHandle.fromTrusted(id: id));
    }
    final result = await _host.disposeView(id);
    await _events.remove(id)?.dispose();
    return result.isErr
        ? Result.err(result.errorOrNull!)
        : Result.ok(WebViewHandle.fromTrusted(id: id));
  }

  @override
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    final uri = Uri.tryParse(intent.uri ?? '');
    if (uri == null) {
      return Future.value(
        Result.err(
          AppFailure.unexpected(
            message: 'uri is not a valid URI',
            code: 'webview.invalidRequest',
          ),
        ),
      );
    }
    return _guard(
      'loadRequest',
      intent.webViewId,
      () => _host.navigate(intent.webViewId, uri)
          .then(_thenRead),
    );
  }

  @override
  Future<Result<NavigationState, AppFailure>> reload(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'loadRequest',
    intent.webViewId,
    () => _host.reload(intent.webViewId).then(_thenRead),
  );

  @override
  Future<Result<NavigationState, AppFailure>> stopLoading(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'loadRequest',
    intent.webViewId,
    () => _host.stop(intent.webViewId).then(_thenRead),
  );

  @override
  Future<Result<NavigationState, AppFailure>> goBack(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'loadRequest',
    intent.webViewId,
    () => _host.goBack(intent.webViewId).then(_thenRead),
  );

  @override
  Future<Result<NavigationState, AppFailure>> goForward(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'loadRequest',
    intent.webViewId,
    () => _host.goForward(intent.webViewId).then(_thenRead),
  );

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'loadRequest',
    intent.webViewId,
    () => _host.readNavigationState(intent.webViewId),
  );

  Future<Result<NavigationState, AppFailure>> _guard(
    String capability,
    String webViewId,
    Future<Result<NavigationState, AppFailure>> Function() operation,
  ) {
    if (!_live.contains(webViewId)) {
      return Future.value(
        Result.err(
          AppFailure.conflict(
            message: 'The WebView has been disposed',
            code: 'webview.disposed',
          ),
        ),
      );
    }
    if (!capabilities.supportedOperations.contains(capability)) {
      return Future.value(
        Result.err(
          AppFailure.unexpected(
            message: 'The platform does not support $capability',
            code: 'webview.unsupported',
          ),
        ),
      );
    }
    return operation();
  }

  Future<Result<NavigationState, AppFailure>> _thenRead(
    Result<void, AppFailure> result,
  ) {
    if (result.isErr) {
      return Future.value(Result.err(result.errorOrNull!));
    }
    return Future.value(Result.ok(_idleState()));
  }

  NavigationState _idleState() => NavigationState.fromTrusted(
    url: null,
    title: null,
    isLoading: false,
    progress: 0,
    canGoBack: false,
    canGoForward: false,
  );

  bool _isJsonObject(String raw) {
    try {
      return jsonDecode(raw) is Map<String, Object?>;
    } on FormatException {
      return false;
    }
  }
}
