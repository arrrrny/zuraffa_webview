import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/bridge_direction/bridge_direction.dart';

String describe(BridgeDirection direction) => switch (direction) {
  PageToApp() => 'pageToApp',
  AppToPage() => 'appToPage',
};

void main() {
  group('BridgeDirection (FR-035)', () {
    test('is a closed union of the two directions', () {
      expect(describe, isA<String Function(BridgeDirection)>());
    });
  });
}
