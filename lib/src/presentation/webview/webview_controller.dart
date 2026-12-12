import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/navigation_state/navigation_state.dart';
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
import '../../domain/usecases/create_web_view.dart';
import '../../domain/usecases/dispose_web_view.dart';
import '../../domain/usecases/go_back.dart';
import '../../domain/usecases/go_forward.dart';
import '../../domain/usecases/load_request.dart';
import '../../domain/usecases/read_navigation_state.dart';
import '../../domain/usecases/reload.dart';
import '../../domain/usecases/stop_loading.dart';

/// The app-facing controller of one live WebView.
///
/// Every method is a thin, typed dispatch over the generated use cases; the
/// controller adds only the lifecycle policy (a single view, typed refusals
/// after disposal, exactly-once disposal).
final class WebViewController {
  WebViewController({
    required this.handle,
    required WebViewPlatformPort port,
    required ZfaTaskRunner runner,
    ZfaContext? context,
  }) : _port = port,
       _runner = runner,
       _context = context ?? ZfaContext.root(traceId: 'webview-${handle.id}');

  /// The identity of the view this controller owns.
  final WebViewHandle handle;
  final WebViewPlatformPort _port;
  final ZfaTaskRunner _runner;
  final ZfaContext _context;
  bool _disposed = false;

  /// Whether [dispose] has run.
  bool get isDisposed => _disposed;

  /// Creates a view and returns its controller, or the typed failure.
  static Future<Result<WebViewController, AppFailure>> create({
    required WebViewPlatformPort port,
    required ZfaTaskRunner runner,
    String profileId = 'default',
    String? initialUrl,
    String settingsJson = '{}',
    ZfaContext? context,
  }) async {
    final result = await CreateWebViewUseCase(runner, port).call(
      CreateWebViewIntent(
        profileId: profileId,
        initialUrl: initialUrl,
        settingsJson: settingsJson,
      ),
      context ?? ZfaContext.root(traceId: 'webview-create'),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      WebViewController(
        handle: result.valueOrNull!,
        port: port,
        runner: runner,
        context: context,
      ),
    );
  }

  /// Loads a request in this view.
  Future<Result<NavigationState, AppFailure>> loadRequest({
    required String uri,
    String loadType = 'remote',
    String method = 'get',
    String headersJson = '{}',
    String? body,
    String? html,
    String? baseUri,
  }) {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return LoadRequestUseCase(_runner, _port).call(
      LoadRequestIntent(
        webViewId: handle.id,
        loadType: loadType,
        uri: uri,
        method: method,
        headersJson: headersJson,
        body: body,
        html: html,
        baseUri: baseUri,
      ),
      _context,
    );
  }

  /// Reloads the current document.
  Future<Result<NavigationState, AppFailure>> reload() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return ReloadUseCase(
      _runner,
      _port,
    ).call(ReloadIntent(webViewId: handle.id), _context);
  }

  /// Stops the in-flight load.
  Future<Result<NavigationState, AppFailure>> stopLoading() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return StopLoadingUseCase(
      _runner,
      _port,
    ).call(StopLoadingIntent(webViewId: handle.id), _context);
  }

  /// Navigates history one entry back.
  Future<Result<NavigationState, AppFailure>> goBack() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return GoBackUseCase(
      _runner,
      _port,
    ).call(GoBackIntent(webViewId: handle.id), _context);
  }

  /// Navigates history one entry forward.
  Future<Result<NavigationState, AppFailure>> goForward() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return GoForwardUseCase(
      _runner,
      _port,
    ).call(GoForwardIntent(webViewId: handle.id), _context);
  }

  /// Reads the current navigation state.
  Future<Result<NavigationState, AppFailure>> readNavigationState() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return ReadNavigationStateUseCase(
      _runner,
      _port,
    ).call(ReadNavigationStateIntent(webViewId: handle.id), _context);
  }

  /// Disposes the view exactly once.
  ///
  /// A second call is a no-op success; every later operation is refused with
  /// `webview.disposed` without touching the platform.
  Future<Result<WebViewHandle, AppFailure>> dispose() async {
    if (_disposed) return Result.ok(handle);
    _disposed = true;
    return DisposeWebViewUseCase(_runner, _port).call(
      DisposeWebViewIntent(webViewId: handle.id),
      _context,
    );
  }

  Result<T, AppFailure>? _refuseIfDisposed<T>() {
    if (!_disposed) return null;
    return Result.err(
      AppFailure.conflict(
        message: 'The WebView has been disposed',
        code: 'webview.disposed',
      ),
    );
  }
}
