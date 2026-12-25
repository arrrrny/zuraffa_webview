part of 'webview_module.dart';

final class WebViewModule extends ZfaModule {
  WebViewModule({
    required this.port,
    this.failureMapper = const WebViewFailureMapper(),
    ZfaTaskRetryPolicy? retryPolicy,
    this.onTelemetry,
    this.telemetrySink,
    void Function(String webViewId)? onDisposed,
  }) : retryPolicy =
           retryPolicy ??
           ZfaTaskRetryPolicy.linear(
             maxAttempts: 2,
             retryBackoff: const Duration(milliseconds: 50),
           ),
       _onDisposedCallback = onDisposed;

  bool _started = false;

  /// Runs after a disposed view's handle is produced, so a host can tear down
  /// the view's capture session, pending dialogs and auth challenges.
  final void Function(String webViewId)? _onDisposedCallback;

  /// The classifier this module registers on the bootstrap.
  final WebViewFailureMapper failureMapper;

  /// The retry schedule every registered use case runs under.
  final ZfaTaskRetryPolicy retryPolicy;

  /// Receives the pipeline's `start` / `ok` / `error` events, or `null` for
  /// no telemetry.
  final void Function(String event, ZfaContext context)? onTelemetry;

  /// Receives the pipeline's structured span records, or `null` for none.
  ///
  /// The structured half of the telemetry tap: one OTel-shaped
  /// [TelemetryRecord] per pass, carrying the context's trace identity, the
  /// measured duration and the outcome. A `TelemetrySinkService` (such as the
  /// testing `RecordingTelemetrySink`) implements this narrow seam directly.
  final TelemetryInstrumentation? telemetrySink;

  /// Whether [start] has completed and [stop] has not run since.
  bool get isStarted => _started;

  @override
  String get id => 'zuraffa_webview';

  @override
  Set<String> get dependsOn => const <String>{};

  @override
  void registerDescriptors(ZfaTypeRegistry registry) {
    // WebViewHandle is the app-facing persisted entity of the bootstrap store;
    // the datasource-local stores (print jobs, profile store keys, pending
    // credential challenges) register their own descriptors where they are
    // built.
    registry.register(WebViewHandle.descriptor);
  }

  @override
  void configure(ZfaBootstrapBuilder builder) {
    builder.registerFailureClassifier(failureMapper.classify);
    builder.registerReaction(_registerCleanupCascade);
  }

  /// Registers the dispose cleanup cascade on [bus].
  ///
  /// A successful `DisposeWebViewIntent` answers the disposed [WebViewHandle];
  /// the reaction hands it to the host's teardown hook (stopping capture,
  /// settling pending dialogs and auth challenges, releasing pool slots) and
  /// chains a `StopCaptureIntent` for the view, so an active capture is ended
  /// through its registered use case. The chain ends when the capture log
  /// matches no further reaction.
  void _registerCleanupCascade(ZfaReactionBus bus) {
    bus.onSuccess<DisposeWebViewIntent, WebViewHandle>((intent, handle) {
      _onDisposedCallback?.call(handle.id);
      return StopCaptureIntent(webViewId: handle.id);
    }, reactionId: 'webview.dispose.cleanup');
  }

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
  factory WebViewModule.forPlatform() {
    final resolved = resolveWebViewAdapterForPlatform();
    if (resolved.isErr) {
      throw StateError(resolved.errorOrNull!.message);
    }
    return WebViewModule(port: resolved.valueOrNull!);
  }

  /// The platform adapter every use case shares.
  final WebViewPlatformPort port;

  /// Wraps a Zorphy boundary decoder as a strict intent decoder.
  @visibleForTesting
  static I Function(Map<String, Object?>) codec<I>(
    ZorphyBoundaryResult<I> Function(Map<String, Object?> raw) fromWire,
  ) =>
      (wire) => fromWire(wire).getOrThrow();

