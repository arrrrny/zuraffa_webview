import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'passkey_result.zorphy.dart';

@ZorphyUnion()
abstract class $PasskeyResult {}

@ZorphyUnion()
abstract class $PasskeyCredential implements $PasskeyResult {
  @ZorphyRedacted()
  String get credentialJson;
}

@ZorphyUnion()
abstract class $PasskeyCancelled implements $PasskeyResult {}

@ZorphyUnion()
abstract class $PasskeyFailed implements $PasskeyResult {
  String get code;
  String get message;
}
