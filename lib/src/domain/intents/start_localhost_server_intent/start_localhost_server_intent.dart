import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'start_localhost_server_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StartLocalhostServerIntent {
  String get root;
  int get port;
  String? get requestNonce;
}
