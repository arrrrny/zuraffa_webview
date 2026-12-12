import 'package:zuraffa_core/zuraffa_core.dart';

import '../entities/navigation_state/navigation_state.dart';
import '../intents/read_navigation_state_intent.dart';

/// The single seam between the Dart core and every platform engine.
///
/// This interface is an inward-facing abstraction owned by the domain: the
/// generated use cases depend on it, and the data-layer adapters implement it
/// over an injected transport. Adapters never add policy
/// (contracts/platform-port.md).
abstract interface class WebViewPlatformPort {
  /// The platform this adapter serves (`android`, `ios`, `macos`, `web`,
  /// `windows`, `linux`).
  String get platform;

  /// Reads the current navigation state of [ReadNavigationStateIntent.webViewId].
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  });
}
