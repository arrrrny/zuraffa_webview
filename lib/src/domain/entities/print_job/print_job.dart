import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';

part 'print_job.zorphy.dart';

@ZorphyEntity(principalKey: #id)
abstract class $PrintJob {
  String get id;
  String get name;
  PrintJobState get state;
}
