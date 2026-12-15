import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'auth_challenge_response.zorphy.dart';

@ZorphyUnion()
abstract class $AuthChallengeResponse {}

@ZorphyUnion()
abstract class $HttpAuthProvided implements $AuthChallengeResponse {
  @ZorphyRedacted()
  String get username;
  @ZorphyRedacted()
  String get password;
}

@ZorphyUnion()
abstract class $HttpAuthCancelled implements $AuthChallengeResponse {}

@ZorphyUnion()
abstract class $ClientCertProvided implements $AuthChallengeResponse {
  @ZorphyRedacted()
  String get certificateChainJson;
  @ZorphyRedacted()
  String? get keyJson;
}

@ZorphyUnion()
abstract class $ClientCertCancelled implements $AuthChallengeResponse {}

@ZorphyUnion()
abstract class $ServerTrustAccepted implements $AuthChallengeResponse {}

@ZorphyUnion()
abstract class $ServerTrustRejected implements $AuthChallengeResponse {}

@ZorphyUnion()
abstract class $SslErrorProceeded implements $AuthChallengeResponse {}

@ZorphyUnion()
abstract class $SslErrorCancelled implements $AuthChallengeResponse {}

@ZorphyUnion()
abstract class $SafeBrowsingAllowed implements $AuthChallengeResponse {}

@ZorphyUnion()
abstract class $SafeBrowsingBlocked implements $AuthChallengeResponse {}
