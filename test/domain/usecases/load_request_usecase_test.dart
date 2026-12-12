import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_navigation_state_intent.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';
import 'package:zuraffa_webview/src/domain/usecases/load_request.dart';

final class RecordingLoadPort implements WebViewPlatformPort {
  RecordingLoadPort(this.result);

  final Result<NavigationState, AppFailure> result;
  int calls = 0;
  LoadRequestIntent? intent;
  String? requestId;
  ZfaContext? context;

  @override
  String get platform => 'fake';

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async => Result.ok(dispatchedState());

  @override
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    calls++;
    this.intent = intent;
    this.requestId = requestId;
    this.context = context;
    return result;
  }
}

NavigationState dispatchedState() => NavigationState.fromTrusted(
  url: Uri.parse('https://example.com/'),
  title: null,
  isLoading: true,
  progress: 0,
  canGoBack: false,
  canGoForward: false,
);

LoadRequestIntent intent() => LoadRequestIntent(
  webViewId: 'w1',
  loadType: 'remote',
  uri: 'https://example.com/',
  method: 'get',
  headersJson: '{}',
  body: null,
  html: null,
  baseUri: null,
);

ZfaTaskRunner runner() =>
    ZfaTaskRunner(storage: InMemoryTaskStorage(), ownerId: 'test');

void main() {
  group('LoadRequestUseCase (FR-002)', () {
    test('forwards the command payload and returns the dispatch state',
        () async {
      final port = RecordingLoadPort(Result.ok(dispatchedState()));
      final useCase = LoadRequestUseCase(runner(), port);
      final context = ZfaContext.root(traceId: 'l1');

      final result = await useCase.call(intent(), context);

      expect(result.isOk, isTrue);
      expect(result.valueOrNull, equals(dispatchedState()));
      expect(port.calls, 1);
      expect(port.intent?.webViewId, 'w1');
      expect(port.intent?.uri, 'https://example.com/');
      expect(port.requestId, isNotEmpty);
      expect(port.context?.traceId, context.traceId);
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.network(message: 'offline');
      final port = RecordingLoadPort(Result.err(failure));
      final useCase = LoadRequestUseCase(runner(), port);

      final result = await useCase.call(intent(), ZfaContext.root(traceId: 'l2'));

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingLoadPort(Result.ok(dispatchedState()));
      final useCase = LoadRequestUseCase(runner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'l3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.calls, 0);
    });
  });
}
