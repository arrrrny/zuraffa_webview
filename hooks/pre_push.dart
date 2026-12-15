import 'package:hooksman/hooksman.dart';

import 'tasks/hook_checks.dart';

/// Pre-push gate: the same gates CI runs, plus the fleet release gate when the
/// push carries a `v*` tag. Tasks run sequentially on purpose - the analyze,
/// proof and test steps are each heavy and this host is shared.
Hook main() {
  return PrePushHook(
    runInParallel: false,
    tasks: [
      ShellTask.always(name: 'analyze', commands: (_) => ['sip run analyze']),
      ShellTask.always(name: 'proof', commands: (_) => ['sip run proof']),
      ShellTask.always(
        name: 'test (--concurrency=2)',
        commands: (_) => ['sip run test'],
      ),
      ShellTask.always(
        name: 'release clean-checkout gate (v* tags)',
        commands: (_) => [
          if (pushesReleaseTag(hookContext.stdin))
            'sip run release clean-gate'
          else
            'echo "pre-push: no v* tag in this push - release gate skipped"',
        ],
      ),
    ],
  );
}
