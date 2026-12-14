import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../helpers/platform_parity_matrix.dart';

/// The port members a capability-gated operation is not.
///
/// `eventsOf` is a stream accessor, `capabilities` and `platform` are
/// descriptor getters. Every other `Future`-returning member is an operation
/// and must have exactly one parity matrix row.
void main() {
  test('every port operation has exactly one parity matrix row', () {
    final source = File('lib/src/domain/ports/webview_platform_port.dart')
        .readAsStringSync();
    final declaration = RegExp(
      r'^  (?:Future|Stream)<.*?> ([a-zA-Z]+)\(',
      multiLine: true,
    );
    final members = declaration
        .allMatches(source)
        .map((match) => match.group(1)!)
        .toSet();
    final operations = members.difference(nonOperationPortMembers);

    expect(
      operations.difference(portOperations.toSet()),
      isEmpty,
      reason:
          'A new port operation must be added to portOperations and the '
          'parity matrix in test/helpers/platform_parity_matrix.dart, and '
          'every adapter must implement or refuse it typed.',
    );
    expect(
      portOperations.toSet().difference(operations),
      isEmpty,
      reason: 'portOperations names an operation the port no longer declares.',
    );

    final rows = portOperationCases().map((row) => row.name).toList();
    expect(
      rows.toSet(),
      portOperations.toSet(),
      reason: 'The parity matrix must have one row per port operation.',
    );
    expect(rows.length, rows.toSet().length, reason: 'Duplicate matrix row.');
  });
}
