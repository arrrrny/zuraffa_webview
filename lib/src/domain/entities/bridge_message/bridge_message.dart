import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/bridge_direction/bridge_direction.dart';

part 'bridge_message.zorphy.dart';

@ZorphyValue()
abstract class $BridgeMessage {
  @ZorphyMock(preset: ZorphyMockPresets.uuid)
  String get id;
  String get handler;
  String get origin;
  String get payloadJson;
  BridgeDirection get direction;
  String? get replyTo;
  String? get errorCode;
}
