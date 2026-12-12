import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_view_load_type.zorphy.dart';

@ZorphyUnion()
abstract class $WebViewLoadType {}

@ZorphyUnion()
abstract class $Remote implements $WebViewLoadType {}

@ZorphyUnion()
abstract class $Asset implements $WebViewLoadType {}

@ZorphyUnion()
abstract class $File implements $WebViewLoadType {}

@ZorphyUnion()
abstract class $HtmlString implements $WebViewLoadType {}
