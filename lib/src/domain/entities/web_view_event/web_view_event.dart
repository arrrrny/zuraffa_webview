import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/media_capture_state/media_capture_state.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';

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
}

@ZorphyUnion()
abstract class $NavigationStateChanged implements $WebViewEvent {
  String get webViewId;
  Uri? get url;
  String? get title;
  double get progress;
  bool get canGoBack;
  bool get canGoForward;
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
  String get channelId;
  String get dataJson;
  String get sourceOrigin;
  String get sourceFrameId;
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
  String get requestId;
  String get requestKind;
  String get relyingParty;
  String get challenge;
  String? get userJson;
  String get optionsJson;
}

@ZorphyUnion()
abstract class $NotificationPermissionRequested implements $WebViewEvent {
  String get webViewId;
  String get requestId;
}

@ZorphyUnion()
abstract class $NotificationClicked implements $WebViewEvent {
  String get webViewId;
  String get notificationId;
  String get title;
  String get body;
  String get dataJson;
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
