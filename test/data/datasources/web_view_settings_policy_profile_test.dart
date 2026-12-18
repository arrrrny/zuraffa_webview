import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/data/datasources/web_view_settings_catalog.dart';
import 'package:zuraffa_webview/src/data/datasources/web_view_settings_policy.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings_profile/web_view_settings_profile.dart';

void main() {
  const policy = WebViewSettingsPolicy();
  const platform = 'macos';

  Map<String, Object?> decode(String json) =>
      (jsonDecode(json) as Map).cast<String, Object?>();

  /// A value of the descriptor's kind that differs from its default.
  Object? alternate(SettingDescriptor field) {
    final value = switch (field.kind) {
      SettingKind.boolean => !(field.defaultValue as bool? ?? false),
      SettingKind.integer => ((field.minimum as int?) ?? 0) + 1,
      SettingKind.decimal => 2.0,
      SettingKind.text =>
        field.allowedValues.isEmpty
            ? 'alt'
            : field.allowedValues.firstWhere(
                (value) => value != field.defaultValue,
                orElse: () => field.allowedValues.last,
              ),
      SettingKind.stringList =>
        field.allowedValues.isEmpty
            ? <String>['https://a.test']
            : <String>[
                field.allowedValues.firstWhere(
                  (value) => !((field.defaultValue as List?) ?? const [])
                      .contains(value),
                  orElse: () => field.allowedValues.first,
                ),
              ],
      SettingKind.numberList => <double>[1.0],
    };
    if (field.name == 'minimumZoomScale') return 0.5;
    return value;
  }

  /// Values that avoid every precedence conflict.
  Map<String, Object?> sampleAll() => <String, Object?>{
    for (final field in WebViewSettingsCatalog.fields)
      field.name: field.name == 'mixedContentMode'
          ? 'alwaysAllow'
          : field.name == 'incognito'
          ? false
          : field.name == 'limitsNavigationsToAppBoundDomains'
          ? false
          : field.name == 'cacheEnabled'
          ? true
          : field.name == 'javaScriptEnabled'
          ? true
          : alternate(field) ?? field.defaultValue,
  };

  group('WebViewSettingsPolicy plan (FR-003..FR-007, FR-012)', () {
    test('creation classifies every supplied setting exactly once', () {
      final plan = policy.plan(jsonEncode(sampleAll()), platform: platform);

      expect(plan.isOk, isTrue, reason: '${plan.errorOrNull}');
      final result = plan.valueOrNull!;
      expect(result.conflicts, isEmpty);
      expect(result.ignored, isEmpty);
      for (final field in WebViewSettingsCatalog.fields) {
        final buckets = <String>[
          if (result.applied.contains(field.name)) 'applied',
          if (result.unsupported.contains(field.name)) 'unsupported',
          if (result.ignored.contains(field.name)) 'ignored',
        ];
        expect(buckets, hasLength(1), reason: '${field.name}: $buckets');
        if (field.support == SettingSupport.honored) {
          expect(buckets, <String>['applied'], reason: field.name);
        } else {
          expect(buckets, <String>['unsupported'], reason: field.name);
        }
      }
      expect(
        result.applied.toSet(),
        WebViewSettingsCatalog.macosAppliedSettings,
      );
      expect(
        result.unsupported.toSet(),
        WebViewSettingsCatalog.names.toSet().difference(
          WebViewSettingsCatalog.macosAppliedSettings,
        ),
      );
    });

    test('the creation payload carries the honored defaults', () {
      final plan = policy.plan(
        '{"javaScriptEnabled":true}',
        platform: platform,
      );

      final result = plan.valueOrNull!;
      expect(result.applied, contains('javaScriptEnabled'));
      expect(
        result.appliedSettings['mediaPlaybackRequiresUserGesture'],
        isTrue,
      );
      expect(result.appliedSettings['userAgent'], isNull);
      expect(result.unsupported, isEmpty);
    });

    test('runtime changes are split by mutability', () {
      final created = policy
          .plan('{"mixedContentMode":"alwaysAllow"}', platform: platform)
          .valueOrNull!;

      for (final field in WebViewSettingsCatalog.fields) {
        final value = alternate(field);
        if (jsonEncode(created.effective[field.name]) == jsonEncode(value)) {
          continue;
        }
        final settings = field.name == 'bridgeEnabled'
            ? <String, Object?>{
                'bridgeEnabled': value,
                'bridgeAllowedOrigins': <String>['https://a.test'],
              }
            : <String, Object?>{field.name: value};
        final plan = policy.plan(
          jsonEncode(settings),
          platform: platform,
          previousJson: created.effectiveJson,
        );

        expect(plan.isOk, isTrue, reason: '${field.name}: ${plan.errorOrNull}');
        final result = plan.valueOrNull!;
        if (field.support == SettingSupport.unsupported) {
          expect(result.unsupported, contains(field.name), reason: field.name);
        } else if (field.mutability == SettingMutability.creationOnly) {
          expect(result.ignored, contains(field.name), reason: field.name);
          expect(
            result.appliedSettings.containsKey(field.name),
            isFalse,
            reason: field.name,
          );
        } else {
          expect(result.applied, contains(field.name), reason: field.name);
          expect(
            result.appliedSettings.containsKey(field.name),
            isTrue,
            reason: field.name,
          );
        }
      }
    });

    test('another platform is not filtered by the macOS matrix', () {
      final plan = policy
          .plan('{"builtInZoomControls":true}', platform: 'android')
          .valueOrNull!;

      expect(plan.unsupported, isEmpty);
      expect(plan.applied, contains('builtInZoomControls'));
      expect(plan.appliedSettings['builtInZoomControls'], isTrue);
    });

    test(
      'another platform receives a setting the macOS matrix cannot honor',
      () {
        final name = WebViewSettingsCatalog.names.firstWhere(
          (name) => !WebViewSettingsCatalog.macosAppliedSettings.contains(name),
        );
        final payload = jsonEncode(<String, Object?>{
          name: WebViewSettingsCatalog.byName[name]!.defaultValue,
        });

        final plan = policy.plan(payload, platform: 'android').valueOrNull!;

        expect(plan.unsupported, isEmpty);
        expect(plan.applied, contains(name));
      },
    );

    test('another platform receives the matrix-unsupported defaults too', () {
      final name = WebViewSettingsCatalog.names.firstWhere(
        (name) =>
            !WebViewSettingsCatalog.macosAppliedSettings.contains(name) &&
            WebViewSettingsCatalog.byName[name]!.defaultValue != null,
      );
      final field = WebViewSettingsCatalog.byName[name]!;

      final plan = policy.plan('{}', platform: 'android').valueOrNull!;

      expect(plan.appliedSettings.containsKey(name), isTrue, reason: name);
      expect(plan.appliedSettings[name], field.defaultValue, reason: name);
    });

    test('another platform receives runtime changes the macOS host cannot', () {
      final created = policy.plan('{}', platform: 'android').valueOrNull!;
      final updated = policy
          .plan(
            '{"incognito":true}',
            platform: 'android',
            previousJson: created.effectiveJson,
          )
          .valueOrNull!;

      expect(updated.ignored, isEmpty);
      expect(updated.applied, contains('incognito'));
    });

    test('precedence does not rewrite a field this request did not supply', () {
      final created = policy
          .plan(
            '{"mixedContentMode":"alwaysAllow",'
            '"allowUniversalAccessFromFileURLs":true}',
            platform: platform,
          )
          .valueOrNull!;
      expect(created.effective['allowUniversalAccessFromFileURLs'], isTrue);

      final updated = policy
          .plan(
            '{"mixedContentMode":"neverAllow"}',
            platform: platform,
            previousJson: created.effectiveJson,
          )
          .valueOrNull!;

      expect(
        updated.conflicts,
        contains(
          'allowUniversalAccessFromFileURLs overridden by mixedContentMode',
        ),
      );
      expect(updated.effective['allowUniversalAccessFromFileURLs'], isTrue);
      expect(
        updated.ignored,
        isNot(contains('allowUniversalAccessFromFileURLs')),
      );
    });

    test('precedence still resets a field this request supplied', () {
      final plan = policy
          .plan(
            '{"mixedContentMode":"neverAllow",'
            '"allowUniversalAccessFromFileURLs":true}',
            platform: platform,
          )
          .valueOrNull!;

      expect(plan.effective['allowUniversalAccessFromFileURLs'], isFalse);
      expect(plan.ignored, contains('allowUniversalAccessFromFileURLs'));
    });

    test('a runtime change merges onto the previous profile', () {
      final created = policy
          .plan('{"userAgent":"Agent/1"}', platform: platform)
          .valueOrNull!;

      final updated = policy
          .plan(
            '{"pageZoom":2.0}',
            platform: platform,
            previousJson: created.effectiveJson,
          )
          .valueOrNull!;

      expect(updated.effective['userAgent'], 'Agent/1');
      expect(updated.effective['pageZoom'], 2.0);
      expect(updated.applied, <String>['pageZoom']);
    });

    test('an unchanged setting is not requested again', () {
      final created = policy
          .plan('{"mixedContentMode":"alwaysAllow"}', platform: platform)
          .valueOrNull!;

      final noop = policy
          .plan(
            '{"pageZoom":1.0}',
            platform: platform,
            previousJson: created.effectiveJson,
          )
          .valueOrNull!;

      expect(noop.applied, isEmpty);
      expect(noop.appliedSettings, isEmpty);
    });

    test('an unknown setting is reported but still forwarded', () {
      final plan = policy
          .plan('{"futureSetting":42}', platform: platform)
          .valueOrNull!;

      expect(plan.unsupported, contains('futureSetting'));
      expect(plan.appliedSettings['futureSetting'], 42);
    });

    test('precedence is applied and reported for every conflict rule', () {
      final cases = <String, Map<String, Object?>>{
        'bridgeEnabled overridden by javaScriptEnabled': <String, Object?>{
          'javaScriptEnabled': false,
          'bridgeEnabled': true,
          'bridgeAllowedOrigins': <String>['https://a.test'],
        },
        'javaScriptCanOpenWindowsAutomatically overridden by javaScriptEnabled':
            <String, Object?>{
              'javaScriptEnabled': false,
              'javaScriptCanOpenWindowsAutomatically': true,
            },
        'allowUniversalAccessFromFileURLs overridden by mixedContentMode':
            <String, Object?>{
              'mixedContentMode': 'neverAllow',
              'allowUniversalAccessFromFileURLs': true,
            },
        'allowFileAccessFromFileURLs overridden by mixedContentMode':
            <String, Object?>{
              'mixedContentMode': 'neverAllow',
              'allowFileAccessFromFileURLs': true,
            },
        'persistentStoreIdentifier overridden by incognito': <String, Object?>{
          'incognito': true,
          'persistentStoreIdentifier': 'store',
        },
        'cacheMode overridden by cacheEnabled': <String, Object?>{
          'cacheEnabled': false,
          'cacheMode': 'LOAD_NO_CACHE',
        },
        'allowingReadAccessTo overridden by limitsNavigationsToAppBoundDomains':
            <String, Object?>{
              'limitsNavigationsToAppBoundDomains': true,
              'allowingReadAccessTo': 'file:///tmp',
            },
      };

      for (final entry in cases.entries) {
        final plan = policy
            .plan(jsonEncode(entry.value), platform: platform)
            .valueOrNull!;
        expect(plan.conflicts, contains(entry.key));
        final loser = entry.key.split(' ').first;
        // The loser lands in exactly one bucket: an unsupported setting stays
        // unsupported, everything else is reported ignored.
        final buckets = <String>[
          if (plan.unsupported.contains(loser)) 'unsupported',
          if (plan.ignored.contains(loser)) 'ignored',
        ];
        expect(
          buckets,
          plan.unsupported.contains(loser)
              ? <String>['unsupported']
              : <String>['ignored'],
          reason: entry.key,
        );
        expect(plan.appliedSettings.containsKey(loser), isFalse);
        expect(plan.applied, isNot(contains(loser)), reason: entry.key);
      }
    });

    test('a conflict loser without a default leaves the effective profile', () {
      final plan = policy
          .plan(
            '{"incognito":true,"persistentStoreIdentifier":"store"}',
            platform: platform,
          )
          .valueOrNull!;

      expect(
        plan.conflicts,
        contains('persistentStoreIdentifier overridden by incognito'),
      );
      expect(plan.effective.containsKey('persistentStoreIdentifier'), isFalse);
    });

    test('a conflict loser is never classified twice', () {
      final windows = policy
          .plan(
            '{"javaScriptEnabled": false, '
            '"javaScriptCanOpenWindowsAutomatically": true}',
            platform: platform,
            previousJson: '{"javaScriptCanOpenWindowsAutomatically": true}',
          )
          .valueOrNull!;
      expect(
        windows.ignored.where(
          (name) => name == 'javaScriptCanOpenWindowsAutomatically',
        ),
        hasLength(1),
      );

      final bridge = policy
          .plan(
            '{"javaScriptEnabled": false, "bridgeEnabled": true, '
            '"bridgeAllowedOrigins": ["https://a.test"]}',
            platform: platform,
            previousJson:
                '{"bridgeEnabled": true, '
                '"bridgeAllowedOrigins": ["https://a.test"]}',
          )
          .valueOrNull!;
      // `bridgeEnabled` is a creation-only macOS setting read by `createView`,
      // so on an update it is ignored (never unsupported), exactly once even
      // though it also loses its conflict with `javaScriptEnabled`.
      expect(bridge.unsupported, isNot(contains('bridgeEnabled')));
      expect(
        bridge.ignored.where((name) => name == 'bridgeEnabled'),
        hasLength(1),
      );
    });

    test('the effective profile is exposed for readback', () {
      final plan = policy
          .plan(
            '{"userAgent":"Agent/2","builtInZoomControls":true}',
            platform: platform,
          )
          .valueOrNull!;

      expect(decode(plan.effectiveJson)['userAgent'], 'Agent/2');
      final report = plan.toReport();
      expect(report.platform, platform);
      expect(report.applied, contains('userAgent'));
      expect(report.unsupported, contains('builtInZoomControls'));
      expect(report.effectiveJson, plan.effectiveJson);
    });
  });

  group('WebViewSettingsPolicy validation (FR-008, FR-009)', () {
    test('a value outside its range names the field and the range', () {
      final failure = policy
          .plan('{"pageZoom":50}', platform: platform)
          .errorOrNull!;

      expect(failure.code, 'webview.invalidRequest');
      expect(failure.message, contains('pageZoom'));
      expect(failure.message, contains('10.0'));
    });

    test('an unknown enumeration names the field', () {
      final failure = policy
          .plan('{"mixedContentMode":"sometimes"}', platform: platform)
          .errorOrNull!;

      expect(failure.code, 'webview.invalidRequest');
      expect(failure.message, contains('mixedContentMode'));
    });

    test('a wrongly typed value names the field', () {
      final failure = policy
          .plan('{"javaScriptEnabled":"yes"}', platform: platform)
          .errorOrNull!;

      expect(failure.message, contains('javaScriptEnabled'));
      expect(failure.message, contains('boolean'));
    });

    test('the zoom scales must not cross', () {
      final failure = policy
          .plan(
            '{"maximumZoomScale":1.0,"minimumZoomScale":2.0}',
            platform: platform,
          )
          .errorOrNull!;

      expect(failure.message, contains('maximumZoomScale'));
      expect(failure.message, contains('minimumZoomScale'));
    });

    test('the bridge needs at least one allowed origin', () {
      expect(
        policy
            .plan('{"bridgeEnabled":true}', platform: platform)
            .errorOrNull
            ?.code,
        'webview.invalidRequest',
      );
      expect(
        policy
            .plan(
              '{"bridgeEnabled":true,"bridgeAllowedOrigins":["https://a.test"]}',
              platform: platform,
            )
            .isOk,
        isTrue,
      );
    });

    test('an invalid previous profile is refused', () {
      final failure = policy
          .plan(
            '{"pageZoom":2.0}',
            platform: platform,
            previousJson: 'not json',
          )
          .errorOrNull!;

      expect(failure.code, 'webview.invalidRequest');
    });

    test('a non-object payload is refused', () {
      expect(
        policy.plan('not json', platform: platform).errorOrNull?.code,
        'webview.invalidRequest',
      );
      expect(
        policy.plan('[]', platform: platform).errorOrNull?.code,
        'webview.invalidRequest',
      );
    });
  });

  group('WebViewSettingsPolicy profile (FR-010, SC-003)', () {
    test('the full profile round-trips through the wire with no loss', () {
      final profile = policy.profile(jsonEncode(sampleAll())).valueOrNull!;

      final decoded = WebViewSettingsProfile.fromWire(
        profile.toWire(),
        mode: ZorphyWireMode.strict,
      ).getOrThrow();

      expect(decoded, equals(profile));
      final wire = profile.toWire();
      // The persisted envelope carries its schema version beside the fields.
      expect(
        wire.remove('schemaVersion'),
        WebViewSettingsProfile.descriptor.schemaVersion,
      );
      expect(
        wire.length,
        sampleAll().values.where((value) => value != null).length,
      );
    });

    test('resolveProfile fills every documented default', () {
      final resolved = decode(policy.resolveProfile('{}').valueOrNull!);

      expect(resolved.containsKey('userAgent'), isFalse);
      expect(resolved['javaScriptEnabled'], isTrue);
      expect(resolved['pageZoom'], 1.0);
      expect(
        resolved.length,
        WebViewSettingsCatalog.defaults.values
            .where((value) => value != null)
            .length,
      );
    });

    test('an invalid profile is refused before it reaches a host', () {
      expect(
        policy.resolveProfile('{"pageZoom":-1}').errorOrNull?.code,
        'webview.invalidRequest',
      );
    });

    test(
      'a map the profile decoder rejects is a typed failure, not a throw',
      () {
        final failure = policy.profile('{"schemaVersion": 3}').errorOrNull!;

        expect(failure.code, 'webview.invalidRequest');
        expect(failure.message, contains('schemaVersion'));
      },
    );
  });
}
