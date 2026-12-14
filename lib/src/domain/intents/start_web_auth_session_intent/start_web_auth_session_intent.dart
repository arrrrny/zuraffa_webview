import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'start_web_auth_session_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StartWebAuthSessionIntent {
  String get url;
  String get callbackScheme;
  String? get requestNonce;
}
