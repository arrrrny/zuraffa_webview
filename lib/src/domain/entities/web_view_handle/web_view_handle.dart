import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/settings_report/settings_report.dart';

part 'web_view_handle.zorphy.dart';

@ZorphyEntity(principalKey: #id)
abstract class $WebViewHandle {
  @ZorphyMock(preset: ZorphyMockPresets.uuid)
  String get id;

  /// The typed settings report of this view, when the platform returned one.
  SettingsReport? get settingsReport;
}
