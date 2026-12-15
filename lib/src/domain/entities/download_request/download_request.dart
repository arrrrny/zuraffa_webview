import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'download_request.zorphy.dart';

@ZorphyValue()
abstract class $DownloadRequest {
  String get url;
  String get mimeType;
  String get filename;
  String get disposition;
}
