import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/auth_challenge_response/auth_challenge_response.dart';
import 'package:zuraffa_webview/src/domain/entities/content_blocker_rule/content_blocker_rule.dart';
import 'package:zuraffa_webview/src/domain/entities/injection_content/injection_content.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_rule/interception_rule.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import 'package:zuraffa_webview/src/domain/entities/notification_permission/notification_permission.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_result/passkey_result.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script/user_script.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script_group/user_script_group.dart';
import 'package:zuraffa_webview/src/domain/intents/apply_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/close_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_headless_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/capture_screenshot_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_find_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_pdf_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_in_page_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_next_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_previous_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/open_web_archive_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/print_page_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/save_web_archive_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_media_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/sweep_orphaned_stores_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/delete_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/evaluate_javascript_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_back_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_forward_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_to_history_entry_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/open_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_captured_exchanges_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_cookies_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_navigation_state_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_page_info_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_effective_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_proxy_intent/read_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_credentials_intent/read_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/delete_credentials_intent/delete_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_proxy_intent/set_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_proxy_intent/clear_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/store_credentials_intent/store_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_localhost_server_intent/start_localhost_server_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_localhost_server_intent/stop_localhost_server_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/list_service_workers_intent/list_service_workers_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/unregister_service_worker_intent/unregister_service_worker_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/configure_tracing_intent/configure_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_tracing_intent/start_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_tracing_intent/stop_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_web_auth_session_intent/start_web_auth_session_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/list_print_jobs_intent/list_print_jobs_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/cancel_print_job_intent/cancel_print_job_intent.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';
import 'package:zuraffa_webview/src/domain/intents/read_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_web_history_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_from_origin_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_loading_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/write_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';

import 'port_operations.dart';

import 'platform_port_contract.dart';

export 'port_operations.dart';

const String _settings =
    '{"javaScriptEnabled":true,'
    '"bridgeEnabled":true,'
    '"bridgeAllowedOrigins":["https://a.test"]}';

CreateWebViewIntent _createIntent() => CreateWebViewIntent(
  profileId: 'default',
  initialUrl: 'https://a.test/',
  settingsJson: _settings,
);

LoadRequestIntent _loadIntent(String webViewId) => LoadRequestIntent(
  webViewId: webViewId,
  loadType: 'remote',
  uri: 'https://a.test/next',
  method: 'get',
  headersJson: '{}',
);

UserScript _userScript(String id) => UserScript.fromTrusted(
  id: id,
  source: 'window.__parity = true;',
  injectionTime: const DocumentStart(),
  allowList: const [],
  blockList: const [],
);

typedef PortInvocation = Future<Result<Object?, AppFailure>> Function(
  WebViewPlatformPort port,
  String webViewId,
  ZfaContext context,
);

/// One row of the parity matrix: a port operation and how to invoke it.
final class PortOperationCase {
  const PortOperationCase(this.name, this.invoke, {this.needsView = true});

  final String name;
  final PortInvocation invoke;

  /// Whether the operation is invoked on an existing view id.
  final bool needsView;
}

