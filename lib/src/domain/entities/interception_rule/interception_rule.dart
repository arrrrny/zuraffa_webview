import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_action/interception_action.dart';

part 'interception_rule.zorphy.dart';

@ZorphyValue()
abstract class $InterceptionRule {
  @ZorphyMock(preset: ZorphyMockPresets.uuid)
  String get id;
  int get position;
  String get urlPattern;
  InterceptionAction get action;
}
