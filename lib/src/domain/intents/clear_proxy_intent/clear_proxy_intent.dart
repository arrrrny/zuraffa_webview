import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'clear_proxy_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ClearProxyIntent {
  /// The profile whose route is cleared; null is the process default profile.
  String? get profileId;
}
