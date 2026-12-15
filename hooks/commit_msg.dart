import 'package:hooksman/hooksman.dart';

/// Commit-message gate: conventional commits, with merge and revert messages
/// exempted because git writes those itself.
Hook main() {
  return CommitMsgHook(
    tasks: [
      // A DartTask is skipped when the hook's diff is empty, and commit-msg has
      // no diff - so this has to be an `.always()` shell task.
      ShellTask.always(
        name: 'conventional commit message',
        commands: (_) {
          final path = hookContext.messageFile;
          if (path == null) {
            return [
              'echo "commit-msg: git passed no message file" >&2; exit 1',
            ];
          }
          final quoted = "'${path.replaceAll("'", r"'\''")}'";
          return ['dart run hooks/tasks/check_commit_msg.dart $quoted'];
        },
      ),
    ],
  );
}
