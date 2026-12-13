import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'write_storage_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $WriteStorageIntent {
  String get webViewId;
  String get area;
  String get entriesJson;
  String? get requestNonce;
  String? get origin;
}
