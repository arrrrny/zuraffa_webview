import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'set_proxy_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $SetProxyIntent {
  String get host;
  int get port;
  String? get username;
  String? get password;
  List<String> get bypassList;
  String? get requestNonce;
}
