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

  /// Registers every WebView use case on [bootstrap].
  void register(ZuraffaBootstrap bootstrap) {
    bootstrap.registerUseCase<CreateWebViewIntent, WebViewHandle>(
      intentName: 'CreateWebViewIntent',
      decodeIntent: (wire) => CreateWebViewIntent.fromWire(wire).getOrThrow(),
      useCase: CreateWebViewUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<DisposeWebViewIntent, WebViewHandle>(
      intentName: 'DisposeWebViewIntent',
      decodeIntent: (wire) => DisposeWebViewIntent.fromWire(wire).getOrThrow(),
      useCase: DisposeWebViewUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<LoadRequestIntent, NavigationState>(
      intentName: 'LoadRequestIntent',
      decodeIntent: (wire) => LoadRequestIntent.fromWire(wire).getOrThrow(),
      useCase: LoadRequestUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<ReloadIntent, NavigationState>(
      intentName: 'ReloadIntent',
      decodeIntent: (wire) => ReloadIntent.fromWire(wire).getOrThrow(),
      useCase: ReloadUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<StopLoadingIntent, NavigationState>(
      intentName: 'StopLoadingIntent',
      decodeIntent: (wire) => StopLoadingIntent.fromWire(wire).getOrThrow(),
      useCase: StopLoadingUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<ReadNavigationStateIntent, NavigationState>(
      intentName: 'ReadNavigationStateIntent',
      decodeIntent: (wire) =>
          ReadNavigationStateIntent.fromWire(wire).getOrThrow(),
      useCase: ReadNavigationStateUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<GoBackIntent, NavigationState>(
      intentName: 'GoBackIntent',
      decodeIntent: (wire) => GoBackIntent.fromWire(wire).getOrThrow(),
      useCase: GoBackUseCase(runner, port).toUseCase(),
    );
    bootstrap.registerUseCase<GoForwardIntent, NavigationState>(
      intentName: 'GoForwardIntent',
      decodeIntent: (wire) => GoForwardIntent.fromWire(wire).getOrThrow(),
      useCase: GoForwardUseCase(runner, port).toUseCase(),
    );
  }
}
