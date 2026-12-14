# Quickstart: macOS Navigation and History Parity

## Prerequisites

- Flutter 3.50.1+ and the pinned toolchain from `TOOLCHAIN.md`
- macOS 12+ for the native build
- `flutter pub get` in the repository root and in `example/`

## Validation scenarios

### 1. Unit and contract suite (no device)

```bash
flutter test --concurrency=2
flutter test --coverage --concurrency=2 && bash tool/check_coverage.sh
```

Expected: all tests pass, coverage of hand-written Dart is 100%.

### 2. History navigation (fake port)

Drive `goToHistoryEntry(2)` against a recording fake port with a five-entry
history and assert one command with index 2. Repeat with index 7 and assert
`webview.invalidRequest` with zero commands.

### 3. Back-forward list round-trip

Return a scripted `WKBackForwardList` shape from the fake and assert every
entry's index, URL, title and `isCurrent` survive the mapping in order.

### 4. Page info snapshot

Return a redirected page with mixed content and assert `url != originalUrl`,
`hasOnlySecureContent == false`, progress in `[0,1]`, and `isLoading` true.

### 5. Event ordering

Push `pageTitleChanged`, `pageUrlChanged`, `historyChanged` through the fake
event stream and assert the observed order equals the pushed order; dispose and
assert nothing follows.

### 6. macOS build

```bash
cd example
flutter build macos --debug
```

Expected: the example app compiles with the extended Swift host.

## References

- [spec.md](./spec.md)
- [contracts/platform-port.md](./contracts/platform-port.md)
- [contracts/public-api.md](./contracts/public-api.md)
- [data-model.md](./data-model.md)
