import 'dart:async';

import 'package:hooksman/hooksman.dart';

import 'tasks/hook_checks.dart';

/// Commit-message gate: conventional commits, with merge and revert messages
/// exempted because git writes those itself.
Hook commitMsgHook() {
  return CommitMsgHook(tasks: [_ConventionalCommitTask()]);
}

Hook main() => commitMsgHook();

/// A top-level `.always()` task, not a `ShellTask.always`.
///
/// `ShellTask.always` marks only the shell task itself: its generated
/// `_OneShellTask.always` sub-task is still filtered against the hook's file
/// list in `HookTask.resolveSubTasks`. Commit-msg has no diff (`diffArgs: []`
/// is `git diff --name-only`), so on a clean tree that list is empty, the
/// sub-task is dropped, and the gate silently exits 0. Reading the message
/// file from a top-level task's `run` keeps the gate alive with no files.
class _ConventionalCommitTask extends HookTask {
  _ConventionalCommitTask() : super.always();

  @override
  String get name => 'conventional commit message';

  @override
  FutureOr<int> run(
    List<String> files, {
    required void Function(String? string) print,
    required void Function(HookTask, int) completeTask,
    required void Function(HookTask) startTask,
    required String? workingDirectory,
  }) {
    startTask(this);
    final violation = commitMessageFileViolation(hookContext.messageFile);
    if (violation != null) {
      print('commit-msg: $violation');
      print('  expected e.g. "feat(webview): add the macOS capture host"');
      completeTask(this, 1);
      return 1;
    }
    completeTask(this, 0);
    return 0;
  }
}
