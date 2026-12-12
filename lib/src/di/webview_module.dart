import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:meta/meta.dart';
import 'package:zuraffa/zuraffa.dart';

import '../domain/entities/web_view_handle/web_view_handle.dart';
import '../domain/entities/navigation_state/navigation_state.dart';
import '../domain/intents/create_webview_intent.dart';
import '../domain/intents/dispose_webview_intent.dart';
import '../domain/intents/load_request_intent.dart';
import '../domain/intents/reload_intent.dart';
import '../domain/intents/stop_loading_intent.dart';
import '../domain/intents/read_navigation_state_intent.dart';
import '../domain/intents/go_back_intent.dart';
import '../domain/intents/go_forward_intent.dart';
import '../domain/ports/webview_platform_port.dart';
import '../domain/usecases/create_web_view.dart';
import '../domain/usecases/dispose_web_view.dart';
import '../domain/usecases/load_request.dart';
import '../domain/usecases/reload.dart';
import '../domain/usecases/stop_loading.dart';
import '../domain/usecases/read_navigation_state.dart';
import '../domain/usecases/go_back.dart';
import '../domain/usecases/go_forward.dart';

/// Registers the WebView use cases on a bootstrapped Zuraffa application.
final class WebViewModule {
  WebViewModule({required this.port, required this.runner});

  /// The platform adapter every use case shares.
  final WebViewPlatformPort port;

  /// The durable runner the use cases execute on.
  final ZfaTaskRunner runner;

  /// Wraps a Zorphy boundary decoder as a strict intent decoder.
  @visibleForTesting
  static I Function(Map<String, Object?>) codec<I>(
    ZorphyBoundaryResult<I> Function(Map<String, Object?> raw) fromWire,
  ) => (wire) => fromWire(wire).getOrThrow();

  /// Registers every WebView use case on [bootstrap].
  void register(ZuraffaBootstrap bootstrap) {
    bootstrap.registerUseCase<CreateWebViewIntent, WebViewHandle>(
      intentName: 'CreateWebViewIntent',
      decodeIntent: WebViewModule.codec(CreateWebViewIntent.fromWire),
      useCase: CreateWebViewUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<DisposeWebViewIntent, WebViewHandle>(
      intentName: 'DisposeWebViewIntent',
      decodeIntent: WebViewModule.codec(DisposeWebViewIntent.fromWire),
      useCase: DisposeWebViewUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<LoadRequestIntent, NavigationState>(
      intentName: 'LoadRequestIntent',
      decodeIntent: WebViewModule.codec(LoadRequestIntent.fromWire),
      useCase: LoadRequestUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<ReloadIntent, NavigationState>(
      intentName: 'ReloadIntent',
      decodeIntent: WebViewModule.codec(ReloadIntent.fromWire),
      useCase: ReloadUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<StopLoadingIntent, NavigationState>(
      intentName: 'StopLoadingIntent',
      decodeIntent: WebViewModule.codec(StopLoadingIntent.fromWire),
      useCase: StopLoadingUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<ReadNavigationStateIntent, NavigationState>(
      intentName: 'ReadNavigationStateIntent',
      decodeIntent: WebViewModule.codec(ReadNavigationStateIntent.fromWire),
      useCase: ReadNavigationStateUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<GoBackIntent, NavigationState>(
      intentName: 'GoBackIntent',
      decodeIntent: WebViewModule.codec(GoBackIntent.fromWire),
      useCase: GoBackUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<GoForwardIntent, NavigationState>(
      intentName: 'GoForwardIntent',
      decodeIntent: WebViewModule.codec(GoForwardIntent.fromWire),
      useCase: GoForwardUseCase(runner, port).toUseCase(),
    );
  }
}
