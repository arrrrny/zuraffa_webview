import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'cancel_print_job_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $CancelPrintJobIntent {
  String get jobId;
  String? get requestNonce;
}
