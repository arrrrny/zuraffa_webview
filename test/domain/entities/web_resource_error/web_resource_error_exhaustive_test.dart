import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_resource_error/web_resource_error.dart';

/// Exhaustive, default-free switch: compiles only when the union is closed and
/// every documented failure kind has exactly one leaf.
String classify(WebResourceError error) => switch (error) {
  NetworkError() => 'network',
  TimeoutError() => 'timeout',
  HttpError() => 'http',
  CancelledError() => 'cancelled',
  TlsError() => 'tls',
  PlatformUnsupportedError() => 'unsupported',
  PermissionError() => 'permission',
  DisposedError() => 'disposed',
  CapacityExceededError() => 'capacity',
  ResultTooLargeError() => 'tooLarge',
  BridgeOriginDeniedError() => 'originDenied',
  UnknownPlatformError() => 'unknown',
};

void main() {
  group('WebResourceError (FR-006, FR-048)', () {
    test('is a closed union with one leaf per failure kind', () {
      expect(classify, isA<String Function(WebResourceError)>());
    });

    test('each leaf carries its required detail', () {
      expect(
        HttpError.fromTrusted(message: 'm', statusCode: 404).statusCode,
        404,
      );
      expect(
        PlatformUnsupportedError.fromTrusted(
          message: 'm',
          capability: 'capture',
        ).capability,
        'capture',
      );
      expect(
        UnknownPlatformError.fromTrusted(
          message: 'm',
          platformCode: 'native-7',
        ).platformCode,
        'native-7',
      );
      expect(
        CapacityExceededError.fromTrusted(message: 'm', cap: 3).cap,
        3,
      );
      expect(
        PermissionError.fromTrusted(message: 'm', origin: 'https://a.test')
            .origin,
        'https://a.test',
      );
    });
  });
}
