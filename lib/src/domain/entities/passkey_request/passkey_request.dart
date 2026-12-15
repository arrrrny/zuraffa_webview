import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'passkey_request.zorphy.dart';

@ZorphyValue()
abstract class $PasskeyRequest {
  String get requestId;
  String get kind;
  @ZorphyMock(preset: ZorphyMockPresets.url)
  String get relyingParty;
  @ZorphyRedacted()
  String get challenge;
  @ZorphyRedacted()
  String? get userJson;
  @ZorphyRedacted()
  String get optionsJson;
}
