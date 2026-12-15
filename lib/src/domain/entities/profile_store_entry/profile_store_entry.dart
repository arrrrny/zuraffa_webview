import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'profile_store_entry.zorphy.dart';

@ZorphyEntity(principalKey: #profileId)
abstract class $ProfileStoreEntry {
  String get profileId;
  String get storeKey;
}
