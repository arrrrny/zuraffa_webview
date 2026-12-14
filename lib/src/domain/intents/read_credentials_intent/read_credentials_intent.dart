import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'read_credentials_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ReadCredentialsIntent {
  String get host;
  String get realm;
  String? get requestNonce;
}
