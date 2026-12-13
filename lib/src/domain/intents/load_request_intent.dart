import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'load_request_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $LoadRequestIntent {
  String get webViewId;
  String get loadType;
  String? get uri;
  String get method;
  String get headersJson;
  String? get body;
  String? get html;
  String? get baseUri;
  String? get requestNonce;
}
