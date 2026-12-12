import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/capture_log/capture_log.dart';

void main() {
  test('wraps exchanges and round-trips', () {
    final log = CaptureLog.fromTrusted(exchanges: const []);

    expect(log.exchanges, isEmpty);
    expect(CaptureLog.fromWire(log.toWire()).valueOrNull, equals(log));
  });
}
