import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'print_page_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $PrintPageIntent {
  String get webViewId;
  String get jobName;
  String? get frameName;
  double get pageWidth;
  double get pageHeight;
  double get marginTop;
  double get marginRight;
  double get marginBottom;
  double get marginLeft;
  bool get background;
  int get copies;
  String? get requestNonce;
}
