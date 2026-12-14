import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'configure_tracing_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ConfigureTracingIntent {
  List<String> get categories;
  String? get destination;
  String? get requestNonce;
}
