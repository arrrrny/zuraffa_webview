import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'browser_chrome_options.zorphy.dart';

@ZorphyValue()
abstract class $BrowserChromeOptions {
  String? get title;
  bool get showToolbar;
  int get backgroundColor;
  int get foregroundColor;
  bool get showShareAction;
  bool get showCopyAction;
}
