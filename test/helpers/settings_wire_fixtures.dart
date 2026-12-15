// Wire fixtures shared by the effective-settings readback tests.

/// The 11 required `WebViewSettings` fields at their documented defaults.
Map<String, Object?> requiredSettingsWire() => <String, Object?>{
  'javaScriptEnabled': true,
  'domStorageEnabled': true,
  'mediaPlaybackRequiresUserGesture': true,
  'mixedContentMode': <String, Object?>{'kind': 'never_allow'},
  'supportZoom': true,
  'backgroundColor': 0,
  'debuggingEnabled': false,
  'bridgeEnabled': false,
  'bridgeAllowedOrigins': <String>[],
  'captureEnabled': false,
};

/// A complete `SettingsReport` wire map.
Map<String, Object?> settingsReportWire({
  String platform = 'macos',
  List<String> applied = const <String>[],
  List<String> unsupported = const <String>[],
  List<String> ignored = const <String>[],
  List<String> conflicts = const <String>[],
  String effectiveJson = '{}',
}) => <String, Object?>{
  'platform': platform,
  'applied': applied,
  'unsupported': unsupported,
  'ignored': ignored,
  'conflicts': conflicts,
  'effectiveJson': effectiveJson,
};
