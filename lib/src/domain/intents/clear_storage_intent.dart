import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'clear_storage_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ClearStorageIntent {
  String get webViewId;
  String get area;
  String? get requestNonce;
  String? get origin;
}
