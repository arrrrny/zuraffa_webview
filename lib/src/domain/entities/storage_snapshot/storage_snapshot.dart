import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'storage_snapshot.zorphy.dart';

@ZorphyValue()
abstract class $StorageSnapshot {
  String get area;
  @ZorphyRedacted()
  Map<String, String> get entries;
}
