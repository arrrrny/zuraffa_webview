import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'list_print_jobs_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ListPrintJobsIntent {
  String? get requestNonce;
}
