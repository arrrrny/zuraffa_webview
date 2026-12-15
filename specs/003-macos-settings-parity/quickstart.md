# Quickstart: macOS Settings Parity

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

Expected: all tests pass; coverage of hand-written Dart is 100%.

### 2. Full settings round-trip

Build a settings profile with every field set to a non-default value,
serialize it, deserialize it, and compare field by field.

Expected: zero field loss.

### 3. Defaults match the reference

Compare the defaults table with the entity's defaults.

Expected: every field's default equals the recorded reference default.

### 4. Classification completeness

Walk the macOS classification table and assert every settings field appears
exactly once with a status of runtime, creation-only or unsupported.

Expected: no field is missing or classified twice.

### 5. Apply at creation

Create a view with a profile that disables JavaScript and sets a custom user
agent, then read the effective settings.

Expected: both applied; unsupported fields reported by name.

### 6. Runtime apply as a diff

Change the user agent on a live view; change a creation-only setting.

Expected: the user agent is applied; the creation-only setting is reported
immutable; an in-flight load is not cancelled.

### 7. Validation

Submit an out-of-range number and an unknown enum value.

Expected: one typed `webview.invalidRequest` naming both fields.

### 8. macOS build

```bash
cd example
flutter build macos --debug
```

Expected: the example app compiles with the extended Swift host.

## References

- [spec.md](./spec.md)
- [plan.md](./plan.md)
- [contracts/settings-port.md](./contracts/settings-port.md)
- [data-model.md](./data-model.md)
