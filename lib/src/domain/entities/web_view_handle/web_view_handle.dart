import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_view_handle.zorphy.dart';

@ZorphyEntity(principalKey: #id)
abstract class $WebViewHandle {
  String get id;
  String? get settingsReportJson;
}
