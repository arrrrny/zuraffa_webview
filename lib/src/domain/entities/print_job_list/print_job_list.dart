import '../print_job_info/print_job_info.dart';

import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'print_job_list.zorphy.dart';

@ZorphyValue()
abstract class $PrintJobList {
  List<PrintJobInfo> get jobs;
}
