import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/media_capture_state/media_capture_state.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_request/passkey_request.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
import 'package:zuraffa_webview/src/domain/entities/web_message/web_message.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';

part 'web_view_event.zorphy.dart';

@ZorphyUnion()
abstract class $WebViewEvent {}

@ZorphyUnion()
abstract class $Created implements $WebViewEvent {
  String get webViewId;
}

@ZorphyUnion()
abstract class $LoadStarted implements $WebViewEvent {
  String get webViewId;
  Uri get url;
}

@ZorphyUnion()
abstract class $ProgressChanged implements $WebViewEvent {
  String get webViewId;
  double get progress;
}

@ZorphyUnion()
abstract class $LoadStopped implements $WebViewEvent {
  String get webViewId;
  Uri? get url;
  String? get title;
}

@ZorphyUnion()
abstract class $LoadFailed implements $WebViewEvent {
  String get webViewId;
  String get code;
  String get message;
  int? get statusCode;
  bool? get isMainFrame;
}

@ZorphyUnion()
abstract class $NavigationStateChanged implements $WebViewEvent {
  String get webViewId;
  NavigationState get state;
}

@ZorphyUnion()
abstract class $BridgeMessageReceived implements $WebViewEvent {
  String get webViewId;
  String get messageId;
  String get handler;
  String get payloadJson;
  String get origin;
}

@ZorphyUnion()
abstract class $CaptureRecorded implements $WebViewEvent {
  String get webViewId;
  String get exchangeId;
}

@ZorphyUnion()
abstract class $Disposed implements $WebViewEvent {
  String get webViewId;
}

@ZorphyUnion()
abstract class $PageTitleChanged implements $WebViewEvent {
  String get webViewId;
  String get title;
}

@ZorphyUnion()
abstract class $PageUrlChanged implements $WebViewEvent {
  String get webViewId;
  Uri get url;
}

@ZorphyUnion()
abstract class $HistoryChanged implements $WebViewEvent {
  String get webViewId;
  bool get canGoBack;
  bool get canGoForward;
}

@ZorphyUnion()
abstract class $WebMessageReceived implements $WebViewEvent {
  String get webViewId;
  WebMessage get message;
}

@ZorphyUnion()
abstract class $PrintJobStateChanged implements $WebViewEvent {
  String get webViewId;
  String get jobId;
  PrintJobState get state;
}

@ZorphyUnion()
abstract class $MediaCaptureStateChanged implements $WebViewEvent {
  String get webViewId;
  MediaCaptureState get state;
}

@ZorphyUnion()
abstract class $PasskeyRequested implements $WebViewEvent {
  String get webViewId;
  PasskeyRequest get request;
}

@ZorphyUnion()
abstract class $NotificationPermissionRequested implements $WebViewEvent {
  String get webViewId;
  String get requestId;
}

@ZorphyUnion()
abstract class $NotificationClicked implements $WebViewEvent {
  String get webViewId;
  WebNotification get notification;
}

@ZorphyUnion()
abstract class $JavaScriptDialogRequested implements $WebViewEvent {
  String get webViewId;
  String get requestId;
  String get dialogKind;
  String get message;
  String get defaultText;
}

@ZorphyUnion()
abstract class $ConsoleMessageLogged implements $WebViewEvent {
  String get webViewId;
  String get level;
  String get text;
  String get source;
}

@ZorphyUnion()
abstract class $HttpErrorReceived implements $WebViewEvent {
  String get webViewId;
  Uri get url;
  int get statusCode;
}

@ZorphyUnion()
abstract class $NetworkErrorReceived implements $WebViewEvent {
  String get webViewId;
  Uri? get url;
  String get code;
  String get description;
}

@ZorphyUnion()
abstract class $ProcessTerminated implements $WebViewEvent {
  String get webViewId;
  String get reason;
}

@ZorphyUnion()
abstract class $ProcessUnresponsive implements $WebViewEvent {
  String get webViewId;
}

@ZorphyUnion()
abstract class $PermissionRequested implements $WebViewEvent {
  String get webViewId;
  String get requestId;
  String get resource;
  String get origin;
}

@ZorphyUnion()
abstract class $WindowRequested implements $WebViewEvent {
  String get webViewId;
  String get requestId;
  String get targetUrl;
  String get windowFeaturesJson;
}

@ZorphyUnion()
abstract class $NavigationRequested implements $WebViewEvent {
  String get webViewId;
  String get requestId;
  String get url;
  bool get isMainFrame;
  String get navigationType;
  bool get isResponse;
  String get mimeType;
  bool get canShowMIMEType;
  bool get shouldPerformDownload;
}

@ZorphyUnion()
abstract class $FileChooserRequested implements $WebViewEvent {
  String get webViewId;
  String get requestId;
  String get acceptTypesJson;
  bool get allowsMultiple;
}

@ZorphyUnion()
abstract class $FullscreenChanged implements $WebViewEvent {
  String get webViewId;
  bool get isFullscreen;
}

@ZorphyUnion()
abstract class $DownloadRequested implements $WebViewEvent {
  String get webViewId;
  String get requestId;
  String get url;
  String get mimeType;
  String get filename;
  String get disposition;
}

@ZorphyUnion()
abstract class $DownloadProgressChanged implements $WebViewEvent {
  String get webViewId;
  String get downloadId;
  int get receivedBytes;
  int get totalBytes;
  bool get done;
}

@ZorphyUnion()
abstract class $ContextMenuRequested implements $WebViewEvent {
  String get webViewId;
  String get requestId;
  String get linkUrl;
  String get imageUrl;
  String get selectionText;
  bool get isEditable;
  String get pageUrl;
}

@ZorphyUnion()
abstract class $ContextMenuEntrySelected implements $WebViewEvent {
  String get webViewId;
  String get entryId;
}

@ZorphyUnion()
abstract class $HttpAuthRequested implements $WebViewEvent {
  String get webViewId;
  String get challengeId;
  String get host;
  String get realm;
  String get scheme;
  bool get previousFailure;
}

@ZorphyUnion()
abstract class $ClientCertRequested implements $WebViewEvent {
  String get webViewId;
  String get challengeId;
  String get protectedSpace;
  String get certificateAuthoritiesJson;
}

@ZorphyUnion()
abstract class $ServerTrustRequested implements $WebViewEvent {
  String get webViewId;
  String get challengeId;
  String get protectedSpace;
  String get certificateJson;
}

@ZorphyUnion()
abstract class $SslErrorOccurred implements $WebViewEvent {
  String get webViewId;
  String get challengeId;
  String get url;
  String get certificateJson;
}

@ZorphyUnion()
abstract class $SafeBrowsingHitOccurred implements $WebViewEvent {
  String get webViewId;
  String get challengeId;
  String get threatenedUrl;
  String get threatType;
}
