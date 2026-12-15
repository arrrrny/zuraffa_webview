import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'service_worker_info.zorphy.dart';

@ZorphyValue()
abstract class $ServiceWorkerInfo {
  String get scope;
  String get state;
  String get origin;
}
