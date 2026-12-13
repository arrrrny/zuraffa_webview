import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'storage_snapshot.zorphy.dart';

@ZorphyValue()
abstract class $StorageSnapshot {
  String get area;
  Map<String, String> get entries;
}
