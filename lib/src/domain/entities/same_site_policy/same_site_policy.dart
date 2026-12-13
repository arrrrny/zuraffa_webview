import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'same_site_policy.zorphy.dart';

@ZorphyUnion()
abstract class $SameSitePolicy {}

@ZorphyUnion()
abstract class $NonePolicy implements $SameSitePolicy {}

@ZorphyUnion()
abstract class $LaxPolicy implements $SameSitePolicy {}

@ZorphyUnion()
abstract class $StrictPolicy implements $SameSitePolicy {}

@ZorphyUnion()
abstract class $UnspecifiedPolicy implements $SameSitePolicy {}
