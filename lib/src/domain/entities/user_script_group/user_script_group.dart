import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/injection_content/injection_content.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';

part 'user_script_group.zorphy.dart';

/// A named set of scripts and styles injected and removed as one unit
/// (FR-007, FR-011).
///
/// The group decides when its members run and whether every frame receives
/// them; each member is content that the data layer resolves to text.
@ZorphyValue()
abstract class $UserScriptGroup {
  String get id;
  ScriptInjectionTime get injectionTime;
  bool get forMainFrameOnly;
  List<InjectionContent> get scripts;
  List<InjectionContent> get styles;
}
