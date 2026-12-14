# TDD Test List: Windows and Linux Hosts

Derived from `spec.md` (US1-US3, FR-001..FR-007, SC-001..SC-004).

## Acceptance (outer) behaviors

| Id | Behavior | Test | State |
| --- | --- | --- | --- |
| A1 | The Windows adapter satisfies the shared port contract | `test/data/platforms/windows/windows_adapter_contract_test.dart` | DONE |
| A2 | The Linux adapter satisfies the shared port contract | `test/data/platforms/linux/linux_adapter_contract_test.dart` | DONE |
| A3 | A descriptor and its host registry cannot drift (Linux) | `test/data/platforms/linux/linux_descriptor_drift_test.dart` | DONE |
| A4 | Descriptor facts are pinned per platform | `test/data/platforms/platform_matrix_test.dart` | DONE |
| A5 | A missing native host is a typed unsupported failure | `test/data/platforms/linux/linux_webview_adapter_test.dart` | DONE |
| A6 | The native Linux host compiles and the Windows job runs on their runners | CI (`build-linux`, `contract-windows`) | PENDING (runner evidence) |

## Unit (inner) behaviors

| Id | Behavior | Test | State |
| --- | --- | --- | --- |
| U1 | Page info decodes a full snapshot | `webview2_scripts_test.dart` | DONE |
| U2 | Page info degrades missing fields to defaults | `webview2_scripts_test.dart` | DONE |
| U3 | Page info treats a non-string answer as empty | `webview2_scripts_test.dart` | DONE |
| U4 | Progress is 1 loaded / 0 loading | `webview2_scripts_test.dart` | DONE |
| U5 | History delta is the signed distance and refuses out-of-range | `webview2_scripts_test.dart` | DONE |
| U6 | The page snapshot script reads URL, title and secure context atomically | `webview2_scripts_test.dart` | DONE |
| U7 | A tagged JSON answer is decoded into its Dart shape | `method_channel_web_content_host_test.dart` | DONE |
| U8 | A malformed tagged answer falls back to its raw text | `method_channel_web_content_host_test.dart` | DONE |
| U9 | The native registry declares every operation once | `zuraffa_webview_plugin_test.cc` (gtest, CI) | DONE (source), PENDING (run) |

## Known limits

- The native Linux engine behaviors (navigation, JS, cookies, events) are
  written against WebKitGTK 4.1 but can only be exercised on a Linux runner
  with a display; this host has neither the development packages nor a C++
  toolchain. `specs/014-windows-linux-hosts/tasks.md` T013 tracks it.
