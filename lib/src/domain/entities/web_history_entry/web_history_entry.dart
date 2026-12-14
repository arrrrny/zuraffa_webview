import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_history_entry.zorphy.dart';

@ZorphyValue()
abstract class $WebHistoryEntry {
  int get index;
  Uri? get url;
  String? get title;
  bool get isCurrent;
}
