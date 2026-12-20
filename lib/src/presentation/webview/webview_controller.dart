import 'dart:async';
import 'dart:convert';

import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/effective_settings/effective_settings.dart';
import '../../domain/ports/print_job_registry.dart';
import '../../domain/ports/profile_store_key_resolver.dart';
import '../../domain/entities/capture_log/capture_log.dart';
import '../../domain/entities/find_session/find_session.dart';
import '../../domain/entities/media_capture_state/media_capture_state.dart';
import '../../domain/entities/pdf_document/pdf_document.dart';
import '../../domain/entities/pdf_options/pdf_options.dart';
import '../../domain/entities/print_job/print_job.dart';
import '../../domain/entities/print_settings/print_settings.dart';
import '../../domain/entities/screenshot/screenshot.dart';
import '../../domain/entities/web_archive/web_archive.dart';
import '../../domain/entities/cookie/cookie.dart';
import '../../domain/entities/cookie_collection/cookie_collection.dart';
import '../../domain/entities/injection_content/injection_content.dart';
import '../../domain/entities/content_blocker_rule/content_blocker_rule.dart';
import '../../domain/entities/dropped_file/dropped_file.dart';
import '../../domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import '../../domain/entities/java_script_result/java_script_result.dart';
import '../../domain/entities/navigation_state/navigation_state.dart';
import '../../domain/entities/notification_permission/notification_permission.dart';
import '../../domain/entities/page_info/page_info.dart';
import '../../domain/entities/auth_challenge_response/auth_challenge_response.dart';
import '../../domain/entities/passkey_request/passkey_request.dart';
import '../../domain/entities/passkey_result/passkey_result.dart';
import '../../domain/entities/web_history/web_history.dart';
import '../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../domain/entities/script_injection_time/script_injection_time.dart';
import '../../domain/entities/settings_report/settings_report.dart';
import '../../domain/entities/storage_snapshot/storage_snapshot.dart';
import '../../domain/entities/user_script/user_script.dart';
import '../../domain/entities/user_script_group/user_script_group.dart';
import '../../domain/entities/web_message/web_message.dart';
import '../../domain/entities/web_message_channel/web_message_channel.dart';
import '../../domain/entities/web_notification/web_notification.dart';
import '../../domain/entities/web_view_event/web_view_event.dart';
import '../../domain/entities/web_view_handle/web_view_handle.dart';
import '../../domain/intents/read_effective_settings_intent.dart';
import '../../domain/intents/apply_settings_intent.dart';
import '../../domain/intents/capture_screenshot_intent.dart';
import '../../domain/intents/clear_find_intent.dart';
import '../../domain/intents/create_pdf_intent.dart';
import '../../domain/intents/find_in_page_intent.dart';
import '../../domain/intents/find_next_intent.dart';
import '../../domain/intents/find_previous_intent.dart';
import '../../domain/intents/open_web_archive_intent.dart';
import '../../domain/intents/print_page_intent.dart';
import '../../domain/intents/save_web_archive_intent.dart';
import '../../domain/intents/stop_media_capture_intent.dart';
import '../../domain/intents/clear_storage_intent.dart';
import '../../domain/intents/close_browser_intent.dart';
import '../../domain/intents/create_headless_webview_intent.dart';
import '../../domain/intents/create_webview_intent.dart';
import '../../domain/intents/delete_cookie_intent.dart';
import '../../domain/intents/dispose_webview_intent.dart';
import '../../domain/intents/evaluate_javascript_intent.dart';
import '../../domain/intents/go_back_intent.dart';
import '../../domain/intents/go_forward_intent.dart';
import '../../domain/intents/go_to_history_entry_intent.dart';
import '../../domain/intents/load_request_intent.dart';
import '../../domain/intents/read_page_info_intent.dart';
import '../../domain/intents/read_web_history_intent.dart';
import '../../domain/intents/reload_from_origin_intent.dart';
import '../../domain/intents/open_browser_intent.dart';
import '../../domain/intents/read_captured_exchanges_intent.dart';
import '../../domain/intents/read_cookies_intent.dart';
import '../../domain/intents/read_navigation_state_intent.dart';
import '../../domain/intents/start_capture_intent.dart';
import '../../domain/intents/stop_capture_intent.dart';
import '../../domain/intents/read_storage_intent.dart';
import '../../domain/intents/set_cookie_intent.dart';
import '../../domain/intents/write_storage_intent.dart';
import '../../domain/intents/reload_intent.dart';
import '../../domain/intents/stop_loading_intent.dart';
import '../../domain/ports/webview_platform_port.dart';
import '../../domain/usecases/read_effective_settings.dart';
import 'javascript_evaluation.dart';
import '../../domain/usecases/apply_settings.dart';
import '../../domain/usecases/capture_screenshot.dart';
import '../../domain/usecases/clear_find.dart';
import '../../domain/usecases/create_pdf.dart';
import '../../domain/usecases/find_in_page.dart';
import '../../domain/usecases/find_next.dart';
import '../../domain/usecases/find_previous.dart';
import '../../domain/usecases/open_web_archive.dart';
import '../../domain/usecases/print_page.dart';
import '../../domain/usecases/save_web_archive.dart';
import '../../domain/usecases/stop_media_capture.dart';
import '../../domain/usecases/clear_storage.dart';
import '../../domain/usecases/close_browser.dart';
import '../../domain/usecases/create_headless_web_view.dart';
import '../../domain/usecases/create_web_view.dart';
import '../../domain/usecases/delete_cookie.dart';
import '../../domain/usecases/dispose_web_view.dart';
import '../../domain/usecases/evaluate_java_script.dart';
import '../../domain/usecases/go_back.dart';
import '../../domain/usecases/go_forward.dart';
import '../../domain/usecases/go_to_history_entry.dart';
import '../../domain/usecases/load_request.dart';
import '../../domain/usecases/read_page_info.dart';
import '../../domain/usecases/read_web_history.dart';
import '../../domain/usecases/reload_from_origin.dart';
import '../../domain/usecases/open_browser.dart';
import '../../domain/usecases/read_captured_exchanges.dart';
import '../../domain/usecases/read_cookies.dart';
import '../../domain/usecases/read_navigation_state.dart';
import '../../domain/usecases/read_storage.dart';
import '../../domain/usecases/reload.dart';
import '../../domain/usecases/set_cookie.dart';
import '../../domain/usecases/start_capture.dart';
import '../../domain/usecases/stop_capture.dart';
import '../../domain/usecases/write_storage.dart';
import '../../domain/usecases/stop_loading.dart';

