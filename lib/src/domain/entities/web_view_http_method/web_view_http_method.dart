import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_view_http_method.zorphy.dart';

@ZorphyUnion()
abstract class $WebViewHttpMethod {}

@ZorphyUnion()
abstract class $Get implements $WebViewHttpMethod {}

@ZorphyUnion()
abstract class $Post implements $WebViewHttpMethod {}
