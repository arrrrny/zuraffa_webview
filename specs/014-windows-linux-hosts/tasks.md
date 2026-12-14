# Tasks: Windows and Linux Hosts

Every task carries its verification. `[x]` means the evidence exists in this
change; `[ ]` names what is deferred.

## Windows host (FR-001, FR-003, FR-004)

- [x] T001 Unit-test the WebView2 script helpers (page snapshot decode,
  history delta, snapshot script) before writing them.
  Verify: `flutter test test/data/platforms/windows/webview2_scripts_test.dart`.
- [x] T002 Implement `webview2_scripts.dart` (red → green recorded in
  `tdd/cycle-log.md`).
- [x] T003 Serve history (`goToHistoryEntry`, `readWebHistory`), page info,
  origin reload, settings and user scripts from the WebView2 host, and record
  the history from the navigation stream.
- [x] T004 Declare exactly the served operations in the Windows descriptor and
  map a missing WebView2 Runtime to a typed unsupported failure.
  Verify: `test/data/platforms/platform_matrix_test.dart`.
- [x] T005 Run the shared port contract for Windows.
  Verify: `test/data/platforms/windows/windows_adapter_contract_test.dart`.

## Linux host (FR-002, FR-003, FR-004)

- [x] T006 Align the Dart descriptor with the native host and run the shared
  port contract over the channel.
  Verify: `test/data/platforms/linux/linux_adapter_contract_test.dart`,
  `linux_webview_adapter_test.dart`.
- [x] T007 Implement the WebKitGTK native host
  (`linux/webview_host.{h,cc}`) and register its channel in
  `linux/zuraffa_webview_plugin.cc`.
- [x] T008 Decode the tagged JSON JavaScript result in the shared channel host.
  Verify: `test/data/platforms/channel/method_channel_web_content_host_test.dart`.
- [x] T009 Pin the native operation registry and compare it with the Dart
  descriptor.
  Verify: `test/data/platforms/linux/linux_descriptor_drift_test.dart` and the
  native `WebViewHost` gtest.

## Platforms and docs

- [x] T010 Run the platform matrix over both descriptors.
  Verify: `test/data/platforms/platform_matrix_test.dart`.
- [x] T011 Update the README and AGENTS platform tables.

## CI (FR-005, US3)

- [x] T012 Add `contract-windows` and `contract-linux` jobs, and install
  `libwebkit2gtk-4.1-dev` for the Linux build.
- [ ] T013 Confirm the Linux native compile and the Windows job on their
  runners. This host cannot compile C++ or run Windows, so the evidence is the
  PR's CI run (FR-006).
