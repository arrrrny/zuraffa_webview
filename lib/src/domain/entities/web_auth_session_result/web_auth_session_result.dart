import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_auth_session_result.zorphy.dart';

@ZorphyValue()
abstract class $WebAuthSessionResult {
  String? get callbackUrl;
  bool get cancelled;
  String? get errorMessage;
}
