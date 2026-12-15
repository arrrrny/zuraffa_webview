import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'passkey_request.zorphy.dart';

@ZorphyValue()
abstract class $PasskeyRequest {
  String get requestId;
  String get kind;
  String get relyingParty;
  String get challenge;
  String? get userJson;
  String get optionsJson;
}