/// The invocation table, one row per [portOperations] entry.
List<PortOperationCase> portOperationCases() => [
  PortOperationCase(
    'readNavigationState',
    (port, id, context) => port.readNavigationState(
      ReadNavigationStateIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'loadRequest',
    (port, id, context) =>
        port.loadRequest(_loadIntent(id), requestId: 'op', context: context),
  ),
  PortOperationCase(
    'reload',
    (port, id, context) => port.reload(
      ReloadIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'stopLoading',
    (port, id, context) => port.stopLoading(
      StopLoadingIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'goBack',
    (port, id, context) => port.goBack(
      GoBackIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'goForward',
    (port, id, context) => port.goForward(
      GoForwardIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'disposeView',
    (port, id, context) => port.disposeView(
      DisposeWebViewIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'createView',
    (port, id, context) =>
        port.createView(_createIntent(), requestId: 'op', context: context),
    needsView: false,
  ),
  PortOperationCase(
    'evaluateJavaScript',
    (port, id, context) => port.evaluateJavaScript(
      EvaluateJavaScriptIntent(webViewId: id, script: '1 + 1'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'setInterceptionRules',
    (port, id, context) =>
        port.setInterceptionRules(id, const <InterceptionRule>[]),
  ),
  PortOperationCase(
    'applySettings',
    (port, id, context) => port.applySettings(
      ApplySettingsIntent(webViewId: id, settingsJson: _settings),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'addUserScript',
    (port, id, context) => port.addUserScript(id, _userScript('a')),
  ),
  PortOperationCase(
    'removeUserScript',
    (port, id, context) => port.removeUserScript(id, 'a'),
  ),
  PortOperationCase('userScripts', (port, id, context) => port.userScripts(id)),
  PortOperationCase(
    'setCookie',
    (port, id, context) => port.setCookie(
      SetCookieIntent(
        webViewId: id,
        name: 'n',
        value: 'v',
        domain: 'a.test',
        path: '/',
        secure: false,
        httpOnly: false,
        sameSite: 'lax',
      ),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'readCookies',
    (port, id, context) => port.readCookies(
      ReadCookiesIntent(webViewId: id, url: 'https://a.test/'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'writeStorage',
    (port, id, context) => port.writeStorage(
      WriteStorageIntent(
        webViewId: id,
        area: 'local',
        entriesJson: '{"k":"v"}',
      ),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'readStorage',
    (port, id, context) => port.readStorage(
      ReadStorageIntent(webViewId: id, area: 'local'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'clearStorage',
    (port, id, context) => port.clearStorage(
      ClearStorageIntent(webViewId: id, area: 'local'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'createHeadlessView',
    (port, id, context) => port.createHeadlessView(
      CreateHeadlessWebViewIntent(
        profileId: 'default',
        initialUrl: 'https://a.test/',
        settingsJson: _settings,
      ),
      requestId: 'op',
      context: context,
    ),
    needsView: false,
  ),
  PortOperationCase(
    'clearCookies',
    (port, id, context) => port.clearCookies(id),
  ),
  PortOperationCase(
    'deleteCookie',
    (port, id, context) => port.deleteCookie(
      DeleteCookieIntent(webViewId: id, name: 'n'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'startCapture',
    (port, id, context) => port.startCapture(
      StartCaptureIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'stopCapture',
    (port, id, context) => port.stopCapture(
      StopCaptureIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'readCapturedExchanges',
    (port, id, context) => port.readCapturedExchanges(
      ReadCapturedExchangesIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'registerBridgeHandler',
    (port, id, context) =>
        port.registerBridgeHandler(id, 'echo', (payload) async => payload),
  ),
  PortOperationCase(
    'unregisterBridgeHandler',
    (port, id, context) => port.unregisterBridgeHandler(id, 'echo'),
  ),
  PortOperationCase(
    'sendBridgeMessage',
    (port, id, context) => port.sendBridgeMessage(id, 'echo', '{}'),
  ),
  PortOperationCase(
    'openBrowser',
    (port, id, context) => port.openBrowser(
      OpenBrowserIntent(url: 'https://a.test/'),
      requestId: 'op',
      context: context,
    ),
    needsView: false,
  ),
  PortOperationCase(
    'closeBrowser',
    (port, id, context) => port.closeBrowser(
      CloseBrowserIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'goToHistoryEntry',
    (port, id, context) => port.goToHistoryEntry(
      GoToHistoryEntryIntent(webViewId: id, index: 0),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'readWebHistory',
    (port, id, context) => port.readWebHistory(
      ReadWebHistoryIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'reloadFromOrigin',
    (port, id, context) => port.reloadFromOrigin(
      ReloadFromOriginIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'readEffectiveSettings',
    (port, id, context) => port.readEffectiveSettings(
      ReadEffectiveSettingsIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'readPageInfo',
    (port, id, context) => port.readPageInfo(
      ReadPageInfoIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'setProxy',
    (port, id, context) => port.setProxy(
      SetProxyIntent(host: '127.0.0.1', port: 8080, bypassList: const []),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'readProxy',
    (port, id, context) =>
        port.readProxy(ReadProxyIntent(), requestId: 'op', context: context),
  ),
  PortOperationCase(
    'clearProxy',
    (port, id, context) =>
        port.clearProxy(ClearProxyIntent(), requestId: 'op', context: context),
  ),
  PortOperationCase(
    'storeCredentials',
    (port, id, context) => port.storeCredentials(
      StoreCredentialsIntent(
        host: 'a.test',
        realm: 'realm',
        username: 'user',
        password: 'secret',
      ),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'readCredentials',
    (port, id, context) => port.readCredentials(
      ReadCredentialsIntent(host: 'a.test', realm: 'realm'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'deleteCredentials',
    (port, id, context) => port.deleteCredentials(
      DeleteCredentialsIntent(host: 'a.test', realm: 'realm'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'startLocalhostServer',
    (port, id, context) => port.startLocalhostServer(
      StartLocalhostServerIntent(root: '/tmp', port: 8080),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'stopLocalhostServer',
    (port, id, context) => port.stopLocalhostServer(
      StopLocalhostServerIntent(),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'listServiceWorkers',
    (port, id, context) => port.listServiceWorkers(
      ListServiceWorkersIntent(),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'unregisterServiceWorker',
    (port, id, context) => port.unregisterServiceWorker(
      UnregisterServiceWorkerIntent(scope: 'https://a.test/'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'configureTracing',
    (port, id, context) => port.configureTracing(
      ConfigureTracingIntent(categories: const ['webview']),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'startTracing',
    (port, id, context) => port.startTracing(
      StartTracingIntent(),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'stopTracing',
    (port, id, context) => port.stopTracing(
      StopTracingIntent(),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'startWebAuthSession',
    (port, id, context) => port.startWebAuthSession(
      StartWebAuthSessionIntent(
        url: 'https://a.test/auth',
        callbackScheme: 'app',
      ),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'listPrintJobs',
    (port, id, context) => port.listPrintJobs(
      ListPrintJobsIntent(),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'cancelPrintJob',
    (port, id, context) => port.cancelPrintJob(
      CancelPrintJobIntent(jobId: 'job'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'injectStyle',
    (port, id, context) => port.injectStyle(
      id,
      const StringInjection.fromTrusted(content: 'body { color: red; }'),
      injectionTime: const DocumentStart(),
    ),
  ),
  PortOperationCase(
    'injectJavaScript',
    (port, id, context) => port.injectJavaScript(
      id,
      const StringInjection.fromTrusted(content: 'window.__x = 1;'),
      injectionTime: const DocumentStart(),
    ),
  ),
  PortOperationCase(
    'addUserScriptGroup',
    (port, id, context) => port.addUserScriptGroup(
      id,
      UserScriptGroup.fromTrusted(
        id: 'group',
        injectionTime: const DocumentStart(),
        forMainFrameOnly: true,
        scripts: const [
          StringInjection.fromTrusted(content: 'window.__g = 1;'),
        ],
        styles: const [],
      ),
    ),
  ),
  PortOperationCase(
    'removeUserScriptGroup',
    (port, id, context) => port.removeUserScriptGroup(id, 'group'),
  ),
  PortOperationCase(
    'listStorageOrigins',
    (port, id, context) => port.listStorageOrigins(id, area: 'local'),
  ),
  PortOperationCase(
    'readOriginStorage',
    (port, id, context) =>
        port.readOriginStorage(id, 'https://a.test', 'local'),
  ),
  PortOperationCase(
    'deleteOriginStorage',
    (port, id, context) =>
        port.deleteOriginStorage(id, 'https://a.test', area: 'local'),
  ),
  PortOperationCase(
    'deleteAllStorage',
    (port, id, context) => port.deleteAllStorage(id),
  ),
  PortOperationCase(
    'createWebMessageChannel',
    (port, id, context) => port.createWebMessageChannel(id),
  ),
  PortOperationCase(
    'postWebMessage',
    (port, id, context) => port.postWebMessage(id, 'chan', '{}'),
  ),
  PortOperationCase(
    'closeWebMessageChannel',
    (port, id, context) => port.closeWebMessageChannel(id, 'chan'),
  ),
  PortOperationCase(
    'setPullToRefresh',
    (port, id, context) => port.setPullToRefresh(id, true),
  ),
  PortOperationCase(
    'takeDroppedFiles',
    (port, id, context) => port.takeDroppedFiles(id),
  ),
  PortOperationCase(
    'setContextMenuEntries',
    (port, id, context) =>
        port.setContextMenuEntries(id, const <({String id, String label})>[]),
  ),
  PortOperationCase(
    'reportViewSize',
    (port, id, context) =>
        port.reportViewSize(id, width: 100, height: 100, devicePixelRatio: 1),
  ),
  PortOperationCase(
    'insertText',
    (port, id, context) => port.insertText(id, 'hello'),
  ),
  PortOperationCase(
    'respondToAuthChallenge',
    (port, id, context) => port.respondToAuthChallenge(
      id,
      'challenge',
      HttpAuthCancelled.fromTrusted(),
    ),
  ),
  PortOperationCase(
    'printPage',
    (port, id, context) => port.printPage(
      PrintPageIntent(
        webViewId: id,
        jobName: 'job',
        pageWidth: 612,
        pageHeight: 792,
        marginTop: 0,
        marginRight: 0,
        marginBottom: 0,
        marginLeft: 0,
        background: true,
        copies: 1,
      ),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'createPdf',
    (port, id, context) => port.createPdf(
      CreatePdfIntent(
        webViewId: id,
        pageWidth: 612,
        pageHeight: 792,
        marginTop: 0,
        marginRight: 0,
        marginBottom: 0,
        marginLeft: 0,
        background: true,
      ),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'captureScreenshot',
    (port, id, context) => port.captureScreenshot(
      CaptureScreenshotIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'saveWebArchive',
    (port, id, context) => port.saveWebArchive(
      SaveWebArchiveIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'openWebArchive',
    (port, id, context) => port.openWebArchive(
      OpenWebArchiveIntent(
        webViewId: id,
        data: const <int>[1, 2, 3],
        mimeType: 'application/x-webarchive',
      ),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'findInPage',
    (port, id, context) => port.findInPage(
      FindInPageIntent(webViewId: id, query: 'needle'),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'findNext',
    (port, id, context) => port.findNext(
      FindNextIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'findPrevious',
    (port, id, context) => port.findPrevious(
      FindPreviousIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'clearFind',
    (port, id, context) => port.clearFind(
      ClearFindIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'stopMediaCapture',
    (port, id, context) => port.stopMediaCapture(
      StopMediaCaptureIntent(webViewId: id),
      requestId: 'op',
      context: context,
    ),
  ),
  PortOperationCase(
    'respondToPasskey',
    (port, id, context) =>
        port.respondToPasskey(id, 'missing', PasskeyCancelled.fromTrusted()),
  ),
  PortOperationCase(
    'respondToNotificationPermission',
    (port, id, context) => port.respondToNotificationPermission(
      id,
      'missing',
      NotificationDenied.fromTrusted(),
    ),
  ),
  PortOperationCase(
    'respondToJavaScriptDialog',
    (port, id, context) => port.respondToJavaScriptDialog(
      id,
      'missing',
      JavaScriptDialogResponse.fromTrusted(accepted: false, text: null),
    ),
  ),
  PortOperationCase(
    'respondToPermission',
    (port, id, context) => port.respondToPermission(id, 'missing', false),
  ),
  PortOperationCase(
    'respondToWindow',
    (port, id, context) => port.respondToWindow(id, 'missing', false),
  ),
  PortOperationCase(
    'respondToNavigation',
    (port, id, context) => port.respondToNavigation(id, 'missing', false),
  ),
  PortOperationCase(
    'respondToFileChooser',
    (port, id, context) =>
        port.respondToFileChooser(id, 'missing', const <String>[]),
  ),
  PortOperationCase(
    'respondToDownload',
    (port, id, context) => port.respondToDownload(id, 'missing', false),
  ),
  PortOperationCase(
    'respondToContextMenu',
    (port, id, context) => port.respondToContextMenu(id, 'missing'),
  ),
  PortOperationCase(
    'addContentBlockerRules',
    (port, id, context) =>
        port.addContentBlockerRules(id, const <ContentBlockerRule>[]),
  ),
  PortOperationCase(
    'removeContentBlockerRules',
    (port, id, context) => port.removeContentBlockerRules(id, const <String>[]),
  ),
  PortOperationCase(
    'showNotification',
    (port, id, context) => port.showNotification(
      id,
      WebNotification.fromTrusted(
        id: 'n1',
        title: 'T',
        body: 'B',
        dataJson: '{}',
      ),
    ),
  ),
  PortOperationCase(
    'sweepOrphanedStores',
    (port, id, context) => port.sweepOrphanedStores(
      SweepOrphanedStoresIntent(activeProfileIds: const <String>['default']),
      requestId: 'op',
      context: context,
    ),
    needsView: false,
  ),
];

Future<String> _openView(PortHarness harness, ZfaContext context) async {
  if (!harness.port.capabilities.supportedOperations.contains('createView')) {
    return 'missing-view';
  }
  final created = await harness.port.createView(
    _createIntent(),
    requestId: 'setup',
    context: context,
  );
  expect(
    created.isOk,
    isTrue,
    reason: 'a declared createView must succeed: ${created.errorOrNull}',
  );
  return created.valueOrNull!.id;
}

/// Operations that can settle without touching the platform, and the only
/// outcomes allowed when they do.
///
/// Every other declared operation must reach the platform. Each entry states
/// why its operation may stay adapter-side, so an over-declaration cannot slip
/// in silently: a new one fails until it is deliberately added here.
final Map<String, bool Function(Result<Object?, AppFailure>)>
adapterServedOutcomes = {
  // The user-script registry and the interception evaluator live in the
  // adapter; the platform is never asked.
  'userScripts': (result) => result.isOk,
  'setInterceptionRules': (result) => result.isOk,
  // Nothing to apply (or the settings were rejected) before the host call.
  'applySettings': (result) =>
      result.isOk || result.errorOrNull?.code == 'webview.invalidRequest',
  // No live channel: the adapter refuses typed.
  'postWebMessage': (result) =>
      result.errorOrNull?.code == 'webview.channelClosed',
  'closeWebMessageChannel': (result) =>
      result.errorOrNull?.code == 'webview.channelClosed',
  // The bridge registry lives in the adapter.
  'registerBridgeHandler': (result) => result.isOk,
  'unregisterBridgeHandler': (result) =>
      result.errorOrNull?.code == 'webview.bridgeHandlerGone',
  // No such script group: the adapter refuses typed.
  'removeUserScriptGroup': (result) =>
      result.errorOrNull?.code == 'webview.notFound',
  // No capture session: an empty log settles without the platform.
  'readCapturedExchanges': (result) => result.isOk,
  'stopCapture': (result) => result.isOk,
  // No such pending request: the adapter refuses typed before the host call.
  'respondToPasskey': (result) =>
      result.errorOrNull?.code == 'webview.invalidRequest',
  // No challenge was delivered, so the answer is refused typed before the
  // platform is asked (FR-010).
  'respondToAuthChallenge': (result) =>
      result.errorOrNull?.code == 'webview.staleChallenge',
  'respondToNotificationPermission': (result) =>
      result.errorOrNull?.code == 'webview.invalidRequest',
  'respondToJavaScriptDialog': (result) =>
      result.errorOrNull?.code == 'webview.invalidRequest',
  'respondToPermission': (result) =>
      result.errorOrNull?.code == 'webview.invalidRequest',
  'respondToWindow': (result) =>
      result.errorOrNull?.code == 'webview.invalidRequest',
  'respondToNavigation': (result) =>
      result.errorOrNull?.code == 'webview.invalidRequest',
  'respondToFileChooser': (result) =>
      result.errorOrNull?.code == 'webview.invalidRequest',
  'respondToDownload': (result) =>
      result.errorOrNull?.code == 'webview.invalidRequest',
  'respondToContextMenu': (result) =>
      result.errorOrNull?.code == 'webview.invalidRequest',
  // The page has not been granted notification permission, so the adapter
  // refuses before asking the host to show anything.
  'showNotification': (result) =>
      result.errorOrNull?.code == 'webview.notificationDenied',
};

/// Runs the parity matrix: one row per port operation, asserting that the
/// adapter's descriptor and its observed behavior agree exactly (FR-002,
/// FR-003, FR-004, FR-005, FR-008).
void runPlatformParityMatrix(
  String name,
  PortHarness Function() harnessFactory,
) {
  group('$name parity matrix', () {
    late PortHarness harness;
    late ZfaContext context;

    setUp(() {
      harness = harnessFactory();
      context = ZfaContext.root(traceId: 'parity');
    });

    tearDown(() => harness.close());

    test('the descriptor names only port operations, once each', () {
      final declared = harness.port.capabilities.supportedOperations;
      expect(
        declared.toSet().difference(
          portOperations.toSet().union(hostRoutedOperations),
        ),
        isEmpty,
      );
      expect(declared.length, declared.toSet().length);
    });

    for (final operation in portOperationCases()) {
      test('${operation.name}: descriptor and behavior agree', () async {
        final declared = harness.port.capabilities.supportedOperations.contains(
          operation.name,
        );
        final webViewId = operation.needsView
            ? await _openView(harness, context)
            : 'unused-view';
        final callsBefore = harness.platformCalls;

        final result = await operation.invoke(harness.port, webViewId, context);

        final callsAfter = harness.platformCalls;
        final calls = callsBefore == null || callsAfter == null
            ? null
            : callsAfter - callsBefore;
        if (declared) {
          expect(
            result.errorOrNull?.code,
            isNot('webview.unsupported'),
            reason: 'a declared operation must be attempted: ${operation.name}',
          );
          final allowance = adapterServedOutcomes[operation.name];
          if (calls != null) {
            expect(
              calls > 0 || (allowance?.call(result) ?? false),
              isTrue,
              reason:
                  'a declared operation must reach the platform unless it '
                  'settles adapter-side with a documented outcome: '
                  '${operation.name} ($calls calls, $result)',
            );
          }
        } else {
          expect(
            result.errorOrNull?.code,
            'webview.unsupported',
            reason:
                'an undeclared operation must refuse typed: '
                '${operation.name}',
          );
          if (calls != null) {
            expect(
              calls,
              0,
              reason:
                  'an undeclared operation must not reach the platform: '
                  '${operation.name}',
            );
          }
        }
        if (result.isErr) {
          expect(result.errorOrNull, isA<AppFailure>());
          expect(result.errorOrNull!.code, isNotEmpty);
        }
      });
    }
  });
}
