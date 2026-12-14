import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'notification_permission.zorphy.dart';

@ZorphyUnion()
abstract class $NotificationPermission {}

@ZorphyUnion()
abstract class $NotificationGranted implements $NotificationPermission {}

@ZorphyUnion()
abstract class $NotificationDenied implements $NotificationPermission {}

@ZorphyUnion()
abstract class $NotificationDefault implements $NotificationPermission {}
