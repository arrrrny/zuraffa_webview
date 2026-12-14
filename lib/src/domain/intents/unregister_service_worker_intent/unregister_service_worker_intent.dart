import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'unregister_service_worker_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $UnregisterServiceWorkerIntent {
  String get scope;
  String? get requestNonce;
}
