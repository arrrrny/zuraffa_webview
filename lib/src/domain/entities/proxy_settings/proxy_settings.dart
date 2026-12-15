import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'proxy_settings.zorphy.dart';

@ZorphyValue()
abstract class $ProxySettings {
  String? get host;
  int? get port;
  String? get username;
  String? get password;
  List<String> get bypassList;
}
