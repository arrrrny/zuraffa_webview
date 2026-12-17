import 'dart:async';
import 'dart:io';

import 'package:hooksman/hooksman.dart';

/// A shell task that runs even when the hook's file list is empty.
///
/// `ShellTask.always` marks only the shell task itself: its generated
/// `_OneShellTask.always` sub-task is still filtered against the hook's file
/// list in `HookTask.resolveSubTasks`. A hook with no diff (commit-msg, or a
/// tag-only push where `@{u}..HEAD` is empty) therefore drops every command and
/// exits 0. Running the command from a top-level task's `run` keeps it alive.
class AlwaysShellTask extends HookTask {
  AlwaysShellTask({required this.taskName, required String Function() command})
    : _commandBuilder = command,
      super.always();

  final String taskName;
  final String Function() _commandBuilder;

  @override
  String get name => taskName;

  @override
  FutureOr<int> run(
    List<String> files, {
    required void Function(String? string) print,
    required void Function(HookTask, int) completeTask,
    required void Function(HookTask) startTask,
    required String? workingDirectory,
  }) async {
    startTask(this);
    final command = _commandBuilder();
    final result = await Process.run('bash', [
      '-c',
      [if (workingDirectory case final dir?) 'cd $dir && ', command].join(),
    ]);
    final out = (result.stdout as String).trim();
    final err = (result.stderr as String).trim();
    if (out.isNotEmpty) print(out);
    if (err.isNotEmpty) print(err);
    completeTask(this, result.exitCode);
    if (result.exitCode != 0) {
      print('Task failed: $taskName');
      print('-- script --');
      print(command);
    }
    return result.exitCode;
  }
}
