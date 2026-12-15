// Hook output goes to the developer's terminal.
// ignore_for_file: avoid_print

import 'dart:io';

import 'package:hooksman/hooksman.dart';

/// Pre-commit gate: the staged Dart files are formatted, generated files carry
/// no hand edits, and no file reaches into another package's `src/` or hides a
/// secret literal.
Hook main() {
  return PreCommitHook(
    tasks: [
      ShellTask(
        name: 'dart format (staged)',
        include: [
          Glob('hooks/**.dart'),
          Glob('lib/**.dart'),
          Glob('test/**.dart'),
          Glob('tool/**.dart'),
          Glob('example/**.dart'),
        ],
        commands: (filePaths) => [
          'dart format --output=none --set-exit-if-changed '
              '${filePaths.map((path) => "'${path.replaceAll("'", r"'\''")}'").join(' ')}',
        ],
      ),
      ShellTask.always(
        name: 'provenance (generated files unedited)',
        commands: (_) => ['bash tool/check_provenance.sh'],
      ),
      DartTask(
        name: 'no foreign src/ imports, no secret literals',
        include: [Glob('**.dart')],
        exclude: [Glob('**.g.dart'), Glob('**.zorphy.dart')],
        run: (filePaths) async {
          var failed = false;
          final foreignSrc = RegExp(
            r'''^\s*(?:import|export|part)\s+['"]package:([^/'"]+)/src/''',
          );
          final secret = RegExp(
            r'(gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}'
            r'|sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|xox[abprs]-[A-Za-z0-9-]{10,})',
          );
          const self = 'zuraffa_webview';
          for (final path in filePaths) {
            final lines = File(path).readAsLinesSync();
            for (var i = 0; i < lines.length; i++) {
              final line = lines[i];
              final src = foreignSrc.firstMatch(line);
              if (src != null && src.group(1) != self) {
                print("$path:${i + 1}: imports ${src.group(1)}'s src/");
                failed = true;
              }
              // Test fixtures intentionally carry fake token shapes.
              if (!path.startsWith('test/') && secret.hasMatch(line)) {
                print('$path:${i + 1}: possible secret literal');
                failed = true;
              }
            }
          }
          return failed ? 1 : 0;
        },
      ),
    ],
  );
}
