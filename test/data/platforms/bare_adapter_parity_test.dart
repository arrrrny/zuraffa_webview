import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';

import '../../helpers/platform_parity_matrix.dart';
import '../../helpers/web_adapter_harness.dart';

/// A descriptor that declares nothing: every operation must refuse typed.
PlatformCapabilities _bareCapabilities() => PlatformCapabilities.fromTrusted(
  platform: 'bare',
  supportedOperations: const [],
  supportsEmbedded: false,
  supportsHeadless: false,
  supportsBrowser: false,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: false,
  notes: 'A host with no WebView engine.',
);

void main() {
  runPlatformParityMatrix(
    'bare adapter',
    () => WebAdapterHarness(capabilities: _bareCapabilities()),
  );
}
