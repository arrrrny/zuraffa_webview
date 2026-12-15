import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'file_chooser_request.zorphy.dart';

@ZorphyValue()
abstract class $FileChooserRequest {
  String get acceptTypesJson;
  bool get allowsMultiple;
}
