import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/web_history_entry/web_history_entry.dart';

part 'web_history.zorphy.dart';

@ZorphyValue()
abstract class $WebHistory {
  int get currentIndex;
  List<WebHistoryEntry> get entries;
}
