import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'auth_credentials.zorphy.dart';

@ZorphyValue()
abstract class $AuthCredentials {
  String get host;
  String get realm;
  String get username;
  String get password;
}
