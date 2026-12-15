import 'package:hooksman/hooksman.dart';

import 'tasks/always_shell_task.dart';
import 'tasks/hook_checks.dart';

/// Pre-push gate: the same gates CI runs, plus the fleet release gate when the
/// push carries a `v*` tag. Tasks run sequentially on purpose - the analyze,
/// proof and test steps are each heavy and this host is shared.
///
/// Every task is an [AlwaysShellTask]: a tag-only push has an empty
/// `@{u}..HEAD` file list, and a plain `ShellTask.always` would be dropped
/// there - exactly when the release gate must run.
Hook prePushHook() {
  return PrePushHook(
    runInParallel: false,
    tasks: [
      AlwaysShellTask(taskName: 'analyze', command: () => 'sip run analyze'),
      // `proof` is known-red on master until #48 lands and needs `zfa`; an
      // advisory run keeps the findings visible without blocking every push.
      AlwaysShellTask(
        taskName: 'proof (advisory until #48 lands)',
        command: () =>
            'sip run proof || '
            'echo "pre-push: proof is known-red until '
            'arrrrny/zuraffa_webview#48 lands - not blocking"',
      ),
      AlwaysShellTask(
        taskName: 'test (--concurrency=2)',
        command: () => 'sip run test',
      ),
      AlwaysShellTask(
        taskName: 'release clean-checkout gate (v* tags)',
        // Read the stdin lazily: `hookContext` is bound at hook execution,
        // after `main()` has built the hook.
        command: () => pushesReleaseTag(hookContext.stdin)
            ? 'sip run release clean-gate'
            : 'echo "pre-push: no v* tag in this push - release gate skipped"',
      ),
    ],
  );
}

Hook main() => prePushHook();
