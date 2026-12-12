import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'read_captured_exchanges_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ReadCapturedExchangesIntent {
  String get webViewId;
  int? get limit;
  String? get requestNonce;
}
