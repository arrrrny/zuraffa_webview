import 'package:flutter_test/flutter_test.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/data/datasources/web_view_settings_catalog.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings_profile/web_view_settings_profile.dart';

void main() {
  group('WebViewSettingsCatalog (FR-001, FR-002)', () {
    test('represents the shared model plus the legacy subject fields', () {
      expect(WebViewSettingsCatalog.fields, hasLength(158));
      expect(WebViewSettingsCatalog.names.toSet(), hasLength(158));
      expect(
        WebViewSettingsCatalog.byName.keys,
        containsAll(WebViewSettingsCatalog.legacyNames),
      );
      expect(WebViewSettingsCatalog.legacyNames, hasLength(11));
    });

    test('every setting carries a documented default that validates', () {
      for (final field in WebViewSettingsCatalog.fields) {
        expect(
          field.validate(field.defaultValue),
          isNull,
          reason: '${field.name} default ${field.defaultValue}',
        );
        expect(
          WebViewSettingsCatalog.defaults.containsKey(field.name),
          isTrue,
          reason: field.name,
        );
      }
    });

    test('every concern group is populated', () {
      final groups = WebViewSettingsCatalog.fields.map((f) => f.group).toSet();

      expect(
        groups,
        containsAll(<String>[
          'javascript',
          'media',
          'scrolling',
          'userAgent',
          'fileAccess',
          'iframe',
          'contentBlockers',
          'networkCapture',
          'security',
          'appearance',
          'platform',
        ]),
      );
    });

    test('the profile entity represents every catalog field', () {
      for (final name in WebViewSettingsCatalog.names) {
        expect(
          WebViewSettingsProfile.resolvePath('/$name'),
          isNotNull,
          reason: name,
        );
      }
    });

    test('the default profile is exactly the catalog defaults', () {
      final profile = WebViewSettingsCatalog.defaultProfile;
      // The persisted envelope carries its schema version beside the fields.
      final wire = profile.toWire()..remove('schemaVersion');

      final decoded = WebViewSettingsProfile.fromWire(
        wire,
        mode: ZorphyWireMode.strict,
      ).getOrThrow();

      expect(decoded, equals(profile));
      expect(wire, <String, Object?>{
        for (final entry in WebViewSettingsCatalog.defaults.entries)
          if (entry.value != null) entry.key: entry.value,
      });
    });

    test('macOS support and mutability derive from the host mapping', () {
      final applied = WebViewSettingsCatalog.macosAppliedSettings;
      final runtime = WebViewSettingsCatalog.macosRuntimeSettings;

      expect(
        WebViewSettingsCatalog.macosCreationSettings.intersection(runtime),
        isEmpty,
      );
      expect(applied.difference(WebViewSettingsCatalog.names.toSet()), isEmpty);
      for (final field in WebViewSettingsCatalog.fields) {
        expect(
          field.support,
          applied.contains(field.name)
              ? SettingSupport.honored
              : SettingSupport.unsupported,
          reason: field.name,
        );
        expect(
          field.mutability,
          runtime.contains(field.name)
              ? SettingMutability.runtime
              : SettingMutability.creationOnly,
          reason: field.name,
        );
        expect(
          field.mutableOnMacos,
          field.support == SettingSupport.honored &&
              field.mutability == SettingMutability.runtime,
          reason: field.name,
        );
      }
      // The macOS Swift host reads 15 keys in `configure`, 9 in `applyLive`,
      // `bridgeEnabled`/`webAuthenticationSupport` in `createView`, and the two
      // Dart-enforced settings `bridgeAllowedOrigins`/`captureEnabled` in
      // `createView` (issue 254): keep the mapping pinned so a host edit must
      // update it.
      expect(WebViewSettingsCatalog.macosCreationSettings, hasLength(19));
      expect(runtime, hasLength(9));
      expect(applied, hasLength(28));
    });

    test(
      'the Darwin-refused keys are catalog settings macOS never applies',
      () {
        final refused = WebViewSettingsCatalog.darwinRefusedSettings;

        expect(refused, hasLength(4));
        expect(
          refused.difference(WebViewSettingsCatalog.names.toSet()),
          isEmpty,
        );
        expect(
          refused.intersection(WebViewSettingsCatalog.macosAppliedSettings),
          isEmpty,
        );
      },
    );

    test('every precedence loser names a winner that declares its trigger', () {
      for (final field in WebViewSettingsCatalog.fields) {
        final winner = field.overriddenBy;
        if (winner == null) continue;
        final descriptor = WebViewSettingsCatalog.byName[winner];
        expect(descriptor, isNotNull, reason: field.name);
        expect(descriptor!.dominatesWhen, isNotNull, reason: winner);
      }
    });
  });

  group('SettingDescriptor.validate (FR-008)', () {
    SettingDescriptor descriptor(String name) =>
        WebViewSettingsCatalog.byName[name]!;

    test('no value is always valid', () {
      expect(descriptor('pageZoom').validate(null), isNull);
    });

    test('every kind rejects the wrong shape', () {
      expect(
        descriptor('javaScriptEnabled').validate('yes'),
        'must be a boolean',
      );
      expect(descriptor('minimumFontSize').validate(1.5), 'must be an integer');
      expect(descriptor('pageZoom').validate('1'), 'must be a number');
      expect(descriptor('userAgent').validate(3), 'must be a string');
      expect(
        descriptor('contentBlockers').validate(<Object>[1]),
        'must be a list of strings',
      );
      expect(
        descriptor('minimumViewportInset').validate(<Object>['x']),
        'must be a list of numbers',
      );
    });

    test('numeric bounds are reported with the bound', () {
      expect(descriptor('pageZoom').validate(0.0), 'must be at least 0.1');
      expect(descriptor('pageZoom').validate(11.0), 'must be at most 10.0');
      expect(descriptor('pageZoom').validate(1.5), isNull);
      expect(descriptor('minimumFontSize').validate(-1), 'must be at least 0');
      expect(
        descriptor('minimumViewportInset').validate(<Object>[1.0]),
        isNull,
      );
    });

    test('every closed enumeration keeps exactly its allowed values', () {
      const expected = <String, List<String>>{
        'preferredContentMode': ['RECOMMENDED', 'MOBILE', 'DESKTOP'],
        'mixedContentMode': ['neverAllow', 'alwaysAllow', 'compatibilityMode'],
        'cacheMode': [
          'LOAD_DEFAULT',
          'LOAD_NO_CACHE',
          'LOAD_CACHE_ELSE_NETWORK',
          'LOAD_CACHE_ONLY',
        ],
        'forceDark': ['AUTO', 'FORCE_DARK_ON', 'FORCE_DARK_OFF'],
        'forceDarkStrategy': [
          'WEB_CONTENT_ONLY',
          'USER_AGENT_DARKENING_ONLY',
          'ALL',
        ],
        'layoutAlgorithm': [
          'NORMAL',
          'SINGLE_COLUMN',
          'NARROW_COLUMNS',
          'TEXT_AUTOSIZING',
        ],
        'overScrollMode': ['ALWAYS', 'IF_CONTENT_SCROLLS', 'NEVER'],
        'scrollBarStyle': [
          'INSIDE_OVERLAY',
          'INSIDE_INSET',
          'OUTSIDE_OVERLAY',
          'OUTSIDE_INSET',
        ],
        'verticalScrollbarPosition': [
          'POSITION_UNSPECIFIED',
          'POSITION_LEFT',
          'POSITION_RIGHT',
        ],
        'webAuthenticationSupport': ['NONE', 'FOR_APP', 'FOR_BROWSER'],
        'selectionGranularity': ['DYNAMIC', 'CHARACTER'],
        'dataDetectorTypes': [
          'NONE',
          'PHONE_NUMBER',
          'LINK',
          'ADDRESS',
          'CALENDAR_EVENT',
          'TRACKING_NUMBER',
          'LOOKUP_SUGGESTION',
          'ALL',
        ],
        'decelerationRate': ['NORMAL', 'FAST'],
        'contentInsetAdjustmentBehavior': [
          'AUTOMATIC',
          'SCROLLABLE_AXES',
          'NEVER',
          'ALWAYS',
        ],
        'iframeReferrerPolicy': ['NO_REFERRER', 'ORIGIN', 'UNSAFE_URL'],
        'networkCaptureUrlPatternType': ['WILDCARD', 'REGEXP'],
      };

      for (final entry in expected.entries) {
        final field = WebViewSettingsCatalog.byName[entry.key]!;
        expect(field.allowedValues, entry.value, reason: entry.key);
        for (final value in entry.value) {
          final probe = field.kind == SettingKind.stringList
              ? <String>[value]
              : value;
          expect(field.validate(probe), isNull, reason: '${entry.key} $value');
        }
        final unknown = field.kind == SettingKind.stringList
            ? <String>['__not_allowed__']
            : '__not_allowed__';
        expect(field.validate(unknown), isNotNull, reason: entry.key);
      }
      expect(
        WebViewSettingsCatalog.fields
            .where((field) => field.allowedValues.isNotEmpty)
            .map((field) => field.name)
            .toSet(),
        expected.keys.toSet(),
      );
    });

    test('closed enumerations reject unknown names', () {
      expect(
        descriptor('mixedContentMode').validate('sometimes'),
        contains('neverAllow'),
      );
      expect(descriptor('mixedContentMode').validate('alwaysAllow'), isNull);
      expect(
        descriptor('dataDetectorTypes').validate(<String>['NOPE']),
        contains('NONE'),
      );
      expect(
        descriptor('dataDetectorTypes').validate(<String>['NONE', 'LINK']),
        isNull,
      );
    });
  });
}
