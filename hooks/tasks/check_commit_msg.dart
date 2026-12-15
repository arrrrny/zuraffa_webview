import 'dart:io';

import 'hook_checks.dart';

/// commit-msg helper: validates the message file git passed as `$1`.
void main(List<String> args) {
  if (args.isEmpty) {
    stderr.writeln('commit-msg: no message file given');
    exit(1);
  }
  final violation = conventionalCommitViolation(
    File(args.first).readAsStringSync(),
  );
  if (violation != null) {
    stderr.writeln('commit-msg: $violation');
    stderr.writeln(
      '  expected e.g. "feat(webview): add the macOS capture host"',
    );
    exit(1);
  }
}
