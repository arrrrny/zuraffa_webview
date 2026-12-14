# Test List: macOS Settings Parity

Each behavior traces to a functional requirement and to the test that proves
it. Files are relative to the repository root.

| # | Behavior | FR | Test |
| --- | --- | --- | --- |
| U01 | The profile represents all 153 shared settings and the 5 subject fields, with unique names | FR-001 | `test/data/datasources/web_view_settings_catalog_test.dart` — represents the shared model plus the legacy subject fields |
| U02 | Every setting has a documented default that passes its own validation | FR-002 | same — every setting carries a documented default that validates |
| U03 | The generated profile entity has a lens for every catalog field | FR-001, FR-010 | same — the profile entity represents every catalog field |
| U04 | The default profile round-trips through the wire with zero loss | FR-010, SC-003 | same — the default profile round-trips through the wire with no loss |
| U05 | Every concern group is populated | FR-001 | same — every concern group is populated |
| U06 | macOS support and mutability are consistent (`mutableOnMacos`) | FR-013 | same — macOS support and mutability stay consistent per setting |
| U07 | Each value kind rejects the wrong shape | FR-008 | same — every kind rejects the wrong shape |
| U08 | Numeric bounds name the bound | FR-008 | same — numeric bounds are reported with the bound |
| U09 | Closed enumerations reject unknown names, including list elements | FR-008 | same — closed enumerations reject unknown names |
| U10 | A supplied payload is classified exactly once at creation: honored → applied, else unsupported | FR-003, FR-004, FR-012 | `test/data/datasources/web_view_settings_policy_profile_test.dart` — creation classifies every supplied setting exactly once |
| U11 | Creation sends the honored defaults too | FR-003 | same — the creation payload carries the honored defaults |
| U12 | At runtime, runtime-mutable changes are applied, creation-only ones are ignored, unsupported ones are reported | FR-005, FR-006 | same — runtime changes are split by mutability |
| U13 | A runtime change merges onto the previous profile instead of resetting omitted fields | FR-005 | same — a runtime change merges onto the previous profile |
| U14 | An unchanged setting is not requested again | FR-005 | same — an unchanged setting is not requested again |
| U15 | An unknown setting is reported but still forwarded | FR-012 | same — an unknown setting is reported but still forwarded |
| U16 | Every precedence rule is applied and reported; the loser is not applied | FR-014 | same — precedence is applied and reported for every conflict rule |
| U17 | The effective profile and typed report are exposed for readback | FR-007 | same — the effective profile is exposed for readback |
| U18 | Out-of-range values fail with a typed error naming field and range | FR-008 | same — a value outside its range names the field and the range |
| U19 | Unknown enum values fail with a typed error naming the field | FR-008 | same — an unknown enumeration names the field |
| U20 | Wrongly typed values name the field and expected kind | FR-008 | same — a wrongly typed value names the field |
| U21 | Zoom scales must not cross | FR-008 | same — the zoom scales must not cross |
| U22 | The bridge requires an allowed origin | FR-011 | same — the bridge needs at least one allowed origin |
| U23 | Non-JSON and non-object payloads are refused | FR-008 | same — a non-object payload is refused |
| U24 | A full profile round-trips with no field loss | FR-010, SC-003 | same — the full profile round-trips through the wire with no loss |
| U25 | `resolveProfile` fills every documented default | FR-002 | same — resolveProfile fills every documented default |
| U26 | An invalid profile never reaches a host | FR-008 | same — an invalid profile is refused before it reaches a host |
| A01 | Create reports applied and unsupported settings by name on the live adapter | FR-004, FR-007 | `test/data/platforms/web/web_webview_adapter_test.dart` — create reports applied and unsupported settings by name |
| A02 | A creation-only change at runtime is reported and not sent to the host | FR-006 | same — a creation-only setting changed at runtime is reported, not sent |
| A03 | A settings change does not cancel an in-flight load | FR-005, SC-005 | same — a settings change does not cancel an in-flight load |
| A04 | Operations on a disposed view fail `webview.disposed` | FR-009 | `test/helpers/platform_port_contract.dart` (shared contract) |
