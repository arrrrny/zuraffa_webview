import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/javascript_result_mapper.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_result/java_script_result.dart';

void main() {
  group('JavaScriptResultMapper (FR-013)', () {
    test('null, string, bool and number keep their type', () {
      expect(mapJavaScriptResult(null), isA<JavaScriptNull>());
      expect(
        mapJavaScriptResult('hi'),
        equals(JavaScriptString.fromTrusted(value: 'hi')),
      );
      expect(
        mapJavaScriptResult(true),
        equals(JavaScriptBoolean.fromTrusted(value: true)),
      );
      expect(
        mapJavaScriptResult(3),
        equals(JavaScriptNumber.fromTrusted(value: 3.0)),
      );
    });

    test('list and map become canonical JSON', () {
      final list = mapJavaScriptResult([1, 'a']);
      final map = mapJavaScriptResult({'k': true});

      expect(list, isA<JavaScriptList>());
      expect((list as JavaScriptList).valuesJson, '[1,"a"]');
      expect(map, isA<JavaScriptMap>());
      expect((map as JavaScriptMap).valueJson, '{"k":true}');
    });

    test('a native exception map keeps its message and stack', () {
      final result = mapJavaScriptResult(<String, Object?>{
        '__zuraffaException': true,
        'message': 'boom',
        'stack': 'https://a.test/x.js:1:2',
      });

      expect(result, isA<JavaScriptException>());
      final exception = result as JavaScriptException;
      expect(exception.message, 'boom');
      expect(exception.stack, contains('x.js'));
    });

    test('an unsupported value becomes a typed exception', () {
      final result = mapJavaScriptResult(Object());

      expect(result, isA<JavaScriptException>());
      expect((result as JavaScriptException).message, contains('Object'));
    });

    test('a response that cannot be encoded becomes a typed exception', () {
      final result = mapJavaScriptResult({'bad': Object()});

      expect(result, isA<JavaScriptException>());
    });
  });
}
