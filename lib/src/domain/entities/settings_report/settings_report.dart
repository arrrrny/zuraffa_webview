import 'package:zorphy_annotation/zorphy_annotation.dart';
// Sibling generated type: zuraffa_codegen does not emit the import
// (zuraffa_codegen#498 lineage). Added as the documented workaround.
import 'package:zuraffa_webview/src/domain/entities/unsupported_setting/unsupported_setting.dart';

part 'settings_report.zorphy.dart';

@ZorphyValue()
abstract class $SettingsReport {
  List<String> get applied;
  List<String> get immutable;
  List<UnsupportedSetting> get unsupported;
  List<String> get unchanged;
}
