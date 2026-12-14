import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'stop_localhost_server_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StopLocalhostServerIntent {
  String? get requestNonce;
}
