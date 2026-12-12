import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'java_script_result.zorphy.dart';

@ZorphyUnion()
abstract class $JavaScriptResult {}

@ZorphyUnion()
abstract class $JavaScriptString implements $JavaScriptResult {
  String get value;
}

@ZorphyUnion()
abstract class $JavaScriptNumber implements $JavaScriptResult {
  double get value;
}

@ZorphyUnion()
abstract class $JavaScriptBoolean implements $JavaScriptResult {
  bool get value;
}

@ZorphyUnion()
abstract class $JavaScriptList implements $JavaScriptResult {
  String get valuesJson;
}

@ZorphyUnion()
abstract class $JavaScriptMap implements $JavaScriptResult {
  String get valueJson;
}

@ZorphyUnion()
abstract class $JavaScriptNull implements $JavaScriptResult {}

@ZorphyUnion()
abstract class $JavaScriptException implements $JavaScriptResult {
  String get message;
  String? get stack;
}

@ZorphyUnion()
abstract class $JavaScriptResultTooLarge implements $JavaScriptResult {
  int get limitBytes;
}

@ZorphyUnion()
abstract class $JavaScriptDisposed implements $JavaScriptResult {}
