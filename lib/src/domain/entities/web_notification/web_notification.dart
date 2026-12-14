import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_notification.zorphy.dart';

@ZorphyValue()
abstract class $WebNotification {
  String get id;
  String get title;
  String get body;
  String get dataJson;
}
