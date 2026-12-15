import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'settings_report.zorphy.dart';

@ZorphyValue()
abstract class $SettingsReport {
  String get platform;
  List<String> get applied;
  List<String> get unsupported;
  List<String> get ignored;
  List<String> get conflicts;
  String get effectiveJson;
}
