import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'find_session.zorphy.dart';

@ZorphyValue()
abstract class $FindSession {
  String get query;
  int get matchCount;
  int get activeIndex;
}
