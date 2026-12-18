import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/testing.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/platform_adapter_selector.dart';
import 'package:zuraffa_webview/src/di/webview_module.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';
import 'package:zuraffa_webview/src/domain/usecases/create_web_view.dart';

/// The package's platform binding exposed through the kernel's
/// [ZfaPlatformPort] lifecycle.
///
/// [WebViewPlatformPort] has no global `dispose()`: a view is released through
/// its own typed `disposeView` call. The binding's release is therefore the
/// module's lifecycle - [dispose] stops it, idempotently.
final class _WebViewPlatformBinding implements ZfaPlatformPort {
  _WebViewPlatformBinding(this.port) : module = WebViewModule(port: port);

  final WebViewPlatformPort port;
  final WebViewModule module;
  bool _disposed = false;

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await module.stop();
  }
}

/// Drives the real WebView platform implementation for
/// [ZfaPlatformConformanceSuite].
final class _WebViewPlatformSubject implements ZfaPlatformConformanceSubject {
  _WebViewPlatformSubject(this.binding);

  final _WebViewPlatformBinding binding;

  @override
  String get name => 'zuraffa_webview (${binding.port.platform})';

  @override
  ZfaModule get module => binding.module;

  @override
  ZfaContext liveContext() => ZfaContext.root();

  @override
  ZfaContext cancelledContext() {
    final context = ZfaContext.root();
    context.cancellation.cancel();
    return context;
  }

  @override
  Future<Result<Object?, AppFailure>> invoke(ZfaContext context) {
    return CreateWebViewUseCase(binding.port)(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: null,
        settingsJson: '{}',
      ),
      context,
    );
  }

  @override
  Map<Object, String> get platformErrors => <Object, String>{
    PlatformException(code: 'native', message: 'the host refused the call'):
        zfaPlatformChannelErrorCode,
    MissingPluginException('no WebView host is registered'):
        zfaPlatformMissingPluginCode,
    StateError('a native handle is invalid'): zfaPlatformNativeErrorCode,
  };

  /// Registration and leak probes are only structurally satisfied: the
  /// package has no registration seam (`registerWith` appears nowhere in
  /// `lib/`), and [liveResourceCount] reads the module's own started flag.
  /// The green run covers nothing beyond what the suite itself drives.
  @override
  ZfaPlatformPort? registerWith() => binding;

  /// The module's started binding is the only resource this subject holds: no
  /// view is created on the conformance path (its one invoke is cancelled
  /// before the port), so a started module is the state `stop()` must release.
  @override
  int get liveResourceCount => binding.module.isStarted ? 1 : 0;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final adapter = createWebViewAdapterForPlatform();
  if (adapter == null) {
    test('has a WebView platform adapter', () {
      expect(
        adapter,
        isNotNull,
        reason: 'No WebView adapter is installed for this platform',
      );
    });
    return;
  }

  ZfaPlatformConformanceSuite(
    harness: ZfaConformanceHarness(
      group: group,
      test: test,
      expectEqual: expect,
      fail: fail,
      addTearDown: addTearDown,
    ),
    subject: _WebViewPlatformSubject(_WebViewPlatformBinding(adapter)),
  ).run();
}
