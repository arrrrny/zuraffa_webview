import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/testing.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/platform_adapter_selector.dart';
import 'package:zuraffa_webview/src/di/webview_module.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';
import 'package:zuraffa_webview/src/domain/usecases/dispose_web_view.dart';

/// Adapts the package's [WebViewPlatformPort] to the kernel's
/// [ZfaPlatformPort] lifecycle so the conformance suite can hold what
/// `registerWith()` bound.
///
/// The port owns no engine resources until a view is created, and this
/// subject never creates one, so [dispose] releases nothing; it stays
/// idempotent and non-throwing as the contract requires.
final class _WebViewPlatformBinding implements ZfaPlatformPort {
  _WebViewPlatformBinding(this.port);

  final WebViewPlatformPort port;

  @override
  Future<void> dispose() async {}
}

/// Drives the canonical [ZfaPlatformConformanceSuite] over this package's
/// real wiring: the platform adapter the selector installs, the [WebViewModule]
/// that hosts it, and a generated use case as the guarded entry point.
final class _WebViewPlatformConformanceSubject
    implements ZfaPlatformConformanceSubject {
  final WebViewPlatformPort port = createWebViewAdapterForPlatform()!;

  @override
  late final WebViewModule module = WebViewModule(port: port);

  @override
  String get name => 'zuraffa_webview';

  @override
  ZfaContext liveContext() => ZfaContext.root();

  @override
  ZfaContext cancelledContext() {
    final context = ZfaContext.root();
    context.cancellation.cancel();
    return context;
  }

  @override
  Future<Result<Object?, AppFailure>> invoke(ZfaContext context) async {
    final result = await DisposeWebViewUseCase(port)
        .call(DisposeWebViewIntent(webViewId: 'conformance'), context);
    return result.fold(
      (handle) => Result<Object?, AppFailure>.ok(handle),
      (failure) => Result<Object?, AppFailure>.err(failure),
    );
  }

  @override
  Map<Object, String> get platformErrors => <Object, String>{
    PlatformException(code: 'disposed', message: 'The view is disposed'):
        zfaPlatformChannelErrorCode,
    MissingPluginException('No implementation for the WebView channel'):
        zfaPlatformMissingPluginCode,
    StateError('The native handle is closed'): zfaPlatformNativeErrorCode,
  };

  @override
  ZfaPlatformPort? registerWith() => _WebViewPlatformBinding(port);

  /// The module owns no timers, subscriptions or native handles: [start]
  /// only flips its started flag and [stop] clears it, so the honest probe
  /// answers zero.
  @override
  int get liveResourceCount => 0;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  ZfaPlatformConformanceSuite(
    harness: ZfaConformanceHarness(
      group: group,
      test: test,
      expectEqual: expect,
      fail: fail,
      addTearDown: addTearDown,
    ),
    subject: _WebViewPlatformConformanceSubject(),
  ).run();
}
