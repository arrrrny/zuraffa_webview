import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'trace_event.zorphy.dart';

@ZorphyValue()
abstract class $TraceEvent {
  String get name;
  String get category;
  int get timestampMicros;
  String? get payloadJson;
}
