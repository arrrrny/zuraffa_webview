import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'console_message.zorphy.dart';

@ZorphyValue()
abstract class $ConsoleMessage {
  String get level;
  String get text;
  String get source;
}
