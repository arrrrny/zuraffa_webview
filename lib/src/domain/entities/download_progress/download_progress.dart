import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'download_progress.zorphy.dart';

@ZorphyValue()
abstract class $DownloadProgress {
  @ZorphyMock(preset: ZorphyMockPresets.uuid)
  String get downloadId;
  int get receivedBytes;
  int get totalBytes;
  bool get done;
}
