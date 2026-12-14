import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_options/pdf_options.dart';

part 'print_settings.zorphy.dart';

@ZorphyValue()
abstract class $PrintSettings {
  PdfOptions get options;
  int get copies;
}
