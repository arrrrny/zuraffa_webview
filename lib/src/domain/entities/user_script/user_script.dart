import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';

part 'user_script.zorphy.dart';

@ZorphyValue()
abstract class $UserScript {
  String get id;
  String get source;
  ScriptInjectionTime get injectionTime;
  List<String> get allowList;
  List<String> get blockList;

  /// Whether only the main frame receives the script. Null means the
  /// platform default (main frame only).
  bool? get forMainFrameOnly;
}
