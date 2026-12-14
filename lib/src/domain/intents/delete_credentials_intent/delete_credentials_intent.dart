import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'delete_credentials_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $DeleteCredentialsIntent {
  String get host;
  String get realm;
  String? get requestNonce;
}
