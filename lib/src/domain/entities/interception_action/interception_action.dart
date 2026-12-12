import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'interception_action.zorphy.dart';

@ZorphyUnion()
abstract class $InterceptionAction {}

@ZorphyUnion()
abstract class $Allow implements $InterceptionAction {}

@ZorphyUnion()
abstract class $Block implements $InterceptionAction {}

@ZorphyUnion()
abstract class $Redirect implements $InterceptionAction {
  String get uri;
}
