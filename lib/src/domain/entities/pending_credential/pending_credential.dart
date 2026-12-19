import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'pending_credential.zorphy.dart';

@ZorphyEntity(principalKey: [#webViewId, #family, #challengeId])
@ZorphyIndex<PendingCredential>([#webViewId, #family])
abstract class $PendingCredential {
  String get webViewId;
  String get family;
  String get challengeId;
  String get kind;
}
