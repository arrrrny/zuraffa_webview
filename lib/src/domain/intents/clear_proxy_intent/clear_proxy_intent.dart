import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'clear_proxy_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ClearProxyIntent {
  String? get requestNonce;
}
