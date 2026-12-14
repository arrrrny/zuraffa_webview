import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

void main() {
  test('the controller result types are nameable from the barrel', () {
    final PageInfo page = PageInfo.fromTrusted(
      progress: 0,
      isLoading: false,
      hasOnlySecureContent: false,
    );
    final WebHistoryEntry entry = WebHistoryEntry.fromTrusted(
      index: 0,
      isCurrent: true,
    );
    final WebHistory history = WebHistory.fromTrusted(
      currentIndex: 0,
      entries: [entry],
    );

    expect(page.progress, 0);
    expect(history.currentIndex, 0);
    expect(history.entries.single.index, 0);
  });
}
