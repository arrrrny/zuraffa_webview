import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'list_service_workers_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ListServiceWorkersIntent {
  String? get requestNonce;
}
