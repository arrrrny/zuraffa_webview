import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/page_info/page_info.dart';

PageInfo info({
  Uri? url,
  Uri? originalUrl,
  String? title,
  double progress = 0.5,
  bool isLoading = false,
  bool secure = false,
}) => PageInfo.fromTrusted(
  url: url,
  originalUrl: originalUrl,
  title: title,
  progress: progress,
  isLoading: isLoading,
  hasOnlySecureContent: secure,
);

void main() {
  group('PageInfo (FR-006)', () {
    test('defaults are empty values for a page that never loaded', () {
      final page = info(progress: 0);

      expect(page.url, isNull);
      expect(page.originalUrl, isNull);
      expect(page.title, isNull);
      expect(page.progress, 0);
      expect(page.isLoading, isFalse);
      expect(page.hasOnlySecureContent, isFalse);
    });

    test('copyWith changes exactly one field', () {
      final base = info(url: Uri.parse('https://example.com/after'));

      final updated = base.copyWith(hasOnlySecureContent: true);

      expect(updated.hasOnlySecureContent, isTrue);
      expect(updated.url, base.url);
      expect(updated.originalUrl, base.originalUrl);
      expect(updated.title, base.title);
      expect(updated.progress, base.progress);
      expect(updated.isLoading, base.isLoading);
    });

    test('progress boundaries are preserved and distinct', () {
      expect(info(progress: 0).progress, 0);
      expect(info(progress: 1).progress, 1);
      expect(info(progress: 0), isNot(equals(info(progress: 1))));
    });

    test('equality is structural', () {
      expect(info(), equals(info()));
      expect(info().hashCode, equals(info().hashCode));
      expect(
        info(url: Uri.parse('https://a.example/')),
        isNot(equals(info(url: Uri.parse('https://b.example/')))),
      );
    });
  });
}
