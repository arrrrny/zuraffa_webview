import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'content_blocker_rule.zorphy.dart';

@ZorphyValue()
abstract class $ContentBlockerRule {
  String get identifier;
  String get triggerJson;
  String get actionJson;
}
