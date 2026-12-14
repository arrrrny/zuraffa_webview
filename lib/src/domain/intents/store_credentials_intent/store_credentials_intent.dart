import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'store_credentials_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StoreCredentialsIntent {
  String get host;
  String get realm;
  String get username;
  String get password;
  String? get requestNonce;
}
