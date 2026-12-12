import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'mixed_content_mode.zorphy.dart';

@ZorphyUnion()
abstract class $MixedContentMode {}

@ZorphyUnion()
abstract class $NeverAllow implements $MixedContentMode {}

@ZorphyUnion()
abstract class $CompatibilityMode implements $MixedContentMode {}

@ZorphyUnion()
abstract class $AlwaysAllow implements $MixedContentMode {}
