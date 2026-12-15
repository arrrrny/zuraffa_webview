import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'read_storage_intent.zorphy.dart';

@ZorphyIntent(replaySafe: true)
abstract class $ReadStorageIntent {
  String get webViewId;
  String get area;
  String? get requestNonce;
  String? get origin;
}