  /// Registers every WebView use case on [bootstrap], grouped by domain so a
  /// reviewer can read one capability group per registrar.
  void register(ZuraffaBootstrap bootstrap) {
    _registerNavigationUseCases(bootstrap);
    _registerStorageUseCases(bootstrap);
    _registerBridgeCaptureUseCases(bootstrap);
    _registerDelegateMediaUseCases(bootstrap);
  }

  /// Registers the navigation use cases: view creation/headless creation, disposal, the navigation flow and history.
  void _registerNavigationUseCases(ZuraffaBootstrap bootstrap) {
    _register<CreateWebViewIntent, WebViewHandle>(
      bootstrap,
      CreateWebViewIntent.descriptor.intentName,
      CreateWebViewIntent.fromWire,
      CreateWebViewUseCase(port),
    );
    _register<CreateHeadlessWebViewIntent, WebViewHandle>(
      bootstrap,
      CreateHeadlessWebViewIntent.descriptor.intentName,
      CreateHeadlessWebViewIntent.fromWire,
      CreateHeadlessWebViewUseCase(port),
    );
    _register<DisposeWebViewIntent, WebViewHandle>(
      bootstrap,
      DisposeWebViewIntent.descriptor.intentName,
      DisposeWebViewIntent.fromWire,
      DisposeWebViewUseCase(port),
    );
    _register<LoadRequestIntent, NavigationState>(
      bootstrap,
      LoadRequestIntent.descriptor.intentName,
      LoadRequestIntent.fromWire,
      LoadRequestUseCase(port),
    );
    _register<ReloadIntent, NavigationState>(
      bootstrap,
      ReloadIntent.descriptor.intentName,
      ReloadIntent.fromWire,
      ReloadUseCase(port),
    );
    _register<StopLoadingIntent, NavigationState>(
      bootstrap,
      StopLoadingIntent.descriptor.intentName,
      StopLoadingIntent.fromWire,
      StopLoadingUseCase(port),
    );
    _register<ReadNavigationStateIntent, NavigationState>(
      bootstrap,
      ReadNavigationStateIntent.descriptor.intentName,
      ReadNavigationStateIntent.fromWire,
      ReadNavigationStateUseCase(port),
    );
    _register<GoBackIntent, NavigationState>(
      bootstrap,
      GoBackIntent.descriptor.intentName,
      GoBackIntent.fromWire,
      GoBackUseCase(port),
    );
    _register<GoForwardIntent, NavigationState>(
      bootstrap,
      GoForwardIntent.descriptor.intentName,
      GoForwardIntent.fromWire,
      GoForwardUseCase(port),
    );
    _register<ReadWebHistoryIntent, WebHistory>(
      bootstrap,
      'ReadWebHistoryIntent',
      ReadWebHistoryIntent.fromWire,
      ReadWebHistoryUseCase(port),
    );
    _register<GoToHistoryEntryIntent, NavigationState>(
      bootstrap,
      'GoToHistoryEntryIntent',
      GoToHistoryEntryIntent.fromWire,
      GoToHistoryEntryUseCase(port),
    );
    _register<ReloadFromOriginIntent, NavigationState>(
      bootstrap,
      'ReloadFromOriginIntent',
      ReloadFromOriginIntent.fromWire,
      ReloadFromOriginUseCase(port),
    );
    _register<ReadPageInfoIntent, PageInfo>(
      bootstrap,
      'ReadPageInfoIntent',
      ReadPageInfoIntent.fromWire,
      ReadPageInfoUseCase(port),
    );
  }

