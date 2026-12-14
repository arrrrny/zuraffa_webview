import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/settings_report/settings_report.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings/web_view_settings.dart';

part 'effective_settings.zorphy.dart';

@ZorphyValue()
abstract class $EffectiveSettings {
  WebViewSettings get settings;
  SettingsReport get report;
}
