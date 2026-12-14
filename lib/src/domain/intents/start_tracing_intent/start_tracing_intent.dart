import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'start_tracing_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StartTracingIntent {
  String? get requestNonce;
}
