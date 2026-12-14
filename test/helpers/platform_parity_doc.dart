import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';

import 'port_operations.dart';

/// Marks the generated section of `doc/platform-parity.md`.
const String parityDocBegin = '<!-- parity:begin -->';
const String parityDocEnd = '<!-- parity:end -->';

/// Renders the parity section from the platform descriptors.
///
/// The documentation is derived from the descriptors, never maintained by
/// hand, so it cannot drift from what the adapters declare (FR-006, SC-004).
String generatePlatformParitySection(
  Map<String, PlatformCapabilities> descriptors,
) {
  final platforms = descriptors.keys.toList(growable: false);
  final out = StringBuffer()
    ..writeln('## Capability matrix')
    ..writeln()
    ..writeln(
      'Every `WebViewPlatformPort` operation against every platform '
      'descriptor. `yes` means the adapter declares the operation; `no` means '
      'it refuses it with `webview.unsupported` before any platform call.',
    )
    ..writeln()
    ..writeln('| Operation | ${platforms.join(' | ')} |')
    ..writeln('| --- | ${platforms.map((_) => '---').join(' | ')} |');

  for (final operation in portOperations) {
    final cells = platforms.map((name) {
      final declared = descriptors[name]!.supportedOperations.contains(
        operation,
      );
      return declared ? 'yes' : 'no';
    });
    out.writeln('| `$operation` | ${cells.join(' | ')} |');
  }

  out
    ..writeln()
    ..writeln('## Platform differences')
    ..writeln()
    ..writeln(
      'A missing operation is a typed refusal (`webview.unsupported`), never '
      'a silent no-op. The reason for each platform\'s omissions lives in its '
      'descriptor `notes` and is repeated here.',
    );

  for (final entry in descriptors.entries) {
    final capabilities = entry.value;
    final missing = portOperations
        .where(
          (operation) => !capabilities.supportedOperations.contains(operation),
        )
        .toList(growable: false);
    out
      ..writeln()
      ..writeln('### ${entry.key}');
    if (missing.isEmpty) {
      out.writeln('Declares every port operation.');
    } else {
      out.writeln('> ${capabilities.notes ?? 'No reason recorded.'}');
      out
        ..writeln()
        ..writeln(
          'Not declared: ${missing.map((operation) => '`$operation`').join(', ')}.',
        );
    }
  }

  return out.toString();
}
