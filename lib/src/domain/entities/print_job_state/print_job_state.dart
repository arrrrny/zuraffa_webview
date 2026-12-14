import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'print_job_state.zorphy.dart';

@ZorphyUnion()
abstract class $PrintJobState {}

@ZorphyUnion()
abstract class $PrintJobQueued implements $PrintJobState {}

@ZorphyUnion()
abstract class $PrintJobPrinting implements $PrintJobState {}

@ZorphyUnion()
abstract class $PrintJobCompleted implements $PrintJobState {}

@ZorphyUnion()
abstract class $PrintJobFailed implements $PrintJobState {
  String get code;
  String get message;
}
