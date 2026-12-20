import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/media_capture_state/media_capture_state.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

/// Exhaustive, default-free switch over the lifecycle union.
String describe(WebViewEvent event) => switch (event) {
  Created() => 'created',
  LoadStarted() => 'loadStarted',
  ProgressChanged() => 'progress',
  LoadStopped() => 'loadStopped',
  LoadFailed() => 'loadFailed',
  NavigationStateChanged() => 'navigationState',
  BridgeMessageReceived() => 'bridgeMessage',
  CaptureRecorded() => 'captureRecorded',
  Disposed() => 'disposed',
  PageTitleChanged() => 'pageTitleChanged',
  PageUrlChanged() => 'pageUrlChanged',
  HistoryChanged() => 'historyChanged',
  WebMessageReceived() => 'webMessageReceived',
  PrintJobStateChanged() => 'printJobStateChanged',
  MediaCaptureStateChanged() => 'mediaCaptureStateChanged',
  PasskeyRequested() => 'passkeyRequested',
  NotificationPermissionRequested() => 'notificationPermissionRequested',
  NotificationClicked() => 'notificationClicked',
  JavaScriptDialogRequested() => 'javaScriptDialogRequested',
  ConsoleMessageLogged() => 'consoleMessageLogged',
  HttpErrorReceived() => 'httpErrorReceived',
  NetworkErrorReceived() => 'networkErrorReceived',
  ProcessTerminated() => 'processTerminated',
  ProcessUnresponsive() => 'processUnresponsive',
  PermissionRequested() => 'permissionRequested',
  WindowRequested() => 'windowRequested',
  NavigationRequested() => 'navigationRequested',
  FileChooserRequested() => 'fileChooserRequested',
  FullscreenChanged() => 'fullscreenChanged',
  DownloadRequested() => 'downloadRequested',
  DownloadProgressChanged() => 'downloadProgressChanged',
  ContextMenuRequested() => 'contextMenuRequested',
  ContextMenuEntrySelected() => 'contextMenuEntrySelected',
  HttpAuthRequested() => 'httpAuthRequested',
  ClientCertRequested() => 'clientCertRequested',
  ServerTrustRequested() => 'serverTrustRequested',
  SslErrorOccurred() => 'sslErrorOccurred',
  SafeBrowsingHitOccurred() => 'safeBrowsingHitOccurred',
};

void main() {
  group('WebViewEvent (FR-006)', () {
    test('is a closed lifecycle union with one leaf per event kind', () {
      expect(describe, isA<String Function(WebViewEvent)>());
    });

    test('the page-state leaves carry their payloads (FR-009..FR-011)', () {
      expect(
        describe(PageTitleChanged.fromTrusted(webViewId: 'w1', title: 'Title')),
        'pageTitleChanged',
      );
      expect(
        describe(
          PageUrlChanged.fromTrusted(
            webViewId: 'w1',
            url: Uri.parse('https://a.test/'),
          ),
        ),
        'pageUrlChanged',
      );
      expect(
        describe(
          HistoryChanged.fromTrusted(
            webViewId: 'w1',
            canGoBack: true,
            canGoForward: false,
          ),
        ),
        'historyChanged',
      );
    });
    test('the print and media leaves carry their payloads', () {
      expect(
        describe(
          PrintJobStateChanged.fromTrusted(
            webViewId: 'w1',
            jobId: 'j1',
            state: PrintJobCompleted(),
          ),
        ),
        'printJobStateChanged',
      );
      expect(
        describe(
          MediaCaptureStateChanged.fromTrusted(
            webViewId: 'w1',
            state: MediaCaptureStarted.fromTrusted(
              camera: true,
              microphone: false,
            ),
          ),
        ),
        'mediaCaptureStateChanged',
      );
    });
  });
}
