import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_archive.zorphy.dart';

@ZorphyValue()
abstract class $WebArchive {
  List<int> get bytes;
  String get mimeType;
}
