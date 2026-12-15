---
feature: 003-macos-settings-parity
loop: outside-in
profile: .specify/memory/tdd-profile.md
spec_criteria: 12
planned_at: 5300049
updated_at: 5300049
suite_baseline: green
---

# Test List: macOS Settings Parity

Acceptance behaviors are hosted headlessly in
`test/acceptance/settings_acceptance_test.dart` driving the real controller and
adapter against the recording fake host. The profile's device acceptance runner
(`cd example && flutter test integration_test/{file} -d <device>`) exists but is
not part of the headless loop; the native-only appliers are validated by the
example build and the quickstart run instead.

## Outer loop: acceptance behaviors

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| A1 | A created view with a custom user agent sends it to the host | FR-003 | example | DONE | `test/acceptance/settings_acceptance_test.dart::A1 a created view with a custom user agent sends it to the host` |
| A2 | A created view with JavaScript disabled sends it to the host | FR-003 | example | DONE | `test/acceptance/settings_acceptance_test.dart::A2 a created view with JavaScript disabled sends it to the host` |
| A3 | Creating with a platform-unsupported setting succeeds and reports it by name | FR-004 | example | GREEN | `test/acceptance/settings_acceptance_test.dart::A3 creating with a platform-unsupported setting succeeds and reports it by name` |
| A4 | Creating without a profile applies the documented defaults | FR-002 | example | PENDING | |
| A5 | Changing the user agent at runtime applies it to subsequent requests | FR-005 | example | PENDING | |
| A6 | Changing a creation-only setting at runtime succeeds and reports it as not applied | FR-006 | example | PENDING | |
| A7 | Changing settings during a pending load does not cancel the load | SC-005 | example | PENDING | |
| A8 | Reading effective settings after creation lists every requested setting with its status | FR-007 | example | PENDING | |
| A9 | Reading effective settings after a runtime change reflects the change | FR-007 | example | PENDING | |
| A10 | An out-of-range numeric setting is rejected with a typed error naming the field and range | FR-008 | example | PENDING | |
| A11 | An unknown enum setting is rejected with a typed error naming the field | FR-008 | example | PENDING | |
| A12 | An omitted platform-specific setting uses its documented default | FR-002 | example | PENDING | |

## Inner loop: unit behaviors

### `lib/src/domain/entities/web_view_settings/web_view_settings.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U1 | Every field's default equals the recorded reference default | FR-002 | example | PENDING | |
| U2 | A fully populated profile round-trips through serialization with zero field loss | FR-010 | example | PENDING | |
| U3 | The existing 11 fields keep their names, defaults and semantics | FR-011 | example | PENDING | |
| U4 | An omitted platform-specific field resolves to its documented default | FR-002 | example | PENDING | |
| U5 | `copyWith` changes only the named field | FR-010 | example | DONE | `test/domain/entities/web_view_settings/web_view_settings_invariants_test.dart::copyWith changes only the named field` |
| U6 | Equality is structural, including the origin list | FR-010 | example | DONE | `test/domain/entities/web_view_settings/web_view_settings_invariants_test.dart::equality is structural, including the origin list` |
| U7 | A numeric value below the minimum is rejected naming the field and the minimum | FR-008 | example | PENDING | |
| U8 | A numeric value above the maximum is rejected naming the field and the maximum | FR-008 | example | PENDING | |
| U9 | A numeric value exactly at the minimum and at the maximum is accepted | FR-008 | example | PENDING | |
| U10 | An unknown enum value is rejected naming the field | FR-008 | example | PENDING | |
| U11 | Two invalid fields produce one error naming both | FR-008 | example | PENDING | |
| U12 | Conflicting settings resolve by documented precedence and the conflict is reported | FR-014 | example | PENDING | |
| U13 | A profile carrying ordered lists preserves their order through serialization | FR-010 | example | PENDING | |

### `lib/src/data/platforms/macos/settings_macos_matrix.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U14 | Every settings field appears exactly once in the macOS classification table | FR-013 | example | PENDING | |
| U15 | A runtime-classified field is applied and appears in `applied` | FR-005 | example | PENDING | |
| U16 | A creation-only field requested at runtime appears in `immutable`, not `applied` | FR-006 | example | PENDING | |
| U17 | An unsupported field appears with a reason, not in `applied` | FR-004 | example | PENDING | |
| U18 | A field missing from the table is a typed classification failure, never a silent drop | FR-012 | example | PENDING | |

### `lib/src/domain/entities/settings_report/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U19 | The report's applied, immutable and unsupported sets are disjoint and cover every requested field | FR-012 | contract | PENDING | |
| U20 | A native report naming an unknown field becomes a typed platform failure | INV-1 | example | PENDING | |

### `lib/src/data/platforms/host_webview_adapter.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U21 | `createView` applies the profile and exposes its report | FR-003 | example | PENDING | |
| U22 | A runtime apply sends only the fields whose values changed | FR-005 | example | PENDING | |
| U23 | A runtime apply of an unchanged profile sends nothing and reports every field unchanged | FR-005 | example | PENDING | |
| U24 | A runtime apply merges the applied values into the effective settings | FR-007 | example | PENDING | |
| U25 | A runtime apply containing a creation-only field succeeds and reports it immutable | FR-006 | example | PENDING | |
| U26 | A runtime apply during a pending load leaves the load running | SC-005 | example | PENDING | |
| U27 | Applying on a disposed view returns `webview.disposed` with no host call | FR-009 | example | PENDING | |
| U28 | Reading effective settings after creation returns the profile and its report | FR-007 | example | PENDING | |
| U29 | Reading effective settings after a runtime change reflects the new value | FR-007 | example | PENDING | |
| U30 | Reading effective settings on a disposed view returns `webview.disposed` | FR-009 | example | PENDING | |
| U31 | A host failure surfaces typed with its original code | INV-1 | example | PENDING | |

### `lib/src/data/platforms/channel/method_channel_webview_content_host.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U32 | `applySettings` sends op `applySettings` with the view id and only the changed settings | FR-005 | example | PENDING | |
| U33 | `applySettings` decodes applied, immutable and unsupported into the report | FR-004 | example | PENDING | |
| U34 | `readEffectiveSettings` sends its op and decodes the reply | FR-007 | example | PENDING | |
| U35 | A malformed settings reply becomes a typed failure | INV-1 | example | PENDING | |

## Invariants and edge cases still to place

- **INV-1**: Raw platform exceptions never escape an adapter; every failure is a typed `AppFailure` with a stable code and the original cause (constitution V).
- Two settings that conflict resolve by documented precedence (covered by U12).
- Very large payloads have a documented size limit (no requirement in this spec; dropped).
- Swift-native appliers have no Dart test runner in the profile; they are validated by the example build and quickstart, and their Dart-side classification is proven by U14-U18.

## Out of scope

- Media capture, authentication and download behavior gated by settings: specs 006-008.
- Android, iOS and Web settings mapping: spec 013.
- Persisting settings across app launches: the app owns persistence.
- Browser (`InAppBrowserSettings`) parity: spec 009.
- Property-based testing: no property library in the profile; invariants are sampled at boundaries.
- Mutation testing: no mutation tool in the profile; the audit uses deliberate mutants.

## Verification commands

- Single test: `flutter test --plain-name "{name}" --concurrency=2`
- Single file: `flutter test {file} --concurrency=2`
- Full suite: `flutter test --concurrency=2`
- Coverage: `flutter test --coverage --concurrency=2`
- Acceptance (device, not in the headless loop): `cd example && flutter test integration_test/{file} -d <device>`
