import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'print_job_info.zorphy.dart';

@ZorphyValue()
abstract class $PrintJobInfo {
  @ZorphyMock(preset: ZorphyMockPresets.uuid)
  String get id;
  String get name;
  String get state;
}
