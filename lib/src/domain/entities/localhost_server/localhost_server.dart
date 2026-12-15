import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'localhost_server.zorphy.dart';

@ZorphyValue()
abstract class $LocalhostServer {
  String get root;
  int get port;
  bool get running;
}
