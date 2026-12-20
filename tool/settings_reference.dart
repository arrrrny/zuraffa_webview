import 'package:zuraffa_webview/src/data/datasources/web_view_settings_catalog.dart';

/// Prints the settings reference (doc/webview-settings.md) from the catalog.
///
/// Run from the repository root:
///   dart run tool/settings_reference.dart > doc/webview-settings.md
void main() {
  final buffer = StringBuffer()
    ..writeln('# WebView settings reference')
    ..writeln()
    ..writeln(
      'Generated from `lib/src/data/datasources/web_view_settings_catalog.dart`',
    )
    ..writeln(
      'by `dart run tool/settings_reference.dart`. Do not edit by hand.',
    )
    ..writeln()
    ..writeln(
      'The model is platform-neutral (FR-015): the macOS columns are the one '
      'platform mapped today; every other platform receives the same profile '
      'through its port and reports what it cannot honor.',
    )
    ..writeln();

  final groups = <String, List<SettingDescriptor>>{};
  for (final field in WebViewSettingsCatalog.fields) {
    (groups[field.group] ??= <SettingDescriptor>[]).add(field);
  }

  for (final entry in groups.entries) {
    buffer
      ..writeln('## ${entry.key}')
      ..writeln()
      ..writeln('| Setting | Kind | Default | Range / values | macOS |')
      ..writeln('| --- | --- | --- | --- | --- |');
    for (final field in entry.value) {
      final bounds = <String>[
        if (field.minimum != null || field.maximum != null)
          '${field.minimum ?? '-∞'}..${field.maximum ?? '∞'}',
        if (field.allowedValues.isNotEmpty) field.allowedValues.join(', '),
      ].join('; ');
      final macos = switch ((field.support, field.mutability)) {
        (SettingSupport.unsupported, _) => 'unsupported',
        (_, SettingMutability.runtime) => 'runtime-mutable',
        _ => 'creation-only',
      };
      final macosWithFloor = field.darwinMinimumOs == null
          ? macos
          : '$macos (${field.darwinMinimumOs})';
      buffer.writeln(
        '| `${field.name}` | ${field.kind.name} | '
        '${field.defaultValue == null ? 'platform default' : '`${field.defaultValue}`'} | '
        '${bounds.isEmpty ? '—' : bounds} | $macosWithFloor |',
      );
    }
    buffer.writeln();
  }
  // ignore: avoid_print
  print(buffer.toString());
}
