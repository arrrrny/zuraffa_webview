import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'permission_request.zorphy.dart';

@ZorphyValue()
abstract class $PermissionRequest {
  String get resource;
  String get origin;
}