part 'controller/webview_controller_bridge.dart';
part 'controller/webview_controller_browsing.dart';
part 'controller/webview_controller_delegates.dart';
part 'controller/webview_controller_storage.dart';
part 'controller/webview_navigation_controller.dart';

/// The app-facing controller of one live WebView.
///
/// Every method is a thin, typed dispatch over the generated use cases; the
/// controller adds only the lifecycle policy (a single view, typed refusals
/// after disposal, exactly-once disposal).
// The concrete `_refuseIfDisposed` lives in the browsing facet, so that facet
// is applied last: the last mixin in a `with` clause is the most specific, and
// its implementation wins over the abstract declarations the other facets
// carry for their own type-checking.
final class WebViewController
    with
        _WebViewControllerStorage,
        _WebViewControllerBridge,
        _WebViewControllerDelegates,
        _WebViewControllerBrowsing {
  WebViewController({
    required WebViewHandle handle,
    required WebViewPlatformPort port,
    ZfaContext? context,
  }) : this._(
         handle,
         port,
         context ?? ZfaContext.root(traceId: 'webview-${handle.id}'),
       );

  WebViewController._(this.handle, this._port, this._context) {
    _eventSubscription = events.listen(_onEvent);
  }

  /// The identity of the view this controller owns.
  @override
  final WebViewHandle handle;

  @override
  final WebViewPlatformPort _port;
  @override
  final ZfaContext _context;

  /// The reactive navigation core: this feature's [ZfaController].
  ///
  /// The facade owns the platform operations; the controller owns the
  /// navigation state and the intent transition template.
  @override
  late final _WebViewNavigationController _navigation =
      _WebViewNavigationController(this);

  /// The latest page snapshot read from the platform, or null before the
  /// first [readPageInfo].
  @override
  late final ZfaSignal<PageInfo?> _pageInfo = ZfaSignal<PageInfo?>(this, null);

  /// The cached back-forward list, or null when it is unknown or stale.
  @override
  late final ZfaSignal<WebHistory?> _webHistory = ZfaSignal<WebHistory?>(
    this,
    null,
  );

  /// Distinguishes otherwise identical create requests.
  static int _instanceCounter = 0;
  Stream<WebViewEvent>? _events;
  StreamSubscription<WebViewEvent>? _eventSubscription;
  @override
  final StreamController<WebMessage> _webMessages =
      StreamController<WebMessage>.broadcast();
  @override
  final Set<String> _openChannels = <String>{};
  @override
  late final PrintJobRegistry _printJobs = _port.createPrintJobRegistry();
  @override
  MediaCaptureState? _mediaCaptureState;
  @override
  FindSession? _findSession;
  @override
  bool _disposed = false;

  /// What the platform adapter supports.
  PlatformCapabilities get capabilities => _port.capabilities;

  /// The live navigation state, driven only by engine events.
  ///
  /// A [ZfaSignal], so widget bindings subscribe through `ZfaSignalBuilder`
  /// and any effect reading it re-runs on change.
  ///
  /// The controller owns every write: it is the property of this controller,
  /// not a handle for callers to mutate. [ZfaSignal] has no read-only view, so
  /// its `value` setter is technically reachable from any holder; treat the
  /// exposed signals as read-only and never assign to them.
  ZfaSignal<NavigationState> get navigationState => _navigation.state;

  /// The controller's reactive state (the [ZfaController] contract).
  ZfaSignal<NavigationState> get state => _navigation.state;

  /// The latest page snapshot, or null before the first [readPageInfo].
  ///
  /// Read-only by contract, like [navigationState].
  ZfaSignal<PageInfo?> get pageInfo => _pageInfo;

  /// The cached back-forward list, or null when unknown or stale.
  ///
  /// Read-only by contract, like [navigationState].
  ZfaSignal<WebHistory?> get webHistory => _webHistory;

  /// The lifecycle of the latest [dispatch].
  ///
  /// Read-only by contract, like [navigationState].
  ZfaSignal<AsyncSlice<NavigationState>> get navigationSlice =>
      _navigation._slice;

  /// Whether the engine reports a back entry (reactive).
  ///
  /// A convenience projection, not a deduplicating selector: [ZfaComputed]
  /// notifies its subscribers on every navigation-state write, even when the
  /// bool is unchanged (a progress tick re-runs anything bound to it).
  ZfaComputed<bool> get canGoBack => _navigation._canGoBack;

  /// Whether the engine reports a forward entry (reactive).
  ///
  /// Like [canGoBack], it does not dedupe.
  ZfaComputed<bool> get canGoForward => _navigation._canGoForward;

  /// Whether a load is in flight (reactive).
  ///
  /// Like [canGoBack], it does not dedupe.
  ZfaComputed<bool> get isLoading => _navigation._isLoading;

  /// The events of this view, in engine order.
  @override
  Stream<WebViewEvent> get events => _events ??= _port.eventsOf(handle.id);

  /// Whether [dispose] has run.
  bool get isDisposed => _disposed;

  /// Creates a view and returns its controller, or the typed failure.
  ///
  /// [incognito] resolves the profile to an ephemeral store key: views of the
  /// same profile share it in this process, and nothing survives a restart
  /// (FR-008). A named profile keeps its name as the store key (FR-007).
  static Future<Result<WebViewController, AppFailure>> create({
    required WebViewPlatformPort port,
    String profileId = 'default',
    bool incognito = false,
    ProfileStoreKeyResolver? profiles,
    String? initialUrl,
    String settingsJson = '{}',
    ZfaContext? context,
  }) async {
    final storeKey = _storeKey(
      profileId,
      incognito,
      profiles ?? port.profileStoreKeys,
    );
    if (storeKey == null) return _invalidProfile();
    final result = await CreateWebViewUseCase(port).call(
      CreateWebViewIntent(
        profileId: storeKey,
        initialUrl: initialUrl,
        settingsJson: settingsJson,
        // Each call is a distinct view: the instance id keeps two identical
        // creates from sharing one handle.
        instanceId: 'instance-${_instanceCounter++}',
      ),
      context ?? ZfaContext.root(traceId: 'webview-create'),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      WebViewController(
        handle: result.valueOrNull!,
        port: port,
        context: context,
      ),
    );
  }

  /// Creates a headless view (no widget tree) and returns its controller.
  ///
  /// It exposes the same controller contract as [create]; only the engine
  /// hosting differs (FR-026).
  static Future<Result<WebViewController, AppFailure>> createHeadless({
    required WebViewPlatformPort port,
    String profileId = 'default',
    bool incognito = false,
    ProfileStoreKeyResolver? profiles,
    String? initialUrl,
    String settingsJson = '{}',
    int? maxLiveInstances,
    ZfaContext? context,
  }) async {
    final storeKey = _storeKey(
      profileId,
      incognito,
      profiles ?? port.profileStoreKeys,
    );
    if (storeKey == null) return _invalidProfile();
    final result = await CreateHeadlessWebViewUseCase(port).call(
      CreateHeadlessWebViewIntent(
        profileId: storeKey,
        initialUrl: initialUrl,
        settingsJson: settingsJson,
        maxLiveInstances: maxLiveInstances,
      ),
      context ?? ZfaContext.root(traceId: 'webview-create-headless'),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      WebViewController(
        handle: result.valueOrNull!,
        port: port,
        context: context,
      ),
    );
  }

  /// Opens the in-app browser at [url] and returns its controller.
  ///
  /// The platform adapter checks the URL scheme before any view is created.
  static Future<Result<WebViewController, AppFailure>> openBrowser({
    required WebViewPlatformPort port,
    required String url,
    String? chromeJson,
    ZfaContext? context,
  }) async {
    final result = await OpenBrowserUseCase(port).call(
      OpenBrowserIntent(url: url, chromeJson: chromeJson),
      context ?? ZfaContext.root(traceId: 'webview-open-browser'),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      WebViewController(
        handle: result.valueOrNull!,
        port: port,
        context: context,
      ),
    );
  }

  /// Disposes the view exactly once.
  ///
  /// A second call is a no-op success; every later operation is refused with
  /// `webview.disposed` without touching the platform. Teardown runs under a
  /// fresh root context: a caller context that is cancelled or past its
  /// deadline (the usual `finally` cleanup) must never abort the dispose
  /// before it reaches the platform port.
  Future<Result<WebViewHandle, AppFailure>> dispose() async {
    if (_disposed) return Result.ok(handle);
    _disposed = true;
    _navigation.dispose();
    await _eventSubscription?.cancel();
    _eventSubscription = null;
    _openChannels.clear();
    await _webMessages.close();
    await _printJobs.dispose();
    return DisposeWebViewUseCase(_port).call(
      DisposeWebViewIntent(webViewId: handle.id),
      ZfaContext.root(traceId: _context.traceId),
    );
  }

  void _onEvent(WebViewEvent event) {
    if (_disposed) return;
    final current = _navigation._state.value;
    switch (event) {
      case LoadStarted(:final url):
        _navigation._state.value = current.copyWith(
          url: url,
          isLoading: true,
          progress: 0,
        );
      case ProgressChanged(:final progress):
        _navigation._state.value = current.copyWith(
          progress: progress,
          isLoading: progress < 1,
        );
      case LoadStopped(:final url, :final title):
        _navigation._state.value = current.copyWith(
          url: url ?? current.url,
          title: title,
          isLoading: false,
          progress: 1,
        );
      case LoadFailed():
        _navigation._state.value = current.copyWith(isLoading: false);
      case NavigationStateChanged(:final state):
        _navigation._state.value = state;
      case Disposed():
        _navigation._state.value = current.copyWith(isLoading: false);
      case PageTitleChanged(:final title):
        _navigation._state.value = current.copyWith(title: title);
      case PageUrlChanged(:final url):
        _navigation._state.value = current.copyWith(url: url);
      case HistoryChanged(:final canGoBack, :final canGoForward):
        // The back-forward list changed, so any cached copy is stale and any
        // read still in flight from before the change is dropped.
        _webHistorySerial++;
        _webHistory.value = null;
        _navigation._state.value = current.copyWith(
          canGoBack: canGoBack,
          canGoForward: canGoForward,
        );
      case WebMessageReceived(:final message):
        // A message on a closed (or never opened) channel is dropped.
        if (_openChannels.contains(message.channelId)) {
          _webMessages.add(message);
        }
      case PrintJobStateChanged(:final jobId, :final state):
        _printJobs.transition(jobId, state);
      case MediaCaptureStateChanged(:final state):
        _mediaCaptureState = state;
      case Created() ||
          BridgeMessageReceived() ||
          CaptureRecorded() ||
          PasskeyRequested() ||
          NotificationPermissionRequested() ||
          NotificationClicked() ||
          JavaScriptDialogRequested() ||
          ConsoleMessageLogged() ||
          HttpErrorReceived() ||
          NetworkErrorReceived() ||
          ProcessTerminated() ||
          ProcessUnresponsive() ||
          PermissionRequested() ||
          WindowRequested() ||
          NavigationRequested() ||
          FileChooserRequested() ||
          FullscreenChanged() ||
          DownloadRequested() ||
          DownloadProgressChanged() ||
          ContextMenuRequested() ||
          ContextMenuEntrySelected() ||
          HttpAuthRequested() ||
          ClientCertRequested() ||
          ServerTrustRequested() ||
          SslErrorOccurred() ||
          SafeBrowsingHitOccurred():
        break;
    }
  }
}
