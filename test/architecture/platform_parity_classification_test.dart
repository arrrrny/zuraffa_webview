import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/linux/linux_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/web/web_webview_capabilities.dart';
import 'package:zuraffa_webview/src/data/platforms/windows/windows_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';

import '../helpers/port_operations.dart';

/// The three platforms whose notes must classify every unimplemented operation
/// as planned parity or a permanent platform limit (issue #262).
Map<String, PlatformCapabilities> _classifiedDescriptors() => {
  'Web': webWebViewCapabilities(),
  'Windows': windowsWebViewCapabilities(),
  'Linux': linuxWebViewCapabilities(),
};

const String _plannedMarker = 'Planned parity';
const String _permanentMarker = 'Permanent platform limits';

void main() {
  test('Windows/Linux/Web notes classify every unimplemented operation in exactly one group', () {
    for (final entry in _classifiedDescriptors().entries) {
      final declared = entry.value.supportedOperations.toSet();
      final omitted = portOperations
          .where((op) => !declared.contains(op))
          .toList();
      final notes = entry.value.notes;
      expect(notes, isNotNull, reason: '${entry.key} descriptor has no notes');
      final text = notes!;

      expect(
        text,
        contains(_plannedMarker),
        reason: '${entry.key} notes carry no planned-parity classification',
      );
      expect(
        text,
        contains(_permanentMarker),
        reason:
            '${entry.key} notes carry no permanent-platform-limit classification',
      );

      final permanentAt = text.indexOf(_permanentMarker);
      final planned = text.substring(0, permanentAt);
      final permanent = text.substring(permanentAt);

      for (final op in omitted) {
        final token = '`$op`';
        final inPlanned = planned.contains(token);
        final inPermanent = permanent.contains(token);
        expect(
          inPlanned || inPermanent,
          isTrue,
          reason: '${entry.key}: `$op` is not classified in either group',
        );
        expect(
          inPlanned != inPermanent,
          isTrue,
          reason: '${entry.key}: `$op` must be classified in exactly one group',
        );
      }

      // The notes classify exactly the omitted operations — no extras, no gaps.
      final backticked = RegExp(r'`([A-Za-z][A-Za-z0-9]*)`')
          .allMatches(text)
          .map((m) => m.group(1)!)
          .toSet();
      expect(
        backticked,
        omitted.toSet(),
        reason:
            '${entry.key}: notes classify exactly the unimplemented operations',
      );
    }
  });
}
