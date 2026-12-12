import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie/cookie.dart';

part 'cookie_collection.zorphy.dart';

@ZorphyValue()
abstract class $CookieCollection {
  List<Cookie> get cookies;
}
