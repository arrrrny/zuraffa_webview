import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'sweep_orphaned_stores_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $SweepOrphanedStoresIntent {
  List<String> get activeProfileIds;
}
