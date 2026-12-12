import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_result/java_script_result.dart';

String describe(JavaScriptResult result) => switch (result) {
  JavaScriptString() => 'string',
  JavaScriptNumber() => 'number',
  JavaScriptBoolean() => 'boolean',
  JavaScriptList() => 'list',
  JavaScriptMap() => 'map',
  JavaScriptNull() => 'null',
  JavaScriptException() => 'exception',
  JavaScriptResultTooLarge() => 'tooLarge',
  JavaScriptDisposed() => 'disposed',
};

void main() {
  group('JavaScriptResult (FR-013, FR-014)', () {
    test('is a closed union of every documented result shape', () {
      expect(describe, isA<String Function(JavaScriptResult)>());
    });
  });
}
