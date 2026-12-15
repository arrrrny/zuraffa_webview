import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_message_channel.zorphy.dart';

/// One messaging endpoint pair (app side and page side) of a view (FR-012).
@ZorphyValue()
abstract class $WebMessageChannel {
  String get id;
  String get webViewId;
}
