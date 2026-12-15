import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_margins/pdf_margins.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_page_size/pdf_page_size.dart';

part 'pdf_options.zorphy.dart';

@ZorphyValue()
abstract class $PdfOptions {
  PdfPageSize get pageSize;
  PdfMargins get margins;
  bool get background;
}
