import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/web/web_content_host.dart';
import 'package:zuraffa_webview/src/data/platforms/web/web_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_back_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_forward_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_loading_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_navigation_state_intent.dart';

final class FakeWebContentHost implements WebContentHost {
  Result<String, AppFailure> createResult = Result.ok('w1');
  Result<void, AppFailure> voidResult = Result.ok(null);
  Result<NavigationState, AppFailure> stateResult = Result.ok(
    NavigationState.fromTrusted(
      url: Uri.parse('https://a.test/'),
      title: 'A',
      isLoading: false,
      progress: 1,
      canGoBack: false,
      canGoForward: false,
    ),
  );

  final List<String> calls = <String>[];
  final StreamController<WebViewEvent> _events =
      StreamController<WebViewEvent>.broadcast();

  @override
  Future<Result<String, AppFailure>> createView({
    required String initialUrl,
    required String settingsJson,
  }) async {
    calls.add('create($initialUrl,$settingsJson)');
    return createResult;
  }

  @override
  Future<Result<void, AppFailure>> disposeView(String webViewId) async {
    calls.add('dispose($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> navigate(String webViewId, Uri uri) async {
    calls.add('navigate($webViewId,$uri)');
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> reload(String webViewId) async {
    calls.add('reload($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> stop(String webViewId) async {
    calls.add('stop($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> goBack(String webViewId) async {
    calls.add('back($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> goForward(String webViewId) async {
    calls.add('forward($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    String webViewId,
  ) async {
    calls.add('read($webViewId)');
    return stateResult;
  }

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) => _events.stream;

  void emit(WebViewEvent event) => _events.add(event);

  Future<void> close() => _events.close();
}

void main() {
  late FakeWebContentHost host;
  late WebWebViewAdapter adapter;
  late ZfaContext context;

  setUp(() {
    host = FakeWebContentHost();
    adapter = WebWebViewAdapter(host);
    context = ZfaContext.root(traceId: 'web-test');
  });

  tearDown(() => host.close());

  CreateWebViewIntent create({String settingsJson = '{"javaScriptEnabled":true}'}) =>
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'https://a.test/',
        settingsJson: settingsJson,
      );

  test('createView returns a live handle and delegates the initial request',
      () async {
    final created = await adapter.createView(create(), requestId: 'r1', context: context);

    expect(created.valueOrNull?.id, 'w1');
    expect(host.calls.single, startsWith('create(https://a.test/'));

    final read = await adapter.readNavigationState(
      ReadNavigationStateIntent(webViewId: 'w1'),
      requestId: 'r2',
      context: context,
    );
    expect(read.valueOrNull?.title, 'A');
    expect(host.calls.last, 'read(w1)');
  });

  test('createView refuses a settings payload that is not a JSON object', () async {
    final created = await adapter.createView(
      create(settingsJson: 'not json'),
      requestId: 'r1',
      context: context,
    );

    expect(created.isErr, isTrue);
    expect(created.errorOrNull?.code, 'webview.invalidRequest');
    expect(host.calls, isEmpty);
  });

  test('an operation on an unknown view is refused without touching the host',
      () async {
    final read = await adapter.readNavigationState(
      ReadNavigationStateIntent(webViewId: 'ghost'),
      requestId: 'r1',
      context: context,
    );

    expect(read.isErr, isTrue);
    expect(read.errorOrNull?.code, 'webview.disposed');
    expect(host.calls, isEmpty);
  });

  test('a host failure propagates unchanged', () async {
    final failure = AppFailure.network(message: 'offline');
    host.createResult = Result.err(failure);

    final created = await adapter.createView(create(), requestId: 'r1', context: context);

    expect(created.errorOrNull, same(failure));
  });

  test('dispose releases the host, is idempotent and closes events', () async {
    var done = false;
    final received = <WebViewEvent>[];
    await adapter.createView(create(), requestId: 'r1', context: context);
    adapter.eventsOf('w1').listen(received.add, onDone: () => done = true);

    host.emit(Created.fromTrusted(webViewId: 'w1'));
    await Future<void>.delayed(Duration.zero);

    final first = await adapter.disposeView(
      DisposeWebViewIntent(webViewId: 'w1'),
      requestId: 'r2',
      context: context,
    );
    final second = await adapter.disposeView(
      DisposeWebViewIntent(webViewId: 'w1'),
      requestId: 'r3',
      context: context,
    );
    host.emit(Disposed.fromTrusted(webViewId: 'w1'));
    await Future<void>.delayed(Duration.zero);

    expect(first.isOk, isTrue);
    expect(second.isOk, isTrue);
    expect(host.calls.where((c) => c.startsWith('dispose')), hasLength(1));
    expect(received, hasLength(1));
    expect(done, isTrue);
  });

  test('every navigation command delegates exactly once, in order', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    await adapter.loadRequest(
      LoadRequestIntent(
        webViewId: 'w1',
        loadType: 'remote',
        uri: 'https://b.test/',
        method: 'get',
        headersJson: '{}',
        body: null,
        html: null,
        baseUri: null,
      ),
      requestId: 'r1',
      context: context,
    );
    await adapter.reload(ReloadIntent(webViewId: 'w1'), requestId: 'r2', context: context);
    await adapter.stopLoading(StopLoadingIntent(webViewId: 'w1'), requestId: 'r3', context: context);
    await adapter.goBack(GoBackIntent(webViewId: 'w1'), requestId: 'r4', context: context);
    await adapter.goForward(GoForwardIntent(webViewId: 'w1'), requestId: 'r5', context: context);

    expect(
      host.calls.where((c) => !c.startsWith('create')),
      containsAllInOrder([
        'navigate(w1,https://b.test/)',
        'reload(w1)',
        'stop(w1)',
        'back(w1)',
        'forward(w1)',
      ]),
    );
  });
}
