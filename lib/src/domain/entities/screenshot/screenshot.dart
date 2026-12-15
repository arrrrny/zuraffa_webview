import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'screenshot.zorphy.dart';

@ZorphyValue()
abstract class $Screenshot {
  List<int> get bytes;
  int get width;
  int get height;
}
