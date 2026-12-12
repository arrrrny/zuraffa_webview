import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_resource_error.zorphy.dart';

@ZorphyUnion()
abstract class $WebResourceError {}

@ZorphyUnion()
abstract class $NetworkError implements $WebResourceError {
  String get message;
  int? get statusCode;
}

@ZorphyUnion()
abstract class $TimeoutError implements $WebResourceError {
  String get message;
}

@ZorphyUnion()
abstract class $HttpError implements $WebResourceError {
  String get message;
  int get statusCode;
}

@ZorphyUnion()
abstract class $CancelledError implements $WebResourceError {
  String get message;
}

@ZorphyUnion()
abstract class $TlsError implements $WebResourceError {
  String get message;
}

@ZorphyUnion()
abstract class $PlatformUnsupportedError implements $WebResourceError {
  String get message;
  String get capability;
}

@ZorphyUnion()
abstract class $PermissionError implements $WebResourceError {
  String get message;
  String? get origin;
}

@ZorphyUnion()
abstract class $DisposedError implements $WebResourceError {
  String get message;
}

@ZorphyUnion()
abstract class $CapacityExceededError implements $WebResourceError {
  String get message;
  int get cap;
}

@ZorphyUnion()
abstract class $ResultTooLargeError implements $WebResourceError {
  String get message;
  int get limitBytes;
}

@ZorphyUnion()
abstract class $BridgeOriginDeniedError implements $WebResourceError {
  String get origin;
}

@ZorphyUnion()
abstract class $UnknownPlatformError implements $WebResourceError {
  String get message;
  String? get platformCode;
}
