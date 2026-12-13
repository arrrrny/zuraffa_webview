import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa/zuraffa.dart';

import '../data/platforms/platform_adapter_selector.dart';
import '../domain/entities/capture_log/capture_log.dart';
import '../domain/entities/cookie/cookie.dart';
import '../domain/entities/cookie_collection/cookie_collection.dart';
import '../domain/entities/java_script_result/java_script_result.dart';
import '../domain/entities/navigation_state/navigation_state.dart';
import '../domain/entities/storage_snapshot/storage_snapshot.dart';
import '../domain/entities/web_view_handle/web_view_handle.dart';
import '../domain/intents/clear_storage_intent.dart';
import '../domain/intents/close_browser_intent.dart';
import '../domain/intents/create_headless_webview_intent.dart';
import '../domain/intents/create_webview_intent.dart';
import '../domain/intents/delete_cookie_intent.dart';
import '../domain/intents/dispose_webview_intent.dart';
import '../domain/intents/evaluate_javascript_intent.dart';
import '../domain/intents/go_back_intent.dart';
import '../domain/intents/go_forward_intent.dart';
import '../domain/intents/load_request_intent.dart';
import '../domain/intents/open_browser_intent.dart';
import '../domain/intents/read_captured_exchanges_intent.dart';
import '../domain/intents/read_cookies_intent.dart';
import '../domain/intents/read_navigation_state_intent.dart';
import '../domain/intents/read_storage_intent.dart';
import '../domain/intents/reload_intent.dart';
import '../domain/intents/set_cookie_intent.dart';
import '../domain/intents/start_capture_intent.dart';
import '../domain/intents/stop_capture_intent.dart';
import '../domain/intents/stop_loading_intent.dart';
import '../domain/intents/write_storage_intent.dart';
import '../domain/ports/webview_platform_port.dart';
import '../domain/usecases/clear_storage.dart';
import '../domain/usecases/close_browser.dart';
import '../domain/usecases/create_headless_web_view.dart';
import '../domain/usecases/create_web_view.dart';
import '../domain/usecases/delete_cookie.dart';
import '../domain/usecases/dispose_web_view.dart';
import '../domain/usecases/evaluate_java_script.dart';
import '../domain/usecases/go_back.dart';
import '../domain/usecases/go_forward.dart';
import '../domain/usecases/load_request.dart';
import '../domain/usecases/open_browser.dart';
import '../domain/usecases/read_captured_exchanges.dart';
import '../domain/usecases/read_cookies.dart';
import '../domain/usecases/read_navigation_state.dart';
import '../domain/usecases/read_storage.dart';
import '../domain/usecases/reload.dart';
import '../domain/usecases/set_cookie.dart';
import '../domain/usecases/start_capture.dart';
import '../domain/usecases/stop_capture.dart';
import '../domain/usecases/stop_loading.dart';
import '../domain/usecases/write_storage.dart';

/// Registers every WebView use case on a bootstrapped Zuraffa application.
///
/// It is also the package's [ZfaModule]: it owns the persisted
/// [WebViewHandle] descriptor and the module lifecycle, while every capability
/// arrives through the constructor-injected [port] and [runner].
final class WebViewModule implements ZfaModule {
  WebViewModule({required this.port, required this.runner});

  bool _started = false;

  /// Whether [start] has completed and [stop] has not run since.
  bool get isStarted => _started;

  @override
  String get id => 'zuraffa_webview';

  @override
  Set<String> get dependsOn => const <String>{};

  @override
  void registerDescriptors(ZfaTypeRegistry registry) {
    registry.register(WebViewHandle.descriptor);
  }

  @override
  void configure(ZfaBootstrapBuilder builder) {}

  @override
  Future<Result<void, AppFailure>> start(ZfaContext context) async {
    final abort = context.abortFailure;
    if (abort != null) return Err(abort);
    _started = true;
    return const Ok<void, AppFailure>(null);
  }

  @override
  Future<void> stop() async {
    _started = false;
  }

  /// Binds the one adapter installed for the running platform.
  ///
  /// Throws a [StateError] when the platform has none (Web until its lane
  /// ships, or an unknown platform) - a misconfigured app should fail loudly
  /// at startup rather than with a missing port later.
  factory WebViewModule.forPlatform({required ZfaTaskRunner runner}) {
    final resolved = resolveWebViewAdapterForPlatform();
    if (resolved.isErr) {
      throw StateError(resolved.errorOrNull!.message);
    }
    return WebViewModule(port: resolved.valueOrNull!, runner: runner);
  }

  /// The platform adapter every use case shares.
  final WebViewPlatformPort port;

  /// The durable runner the use cases execute on.
  final ZfaTaskRunner runner;

  /// Wraps a Zorphy boundary decoder as a strict intent decoder.
  @visibleForTesting
  static I Function(Map<String, Object?>) codec<I>(
    ZorphyBoundaryResult<I> Function(Map<String, Object?> raw) fromWire,
  ) =>
      (wire) => fromWire(wire).getOrThrow();

