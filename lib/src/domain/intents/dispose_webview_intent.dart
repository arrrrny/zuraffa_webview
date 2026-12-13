import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'dispose_webview_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $DisposeWebViewIntent {
  String get webViewId;
}
