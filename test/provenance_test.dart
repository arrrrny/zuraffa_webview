import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the provenance gate passes', () async {
    final result = await Process.run('bash', <String>[
      'tool/check_provenance.sh',
    ]);

    expect(result.exitCode, 0, reason: '${result.stdout}${result.stderr}');
  }, timeout: const Timeout(Duration(minutes: 3)));
}
