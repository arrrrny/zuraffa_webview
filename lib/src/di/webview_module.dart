import 'package:zuraffa/zuraffa.dart';

import '../domain/entities/web_view_handle/web_view_handle.dart';
import '../domain/intents/create_webview_intent.dart';
import '../domain/intents/dispose_webview_intent.dart';
import '../domain/ports/webview_platform_port.dart';
import '../domain/usecases/create_web_view.dart';
import '../domain/usecases/dispose_web_view.dart';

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
  }
}
