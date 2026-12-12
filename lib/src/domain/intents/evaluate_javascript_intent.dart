import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'evaluate_javascript_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $EvaluateJavaScriptIntent {
  String get webViewId;
  String get script;
}
