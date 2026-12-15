/// Pure checks shared by the hooks in `hooks/`.
///
/// Kept free of hooksman imports so `test/hooks/` can exercise them without a
/// registered Git hook.
library;

import 'dart:io';

/// Returns why [message] is not a conventional commit, or null when it is.
///
/// Merge and revert messages are exempt: git writes them itself.
String? conventionalCommitViolation(String message) {
  final firstLine = message
      .split('\n')
      .where((line) => !line.startsWith('#'))
      .map((line) => line.trim())
      .firstWhere((line) => line.isNotEmpty, orElse: () => '');
  if (firstLine.isEmpty) return null;
  if (firstLine.startsWith('Merge ') || firstLine.startsWith('Revert "')) {
    return null;
  }
  final conventional = RegExp(
    r'^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)'
    r'(\([a-z0-9._/-]+\))?!?: .+',
  );
  if (conventional.hasMatch(firstLine)) return null;
  return 'not a conventional commit: $firstLine';
}

/// Reads the commit-msg file git passed and returns why it is invalid, or null.
///
/// A missing or unreadable file is reported as one clean line instead of an
/// unhandled [FileSystemException] stack trace.
String? commitMessageFileViolation(String? path) {
  if (path == null) return 'git passed no message file';
  final String message;
  try {
    message = File(path).readAsStringSync();
  } on FileSystemException catch (error) {
    return 'cannot read message file $path: ${error.message}';
  }
  return conventionalCommitViolation(message);
}

/// Whether git's pre-push stdin carries a `v*` tag.
///
/// Each stdin line is `<local ref> <local sha> <remote ref> <remote sha>`.
/// A tag deletion (`git push --delete origin v1.2.3`) carries `(delete)` as the
/// local ref and zeros as the remote sha - that is not a release push.
bool pushesReleaseTag(String stdin) {
  return stdin.split('\n').any((line) {
    final fields = line.trim().split(' ');
    if (fields.length < 4) return false;
    if (fields[0] == '(delete)') return false;
    if (fields[3].replaceAll('0', '').isEmpty) return false;
    return fields[2].startsWith('refs/tags/v');
  });
}
