import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'swept_stores_result.zorphy.dart';

@ZorphyValue()
abstract class $SweptStoresResult {
  int get sweptCount;
  List<String> get removedIdentifiers;
}