  /// Registers the cookie and storage use cases.
  void _registerStorageUseCases(ZuraffaBootstrap bootstrap) {
    _register<SetCookieIntent, Cookie>(
      bootstrap,
      SetCookieIntent.descriptor.intentName,
      SetCookieIntent.fromWire,
      SetCookieUseCase(port),
    );
    _register<ReadCookiesIntent, CookieCollection>(
      bootstrap,
      ReadCookiesIntent.descriptor.intentName,
      ReadCookiesIntent.fromWire,
      ReadCookiesUseCase(port),
    );
    _register<DeleteCookieIntent, WebViewHandle>(
      bootstrap,
      DeleteCookieIntent.descriptor.intentName,
      DeleteCookieIntent.fromWire,
      DeleteCookieUseCase(port),
    );
    _register<WriteStorageIntent, StorageSnapshot>(
      bootstrap,
      WriteStorageIntent.descriptor.intentName,
      WriteStorageIntent.fromWire,
      WriteStorageUseCase(port),
    );
    _register<ReadStorageIntent, StorageSnapshot>(
      bootstrap,
      ReadStorageIntent.descriptor.intentName,
      ReadStorageIntent.fromWire,
      ReadStorageUseCase(port),
    );
    _register<ClearStorageIntent, StorageSnapshot>(
      bootstrap,
      ClearStorageIntent.descriptor.intentName,
      ClearStorageIntent.fromWire,
      ClearStorageUseCase(port),
    );
  }

  /// Registers the bridge, capture, screenshot, settings and orphaned-store use cases.
  void _registerBridgeCaptureUseCases(ZuraffaBootstrap bootstrap) {
    _register<EvaluateJavaScriptIntent, JavaScriptResult>(
      bootstrap,
      EvaluateJavaScriptIntent.descriptor.intentName,
      EvaluateJavaScriptIntent.fromWire,
      EvaluateJavaScriptUseCase(port),
    );
    _register<StartCaptureIntent, CaptureLog>(
      bootstrap,
      StartCaptureIntent.descriptor.intentName,
      StartCaptureIntent.fromWire,
      StartCaptureUseCase(port),
    );
    _register<StopCaptureIntent, CaptureLog>(
      bootstrap,
      StopCaptureIntent.descriptor.intentName,
      StopCaptureIntent.fromWire,
      StopCaptureUseCase(port),
    );
    _register<ReadCapturedExchangesIntent, CaptureLog>(
      bootstrap,
      ReadCapturedExchangesIntent.descriptor.intentName,
      ReadCapturedExchangesIntent.fromWire,
      ReadCapturedExchangesUseCase(port),
    );
    _register<OpenBrowserIntent, WebViewHandle>(
      bootstrap,
      OpenBrowserIntent.descriptor.intentName,
      OpenBrowserIntent.fromWire,
      OpenBrowserUseCase(port),
    );
    _register<CloseBrowserIntent, WebViewHandle>(
      bootstrap,
      CloseBrowserIntent.descriptor.intentName,
      CloseBrowserIntent.fromWire,
      CloseBrowserUseCase(port),
    );
    _register<ApplySettingsIntent, WebViewHandle>(
      bootstrap,
      'ApplySettingsIntent',
      ApplySettingsIntent.fromWire,
      ApplySettingsUseCase(port),
    );
    _register<CaptureScreenshotIntent, Screenshot>(
      bootstrap,
      'CaptureScreenshotIntent',
      CaptureScreenshotIntent.fromWire,
      CaptureScreenshotUseCase(port),
    );
    _register<StopMediaCaptureIntent, MediaCaptureState>(
      bootstrap,
      'StopMediaCaptureIntent',
      StopMediaCaptureIntent.fromWire,
      StopMediaCaptureUseCase(port),
    );
    _register<SweepOrphanedStoresIntent, SweptStoresResult>(
      bootstrap,
      'SweepOrphanedStoresIntent',
      SweepOrphanedStoresIntent.fromWire,
      SweepOrphanedStoresUseCase(port),
    );
  }

