import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa/zuraffa.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

import '../helpers/recording_webview_port.dart';

void main() {
  test('the DI module is nameable from the barrel', () {
    final ZfaModule module = WebViewModule(port: RecordingWebViewPort());

    expect(module.id, 'zuraffa_webview');
  });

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

  test('the readCookies result type is nameable from the barrel', () {
    final CookieCollection collection = CookieCollection.fromTrusted(
      cookies: [
        Cookie.fromTrusted(
          name: 'session',
          value: 'v1',
          domain: 'example.com',
          path: '/',
          expiresAt: null,
          secure: false,
          httpOnly: false,
          sameSite: const LaxPolicy(),
        ),
      ],
    );

    expect(collection.cookies.single.name, 'session');
  });
}
