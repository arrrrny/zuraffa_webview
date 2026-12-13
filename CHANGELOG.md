## 0.0.1

Initial development release of the federated Flutter WebView.

* One platform port (`WebViewPlatformPort`) over generated Zuraffa use cases
  and Zorphy entities.
* Embedded, headless and in-app browser controllers.
* Navigation, JavaScript evaluation with a bounded typed result, cookies
  (read/set/delete/clear), web storage, capture and a page bridge.
* User-script injection at document start and document end.
* Dart hosts for Web, Windows (WebView2) and Linux (CEF); native hosts for
  Android (Kotlin), iOS and macOS (Swift).
* 100% line coverage of hand-written Dart, enforced by
  `tool/check_coverage.sh`, plus a provenance gate for generated files.
