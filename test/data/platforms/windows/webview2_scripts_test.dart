import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/windows/webview2_scripts.dart';

void main() {
  group('decodePageInfo (FR-001, FR-003)', () {
    test('decodes a full snapshot', () {
      final info = decodePageInfo(
        '{"url":"https://a.test/x","title":"A","loading":true,'
        '"secure":true,"originalUrl":"https://a.test/"}',
      );

      expect(info['url'], 'https://a.test/x');
      expect(info['originalUrl'], 'https://a.test/');
      expect(info['title'], 'A');
      expect(info['isLoading'], isTrue);
      expect(info['hasOnlySecureContent'], isTrue);
    });

    test('degrades a missing field to its documented default', () {
      final info = decodePageInfo('{"url":"https://a.test/"}');

      expect(info['url'], 'https://a.test/');
      expect(info['originalUrl'], 'https://a.test/');
      expect(info['title'], isNull);
      expect(info['isLoading'], isFalse);
      expect(info['hasOnlySecureContent'], isFalse);
      expect(info['progress'], 1);
    });

    test('a non-string answer is an empty snapshot', () {
      expect(decodePageInfo(null)['url'], isNull);
      expect(decodePageInfo(42)['isLoading'], isFalse);
      expect(decodePageInfo('not json')['title'], isNull);
    });

    test('progress is 1 when the page is loaded and 0 while loading', () {
      expect(decodePageInfo('{"loading":false}')['progress'], 1);
      expect(decodePageInfo('{"loading":true}')['progress'], 0);
    });
  });

  group('historyDelta (FR-001)', () {
    test('is the signed distance to the target entry', () {
      expect(historyDelta(currentIndex: 3, target: 1, length: 5), -2);
      expect(historyDelta(currentIndex: 1, target: 4, length: 5), 3);
      expect(historyDelta(currentIndex: 2, target: 2, length: 5), 0);
    });

    test('refuses an index outside the recorded history', () {
      expect(historyDelta(currentIndex: 2, target: -1, length: 5), isNull);
      expect(historyDelta(currentIndex: 2, target: 5, length: 5), isNull);
      expect(historyDelta(currentIndex: -1, target: 2, length: 0), isNull);
    });
  });

  group('pageInfoScript', () {
    test('reads one atomic snapshot from the page', () {
      expect(pageInfoScript, contains('location.href'));
      expect(pageInfoScript, contains('document.title'));
      expect(pageInfoScript, contains('isSecureContext'));
      expect(pageInfoScript, startsWith('JSON.stringify('));
    });
  });
}
