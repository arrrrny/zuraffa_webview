import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'page_info.zorphy.dart';

@ZorphyValue()
abstract class $PageInfo {
  Uri? get url;
  Uri? get originalUrl;
  String? get title;
  double get progress;
  bool get isLoading;
  bool get hasOnlySecureContent;
}
