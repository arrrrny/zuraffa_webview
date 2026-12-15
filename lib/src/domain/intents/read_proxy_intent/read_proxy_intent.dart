import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'read_proxy_intent.zorphy.dart';

@ZorphyIntent(replaySafe: true)
abstract class $ReadProxyIntent {
  String? get requestNonce;
}
