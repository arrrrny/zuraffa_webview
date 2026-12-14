import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_message.zorphy.dart';

/// One message delivered from a page to the app (FR-013).
///
/// [dataJson] is the message payload in its JSON form, [sourceOrigin] is the
/// security origin of the posting frame, and [sourceFrameId] identifies that
/// frame (`main` for the main frame).
@ZorphyValue()
abstract class $WebMessage {
  String get channelId;
  String get dataJson;
  String get sourceOrigin;
  String get sourceFrameId;
}
