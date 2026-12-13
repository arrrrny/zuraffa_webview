import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the analyzer reports no warnings or errors', () async {
    final result = await Process.run('flutter', <String>[
      'analyze',
      '--no-fatal-infos',
    ]);

    expect(result.exitCode, 0, reason: '${result.stdout}${result.stderr}');
  }, timeout: const Timeout(Duration(minutes: 3)));
}