  /// Registers the proxy, credentials, localhost server, service worker, tracing, web-auth, print, find, PDF, archive and browser use cases.
  void _registerDelegateMediaUseCases(ZuraffaBootstrap bootstrap) {
    _register<SetProxyIntent, ProxySettings>(
      bootstrap,
      SetProxyIntent.descriptor.intentName,
      SetProxyIntent.fromWire,
      SetProxyUseCase(port),
    );
    _register<ReadProxyIntent, ProxySettings>(
      bootstrap,
      ReadProxyIntent.descriptor.intentName,
      ReadProxyIntent.fromWire,
      ReadProxyUseCase(port),
    );
    _register<ClearProxyIntent, ProxySettings>(
      bootstrap,
      ClearProxyIntent.descriptor.intentName,
      ClearProxyIntent.fromWire,
      ClearProxyUseCase(port),
    );
    _register<StoreCredentialsIntent, AuthCredentials>(
      bootstrap,
      StoreCredentialsIntent.descriptor.intentName,
      StoreCredentialsIntent.fromWire,
      StoreCredentialsUseCase(port),
    );
    _register<ReadCredentialsIntent, AuthCredentials>(
      bootstrap,
      ReadCredentialsIntent.descriptor.intentName,
      ReadCredentialsIntent.fromWire,
      ReadCredentialsUseCase(port),
    );
    _register<DeleteCredentialsIntent, AuthCredentials>(
      bootstrap,
      DeleteCredentialsIntent.descriptor.intentName,
      DeleteCredentialsIntent.fromWire,
      DeleteCredentialsUseCase(port),
    );
    _register<StartLocalhostServerIntent, LocalhostServer>(
      bootstrap,
      StartLocalhostServerIntent.descriptor.intentName,
      StartLocalhostServerIntent.fromWire,
      StartLocalhostServerUseCase(port),
    );
    _register<StopLocalhostServerIntent, LocalhostServer>(
      bootstrap,
      StopLocalhostServerIntent.descriptor.intentName,
      StopLocalhostServerIntent.fromWire,
      StopLocalhostServerUseCase(port),
    );
    _register<ListServiceWorkersIntent, ServiceWorkerList>(
      bootstrap,
      ListServiceWorkersIntent.descriptor.intentName,
      ListServiceWorkersIntent.fromWire,
      ListServiceWorkersUseCase(port),
    );
    _register<UnregisterServiceWorkerIntent, ServiceWorkerList>(
      bootstrap,
      UnregisterServiceWorkerIntent.descriptor.intentName,
      UnregisterServiceWorkerIntent.fromWire,
      UnregisterServiceWorkerUseCase(port),
    );
    _register<ConfigureTracingIntent, TracingSettings>(
      bootstrap,
      ConfigureTracingIntent.descriptor.intentName,
      ConfigureTracingIntent.fromWire,
      ConfigureTracingUseCase(port),
    );
    _register<StartTracingIntent, TracingSettings>(
      bootstrap,
      StartTracingIntent.descriptor.intentName,
      StartTracingIntent.fromWire,
      StartTracingUseCase(port),
    );
    _register<StopTracingIntent, TracingSettings>(
      bootstrap,
      StopTracingIntent.descriptor.intentName,
      StopTracingIntent.fromWire,
      StopTracingUseCase(port),
    );
    _register<StartWebAuthSessionIntent, WebAuthSessionResult>(
      bootstrap,
      StartWebAuthSessionIntent.descriptor.intentName,
      StartWebAuthSessionIntent.fromWire,
      StartWebAuthSessionUseCase(port),
    );
    _register<ListPrintJobsIntent, PrintJobList>(
      bootstrap,
      ListPrintJobsIntent.descriptor.intentName,
      ListPrintJobsIntent.fromWire,
      ListPrintJobsUseCase(port),
    );
    _register<CancelPrintJobIntent, PrintJobList>(
      bootstrap,
      CancelPrintJobIntent.descriptor.intentName,
      CancelPrintJobIntent.fromWire,
      CancelPrintJobUseCase(port),
    );
    _register<FindInPageIntent, FindSession>(
      bootstrap,
      'FindInPageIntent',
      FindInPageIntent.fromWire,
      FindInPageUseCase(port),
    );
    _register<FindNextIntent, FindSession>(
      bootstrap,
      'FindNextIntent',
      FindNextIntent.fromWire,
      FindNextUseCase(port),
    );
    _register<FindPreviousIntent, FindSession>(
      bootstrap,
      'FindPreviousIntent',
      FindPreviousIntent.fromWire,
      FindPreviousUseCase(port),
    );
    _register<ClearFindIntent, FindSession>(
      bootstrap,
      'ClearFindIntent',
      ClearFindIntent.fromWire,
      ClearFindUseCase(port),
    );
    _register<CreatePdfIntent, PdfDocument>(
      bootstrap,
      'CreatePdfIntent',
      CreatePdfIntent.fromWire,
      CreatePdfUseCase(port),
    );
    _register<PrintPageIntent, PrintJob>(
      bootstrap,
      'PrintPageIntent',
      PrintPageIntent.fromWire,
      PrintPageUseCase(port),
    );
    _register<SaveWebArchiveIntent, WebArchive>(
      bootstrap,
      'SaveWebArchiveIntent',
      SaveWebArchiveIntent.fromWire,
      SaveWebArchiveUseCase(port),
    );
    _register<OpenWebArchiveIntent, WebViewHandle>(
      bootstrap,
      'OpenWebArchiveIntent',
      OpenWebArchiveIntent.fromWire,
      OpenWebArchiveUseCase(port),
    );
  }

