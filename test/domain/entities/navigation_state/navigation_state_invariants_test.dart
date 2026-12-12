import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';

NavigationState state({double progress = 0.5}) => NavigationState.fromTrusted(
  url: Uri.parse('https://example.com/'),
  title: 'Example',
  isLoading: false,
  progress: progress,
  canGoBack: false,
  canGoForward: true,
);

void main() {
  group('NavigationState (FR-005)', () {
    test('copyWith changes only the named field', () {
      final base = state();

      final updated = base.copyWith(progress: 0.75);

      expect(updated.progress, 0.75);
      expect(updated.url, base.url);
      expect(updated.title, base.title);
      expect(updated.isLoading, base.isLoading);
      expect(updated.canGoBack, base.canGoBack);
      expect(updated.canGoForward, base.canGoForward);
    });

    test('equality is structural', () {
      expect(state(), equals(state()));
      expect(state(), isNot(equals(state(progress: 0.6))));
      expect(state().hashCode, equals(state().hashCode));
    });
  });
}
