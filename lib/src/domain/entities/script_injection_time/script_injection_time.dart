import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'script_injection_time.zorphy.dart';

@ZorphyUnion()
abstract class $ScriptInjectionTime {}

@ZorphyUnion()
abstract class $DocumentStart implements $ScriptInjectionTime {}

@ZorphyUnion()
abstract class $DocumentEnd implements $ScriptInjectionTime {}
