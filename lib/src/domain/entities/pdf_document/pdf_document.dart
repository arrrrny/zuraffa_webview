import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'pdf_document.zorphy.dart';

@ZorphyValue()
abstract class $PdfDocument {
  List<int> get bytes;
  int get pageCount;
}