  /// Registers every WebView use case on [bootstrap].
  void register(ZuraffaBootstrap bootstrap) {
    _register<CreateWebViewIntent, WebViewHandle>(
      bootstrap,
      'CreateWebViewIntent',
      CreateWebViewIntent.fromWire,
      CreateWebViewUseCase(runner, port),
    );
    _register<CreateHeadlessWebViewIntent, WebViewHandle>(
      bootstrap,
      'CreateHeadlessWebViewIntent',
      CreateHeadlessWebViewIntent.fromWire,
      CreateHeadlessWebViewUseCase(runner, port),
    );
    _register<DisposeWebViewIntent, WebViewHandle>(
      bootstrap,
      'DisposeWebViewIntent',
      DisposeWebViewIntent.fromWire,
      DisposeWebViewUseCase(runner, port),
    );
    _register<LoadRequestIntent, NavigationState>(
      bootstrap,
      'LoadRequestIntent',
      LoadRequestIntent.fromWire,
      LoadRequestUseCase(runner, port),
    );
    _register<ReloadIntent, NavigationState>(
      bootstrap,
      'ReloadIntent',
      ReloadIntent.fromWire,
      ReloadUseCase(runner, port),
    );
    _register<StopLoadingIntent, NavigationState>(
      bootstrap,
      'StopLoadingIntent',
      StopLoadingIntent.fromWire,
      StopLoadingUseCase(runner, port),
    );
    _register<ReadNavigationStateIntent, NavigationState>(
      bootstrap,
      'ReadNavigationStateIntent',
      ReadNavigationStateIntent.fromWire,
      ReadNavigationStateUseCase(runner, port),
    );
    _register<GoBackIntent, NavigationState>(
      bootstrap,
      'GoBackIntent',
      GoBackIntent.fromWire,
      GoBackUseCase(runner, port),
    );
    _register<GoForwardIntent, NavigationState>(
      bootstrap,
      'GoForwardIntent',
      GoForwardIntent.fromWire,
      GoForwardUseCase(runner, port),
    );
    _register<EvaluateJavaScriptIntent, JavaScriptResult>(
      bootstrap,
      'EvaluateJavaScriptIntent',
      EvaluateJavaScriptIntent.fromWire,
      EvaluateJavaScriptUseCase(runner, port),
    );
    _register<SetCookieIntent, Cookie>(
      bootstrap,
      'SetCookieIntent',
      SetCookieIntent.fromWire,
      SetCookieUseCase(runner, port),
    );
    _register<ReadCookiesIntent, CookieCollection>(
      bootstrap,
      'ReadCookiesIntent',
      ReadCookiesIntent.fromWire,
      ReadCookiesUseCase(runner, port),
    );
    _register<DeleteCookieIntent, WebViewHandle>(
      bootstrap,
      'DeleteCookieIntent',
      DeleteCookieIntent.fromWire,
      DeleteCookieUseCase(runner, port),
    );
    _register<WriteStorageIntent, StorageSnapshot>(
      bootstrap,
      'WriteStorageIntent',
      WriteStorageIntent.fromWire,
      WriteStorageUseCase(runner, port),
    );
    _register<ReadStorageIntent, StorageSnapshot>(
      bootstrap,
      'ReadStorageIntent',
      ReadStorageIntent.fromWire,
      ReadStorageUseCase(runner, port),
    );
    _register<ClearStorageIntent, StorageSnapshot>(
      bootstrap,
      'ClearStorageIntent',
      ClearStorageIntent.fromWire,
      ClearStorageUseCase(runner, port),
    );
    _register<StartCaptureIntent, CaptureLog>(
      bootstrap,
      'StartCaptureIntent',
      StartCaptureIntent.fromWire,
      StartCaptureUseCase(runner, port),
    );
    _register<StopCaptureIntent, CaptureLog>(
      bootstrap,
      'StopCaptureIntent',
      StopCaptureIntent.fromWire,
      StopCaptureUseCase(runner, port),
    );
    _register<ReadCapturedExchangesIntent, CaptureLog>(
      bootstrap,
      'ReadCapturedExchangesIntent',
      ReadCapturedExchangesIntent.fromWire,
      ReadCapturedExchangesUseCase(runner, port),
    );
    _register<OpenBrowserIntent, WebViewHandle>(
      bootstrap,
      'OpenBrowserIntent',
      OpenBrowserIntent.fromWire,
      OpenBrowserUseCase(runner, port),
    );
    _register<CloseBrowserIntent, WebViewHandle>(
      bootstrap,
      'CloseBrowserIntent',
      CloseBrowserIntent.fromWire,
      CloseBrowserUseCase(runner, port),
    );
  }

  void _register<I extends ZorphyIntentBase, O>(
    ZuraffaBootstrap bootstrap,
    String intentName,
    ZorphyBoundaryResult<I> Function(Map<String, Object?>) fromWire,
    ZfaDurableUseCase<I, O> useCase,
  ) {
    bootstrap.registerUseCase<I, O>(
      intentName: intentName,
      decodeIntent: codec(fromWire),
      useCase: useCase.toUseCase(),
    );
  }
}
