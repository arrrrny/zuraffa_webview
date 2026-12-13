import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'bridge_direction.zorphy.dart';

@ZorphyUnion()
abstract class $BridgeDirection {}

@ZorphyUnion()
abstract class $PageToApp implements $BridgeDirection {}

@ZorphyUnion()
abstract class $AppToPage implements $BridgeDirection {}
