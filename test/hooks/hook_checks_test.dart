import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../hooks/tasks/hook_checks.dart';

void main() {
  group('conventionalCommitViolation', () {
    test('accepts a conventional commit', () {
      expect(conventionalCommitViolation('feat(webview): add capture'), isNull);
      expect(conventionalCommitViolation('chore!: drop the v7 shim'), isNull);
    });

    test('rejects a free-form message', () {
      expect(
        conventionalCommitViolation('update stuff'),
        'not a conventional commit: update stuff',
      );
    });

    test('exempts merge and revert messages', () {
      expect(conventionalCommitViolation('Merge branch master'), isNull);
      expect(conventionalCommitViolation('Revert "feat: x"'), isNull);
    });

    test('ignores comment lines and an empty message', () {
      expect(
        conventionalCommitViolation('# a comment\n\nfix: real subject'),
        isNull,
      );
      expect(conventionalCommitViolation('# only comments\n'), isNull);
    });
  });

  group('pushesReleaseTag', () {
    test('a branch push is not a release', () {
      expect(
        pushesReleaseTag('refs/heads/feat/x aaa refs/heads/feat/x bbb'),
        isFalse,
      );
    });

    test('a v* tag push is a release', () {
      expect(
        pushesReleaseTag('refs/tags/v8.0.0 aaa refs/tags/v8.0.0 bbb'),
        isTrue,
      );
    });

    test('a non-v tag is not a release', () {
      expect(
        pushesReleaseTag('refs/tags/nightly aaa refs/tags/nightly bbb'),
        isFalse,
      );
    });

    test('one tag among several refs is a release', () {
      expect(
        pushesReleaseTag(
          'refs/heads/master aaa refs/heads/master bbb\n'
          'refs/tags/v1.2.3 ccc refs/tags/v1.2.3 ddd',
        ),
        isTrue,
      );
    });

    test('empty stdin is not a release', () {
      expect(pushesReleaseTag(''), isFalse);
    });

    test('a tag deletion is not a release', () {
      expect(
        pushesReleaseTag(
          '(delete) 0000000000000000000000000000000000000000 '
          'refs/tags/v1.2.3 0000000000000000000000000000000000000000',
        ),
        isFalse,
      );
    });
  });

  group('commitMessageFileViolation', () {
    test('accepts a conventional message file', () {
      final file = File(
        '${Directory.systemTemp.createTempSync('hook-checks').path}/msg',
      )..writeAsStringSync('fix(webview): quote the staged paths\n');
      expect(commitMessageFileViolation(file.path), isNull);
    });

    test('rejects a free-form message file', () {
      final file = File(
        '${Directory.systemTemp.createTempSync('hook-checks').path}/msg',
      )..writeAsStringSync('update stuff\n');
      expect(
        commitMessageFileViolation(file.path),
        'not a conventional commit: update stuff',
      );
    });

    test('reports a missing file instead of throwing', () {
      expect(
        commitMessageFileViolation('/nonexistent/commit-message'),
        startsWith('cannot read message file'),
      );
    });

    test('reports a missing path argument', () {
      expect(commitMessageFileViolation(null), 'git passed no message file');
    });
  });
}
