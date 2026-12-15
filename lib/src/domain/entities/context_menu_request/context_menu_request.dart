import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'context_menu_request.zorphy.dart';

@ZorphyValue()
abstract class $ContextMenuRequest {
  @ZorphyMock(preset: ZorphyMockPresets.url)
  String get linkUrl;
  String get imageUrl;
  String get selectionText;
  bool get isEditable;
  @ZorphyMock(preset: ZorphyMockPresets.url)
  String get pageUrl;
}
