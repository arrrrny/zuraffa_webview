import '../service_worker_info/service_worker_info.dart';

import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'service_worker_list.zorphy.dart';

@ZorphyValue()
abstract class $ServiceWorkerList {
  List<ServiceWorkerInfo> get workers;
}
