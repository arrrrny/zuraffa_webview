import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'injection_content.zorphy.dart';

/// The origin of content injected into a page (FR-008, FR-009).
///
/// Inline text is injected verbatim; an asset is read from the application's
/// asset bundle; a URL is fetched over HTTP(S). The data layer resolves every
/// variant to text before the platform sees it.
@ZorphyUnion()
abstract class $InjectionContent {}

/// Content carried inline in the call.
@ZorphyUnion()
abstract class $StringInjection implements $InjectionContent {
  String get content;
}

/// Content read from a Flutter asset path.
@ZorphyUnion()
abstract class $AssetInjection implements $InjectionContent {
  String get assetPath;
}

/// Content fetched from an HTTP(S) URL.
@ZorphyUnion()
abstract class $UrlInjection implements $InjectionContent {
  String get url;
}
