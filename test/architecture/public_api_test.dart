import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa/zuraffa.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

import '../helpers/recording_webview_port.dart';

void main() {
  test('the DI module is nameable from the barrel', () {
    final ZfaModule module = WebViewModule(port: RecordingWebViewPort());

    expect(module.id, 'zuraffa_webview');
  });

  test('a module depending on zuraffa_webview sorts after it in ZuraffaBootstrap', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final webview = WebViewModule(port: RecordingWebViewPort());
    final startLog = <String>[];
    final consumer = _DependsOnWebView(webview: webview, startLog: startLog);

    final result = await ZuraffaBootstrap.run(
      descriptors: const [],
      // Listed first on purpose: the topological sort must reorder it after the
      // dependency, proving the public barrel's module composes in a bootstrap.
      modules: <ZfaModule>[consumer, webview],
      persistence: InMemoryPersistenceDescriptor(),
    );

    expect(
      result.isOk,
      isTrue,
      reason: 'bootstrap should succeed with the dependency resolved',
    );
    expect(webview.isStarted, isTrue);
    // The dependency starts before the dependent, so the consumer observes the
    // webview module already started when its own start runs.
    expect(startLog, <String>['consumer_started_webview=true']);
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

  test('the signature types and port facets are nameable from the barrel', () {
    final types = <Type>[
      ApplySettingsIntent,
      CredentialChallengeRegistry,
      PendingCredential,
      HeadlessViewPoolPort,
      PrintJobRegistry,
      ProfileStoreKeyResolver,
      SweepOrphanedStoresIntent,
      SweptStoresResult,
      WebViewContentHost,
      WebviewWindowsContentHost,
      ContentPort,
      InteractionPort,
      ServicesPort,
    ];

    expect(types.map((type) => type.toString()), <String>[
      'ApplySettingsIntent',
      'CredentialChallengeRegistry',
      'PendingCredential',
      'HeadlessViewPoolPort',
      'PrintJobRegistry',
      'ProfileStoreKeyResolver',
      'SweepOrphanedStoresIntent',
      'SweptStoresResult',
      'WebViewContentHost',
      'WebviewWindowsContentHost',
      'ContentPort',
      'InteractionPort',
      'ServicesPort',
    ]);
  });
}

/// A minimal module that depends on `zuraffa_webview`, used to prove the
/// bootstrap topologically orders the dependency before the dependent.
class _DependsOnWebView extends ZfaModule {
  _DependsOnWebView({required this.webview, required this.startLog});

  final WebViewModule webview;
  final List<String> startLog;

  @override
  String get id => 'consumer_of_webview';

  @override
  Set<String> get dependsOn => const {'zuraffa_webview'};

  @override
  Future<Result<void, AppFailure>> start(ZfaContext context) async {
    // The bootstrap must have started the dependency before this module.
    startLog.add('consumer_started_webview=${webview.isStarted}');
    return const Ok<void, AppFailure>(null);
  }
}
