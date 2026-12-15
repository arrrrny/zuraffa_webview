import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'context_menu_entry.zorphy.dart';

@ZorphyValue()
abstract class $ContextMenuEntry {
  @ZorphyMock(preset: ZorphyMockPresets.uuid)
  String get id;
  String get label;
}
