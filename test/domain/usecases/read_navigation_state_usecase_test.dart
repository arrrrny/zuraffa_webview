import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_navigation_state_intent.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';
import 'package:zuraffa_webview/src/domain/usecases/read_navigation_state.dart';

final class RecordingWebViewPort implements WebViewPlatformPort {
  RecordingWebViewPort(this.result);

  final Result<NavigationState, AppFailure> result;
  int calls = 0;
  ReadNavigationStateIntent? intent;
  String? requestId;
  ZfaContext? context;

  @override
  String get platform => 'fake';

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    calls++;
    this.intent = intent;
    this.requestId = requestId;
    this.context = context;
    return result;
  }

  @override
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async => Result.ok(state());
}

NavigationState state() => NavigationState.fromTrusted(
  url: Uri.parse('https://example.com/'),
  title: 'Example',
  isLoading: false,
  progress: 1,
  canGoBack: false,
  canGoForward: false,
);

ReadNavigationStateIntent intent() =>
    ReadNavigationStateIntent(webViewId: 'w1');

ZfaTaskRunner runner() =>
    ZfaTaskRunner(storage: InMemoryTaskStorage(), ownerId: 'test');

void main() {
  group('ReadNavigationStateUseCase (FR-005)', () {
    test('forwards the intent with a correlation id and returns the port state',
        () async {
      final port = RecordingWebViewPort(Result.ok(state()));
      final useCase = ReadNavigationStateUseCase(runner(), port);
      final context = ZfaContext.root(traceId: 't1');
      final input = intent();

      final result = await useCase.call(input, context);

      expect(result.isOk, isTrue);
      expect(result.valueOrNull, equals(state()));
      expect(port.calls, 1);
      expect(port.intent?.webViewId, input.webViewId);
      expect(port.requestId, isNotNull);
      expect(port.requestId, isNotEmpty);
      expect(port.context, same(context));
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.timeout(message: 'boom');
      final port = RecordingWebViewPort(Result.err(failure));
      final useCase = ReadNavigationStateUseCase(runner(), port);

      final result = await useCase.call(intent(), ZfaContext.root(traceId: 't2'));

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort(Result.ok(state()));
      final useCase = ReadNavigationStateUseCase(runner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 't3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.calls, 0);
    });
  });
}