  /// The intent names registered so far, in registration order.
  @visibleForTesting
  List<String> get registeredIntentNames =>
      List<String>.unmodifiable(_registeredIntentNames);

  final List<String> _registeredIntentNames = <String>[];

  /// Wraps [useCase] in the runtime onion every registered use case runs
  /// through: telemetry outermost, then in-flight dedupe of identical intents,
  /// then the bounded retry schedule ([retryPolicy]) when [idempotent].
  ///
  /// Retrying a non-idempotent intent repeats its side effect (a timed-out
  /// print or capture runs twice), so [register] only enables it for the
  /// intents that are safe to repeat.
  ///
  /// The onion is composed once per registration and its middleware list is
  /// frozen, so every call of one use case intercepts in the same order.
  @visibleForTesting
  ZfaUseCase<I, O> compose<I extends ZorphyIntentBase, O>(
    ZfaUseCase<I, O> useCase, {
    bool idempotent = true,
  }) {
    final pipeline = ZfaPipeline<I, O>(
      middlewares: <ZfaMiddleware<I, O>>[
        TelemetryMiddleware<I, O>(
          onEvent: onTelemetry,
          instrumentation: telemetrySink,
        ),
        DedupeMiddleware<I, O>(),
        if (idempotent)
          RetryMiddleware<I, O>(
            maxAttempts: retryPolicy.maxAttempts,
            backoff: retryPolicy.backoff,
            jitter: retryPolicy.jitter,
          ),
      ],
    );
    return _PipelineUseCase<I, O>(pipeline, useCase);
  }

  /// The intent names whose effect is safe to repeat on a retryable failure:
  /// reads, listings and the idempotent stops. Anything that creates,
  /// captures, prints, saves or writes is deliberately absent.
  static const Set<String> _idempotentIntentNames = <String>{
    'ClearFindIntent',
    'CloseBrowserIntent',
    'FindInPageIntent',
    'FindNextIntent',
    'FindPreviousIntent',
    'ListPrintJobsIntent',
    'ListServiceWorkersIntent',
    'ReadCapturedExchangesIntent',
    'ReadCookiesIntent',
    'ReadCredentialsIntent',
    'ReadNavigationStateIntent',
    'ReadPageInfoIntent',
    'ReadProxyIntent',
    'ReadStorageIntent',
    'ReadWebHistoryIntent',
    'StopCaptureIntent',
    'StopLoadingIntent',
    'StopLocalhostServerIntent',
    'StopMediaCaptureIntent',
    'StopTracingIntent',
    'SweepOrphanedStoresIntent',
  };

  void _register<I extends ZorphyIntentBase, O>(
    ZuraffaBootstrap bootstrap,
    String intentName,
    ZorphyBoundaryResult<I> Function(Map<String, Object?>) fromWire,
    ZfaUseCase<I, O> useCase,
  ) {
    if (!_registeredIntentNames.contains(intentName)) {
      _registeredIntentNames.add(intentName);
    }
    bootstrap.registerUseCase<I, O>(
      intentName: intentName,
      decodeIntent: codec(fromWire),
      useCase: compose(
        useCase,
        idempotent: _idempotentIntentNames.contains(intentName),
      ),
    );
  }
}
