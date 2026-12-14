import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'stop_tracing_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StopTracingIntent {
  String? get requestNonce;
}
