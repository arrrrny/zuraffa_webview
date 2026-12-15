import 'package:flutter_test/flutter_test.dart';

import '../../hooks/commit_msg.dart';
import '../../hooks/pre_push.dart';

/// Regression for the `.always()` wiring: an `always` sub-task of a
/// `ShellTask` is still filtered against the hook's file list, so the gate
/// silently vanished on a clean tree or a tag-only push. The gates must
/// resolve to a runnable task on an empty file list.
void main() {
  test('commit-msg gate runs with no changed files', () {
    final hook = commitMsgHook();
    expect(hook.shouldRunOnEmpty, isTrue);
    final resolved = hook.resolve(const []);
    expect(resolved.tasks, hasLength(1));
    expect(resolved.tasks.single.always, isTrue);
  });

  test('pre-push gates run with no changed files', () {
    final hook = prePushHook();
    expect(hook.shouldRunOnEmpty, isTrue);
    final resolved = hook.resolve(const []);
    expect(resolved.tasks, isNotEmpty);
    expect(resolved.tasks.every((task) => task.always), isTrue);
  });
}
