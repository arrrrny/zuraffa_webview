/// Pure checks shared by the hooks in `hooks/`.
///
/// Kept free of hooksman imports so `test/hooks/` can exercise them without a
/// registered Git hook.
library;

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

/// Whether git's pre-push stdin carries a `v*` tag.
///
/// Each stdin line is `<local ref> <local sha> <remote ref> <remote sha>`.
bool pushesReleaseTag(String stdin) {
  return stdin.split('\n').any((line) {
    final fields = line.trim().split(' ');
    return fields.length >= 3 && fields[2].startsWith('refs/tags/v');
  });
}
