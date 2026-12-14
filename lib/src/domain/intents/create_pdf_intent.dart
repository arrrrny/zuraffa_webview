import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'create_pdf_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $CreatePdfIntent {
  String get webViewId;
  double get pageWidth;
  double get pageHeight;
  double get marginTop;
  double get marginRight;
  double get marginBottom;
  double get marginLeft;
  bool get background;
  String? get requestNonce;
}
