import 'dart:convert';

import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/mixed_content_mode/mixed_content_mode.dart';
import '../../domain/entities/settings_report/settings_report.dart';
import '../../domain/entities/web_view_settings/web_view_settings.dart';
import '../../domain/entities/web_view_settings_profile/web_view_settings_profile.dart';
import 'web_view_settings_catalog.dart';

/// The outcome of planning one settings payload against a platform.
///
/// [applied] settings reach the platform, [unsupported] ones cannot be honored
/// there, [ignored] ones are creation-only settings changed on a live view, and
/// [conflicts] names every request a precedence rule overrode (FR-004,
/// FR-006, FR-014).
final class SettingsPlan {
  const SettingsPlan({
    required this.platform,
    required this.applied,
    required this.unsupported,
    required this.ignored,
    required this.conflicts,
    required this.appliedSettings,
    required this.effectiveJson,
    required this.effective,
  });

  /// The platform the plan was computed for.
  final String platform;

  /// Requested settings the platform accepts.
  final List<String> applied;

  /// Requested settings the platform cannot honor.
  final List<String> unsupported;

  /// Creation-only settings changed on a live view.
  final List<String> ignored;

  /// One line per precedence conflict, naming the loser and the winner.
  final List<String> conflicts;

  /// The values to hand the platform, by wire name.
  final Map<String, Object?> appliedSettings;

  /// The full effective profile after defaults and precedence, as JSON.
  final String effectiveJson;

  /// The full effective profile after defaults and precedence.
  final Map<String, Object?> effective;

  /// The typed report exposed on the returned handle (FR-007).
  SettingsReport toReport() => SettingsReport.fromTrusted(
    platform: platform,
    applied: applied,
    unsupported: unsupported,
    ignored: ignored,
    conflicts: conflicts,
    effectiveJson: effectiveJson,
  );
}

/// One precedence rule: when [when] holds on the effective profile, [loser]'s
/// request is reported and not applied.
final class _Precedence {
  const _Precedence(this.winner, this.loser, this.when);

  final String winner;
  final String loser;
  final bool Function(Map<String, Object?> values) when;
}

/// Every precedence rule, derived from the catalog's [SettingDescriptor]
/// metadata: a loser declares [SettingDescriptor.overriddenBy], and the
/// winner declares the [SettingDescriptor.dominatesWhen] value that triggers
/// the override.
List<_Precedence> _precedences() => <_Precedence>[
  for (final loser in WebViewSettingsCatalog.fields)
    if (loser.overriddenBy case final winner?)
      _Precedence(winner, loser.name, _overrides(winner, loser)),
];

/// The condition under which [winner] overrides [loser]: the winner carries
/// its dominating value and the loser is off its documented default.
bool Function(Map<String, Object?> values) _overrides(
  String winner,
  SettingDescriptor loser,
) {
  final descriptor = WebViewSettingsCatalog.byName[winner]!;
  return (values) =>
      jsonEncode(values[winner]) == jsonEncode(descriptor.dominatesWhen) &&
      jsonEncode(values[loser.name]) != jsonEncode(loser.defaultValue);
}

/// Resolves and validates the settings payload a view is created or updated
/// with.
///
/// The wire payload is a JSON object of setting names to values; this policy
/// fills the documented defaults for anything omitted, validates every
/// supplied value against its descriptor, applies the documented precedence,
/// and splits the request into what a platform applies, cannot honor, or must
/// ignore (FR-001..FR-014). The defaults are the ones the native hosts apply
/// when a key is absent, made explicit so every host receives the same
/// resolved value.
final class WebViewSettingsPolicy {
  const WebViewSettingsPolicy();

  /// The documented defaults of the legacy 11-field model.
  static const Map<String, Object?> defaults = <String, Object?>{
    'javaScriptEnabled': true,
    'domStorageEnabled': true,
    'bridgeEnabled': false,
    'captureEnabled': false,
    'debuggingEnabled': false,
    'mixedContentMode': 'neverAllow',
  };

  /// Resolves [settingsJson] for the legacy 11-field surface, or a typed
  /// `webview.invalidRequest` failure.
  Result<String, AppFailure> resolve(String settingsJson) {
    final decoded = _decode(settingsJson);
    if (decoded.isErr) return Result.err(decoded.errorOrNull!);
    final supplied = decoded.valueOrNull!;
    final resolved = <String, Object?>{...defaults, ...supplied};
    final bridgeEnabled = resolved['bridgeEnabled'];
    if (bridgeEnabled is! bool) {
      return Result.err(_invalid('bridgeEnabled', 'must be a boolean'));
    }
    if (bridgeEnabled) {
      final origins = resolved['bridgeAllowedOrigins'];
      if (origins is! List || origins.isEmpty) {
        return Result.err(
          _invalid(
            'bridgeAllowedOrigins',
            'bridgeEnabled requires at least one allowed origin',
          ),
        );
      }
    }
    return Result.ok(jsonEncode(resolved));
  }

  /// Resolves [settingsJson] into the full typed profile (FR-010).
  Result<WebViewSettingsProfile, AppFailure> profile(String settingsJson) {
    final effective = _effective(settingsJson);
    if (effective.isErr) return Result.err(effective.errorOrNull!);
    return WebViewSettingsProfile.fromWire(
      effective.valueOrNull!.values,
      mode: ZorphyWireMode.tolerant,
    ).fold<Result<WebViewSettingsProfile, AppFailure>>(
      Result.ok,
      (error) => Result.err(
        _invalid(
          'settingsJson',
          'does not match the settings profile '
              '(${error.violations.length} violation(s): '
              '${error.violations.map((violation) => violation.path).join(', ')})',
        ),
      ),
    );
  }

  /// Resolves [settingsJson] into the full effective profile as JSON.
  Result<String, AppFailure> resolveProfile(String settingsJson) {
    final effective = _effective(settingsJson);
    if (effective.isErr) return Result.err(effective.errorOrNull!);
    return Result.ok(jsonEncode(effective.valueOrNull!.values));
  }

  /// Plans [settingsJson] for [platform].
  ///
  /// With [previousJson], only fields that differ from the previous profile
  /// are requested, and creation-only settings are reported as ignored
  /// instead of being sent (FR-005, FR-006). Without it, everything explicitly
  /// supplied is a creation request (FR-003, FR-004).
  Result<SettingsPlan, AppFailure> plan(
    String settingsJson, {
    required String platform,
    String? previousJson,
  }) {
    final previous = previousJson == null ? null : _effective(previousJson);
    if (previous != null && previous.isErr) {
      return Result.err(previous.errorOrNull!);
    }
    final effective = _effective(
      settingsJson,
      base: previous?.valueOrNull?.values,
    );
    if (effective.isErr) return Result.err(effective.errorOrNull!);
    final values = effective.valueOrNull!.values;
    final before = previous?.valueOrNull?.values ?? const <String, Object?>{};

    final changedNames = previousJson == null
        ? const <String>{}
        : _changedNames(before, values);
    final requested = <String>{
      for (final name in _suppliedNames(settingsJson))
        if (previousJson == null || changedNames.contains(name)) name,
    };

    // The catalog's support and mutability matrix describes the macOS host
    // only. Every other platform forwards the payload to its own host, so it
    // is never filtered by another platform's limits.
    final hasMatrix = platform == 'macos';
    final applied = <String>[];
    final unsupported = <String>[];
    final ignored = <String>[];
    final appliedSettings = <String, Object?>{};

    for (final name in requested) {
      final descriptor = WebViewSettingsCatalog.byName[name];
      final value = values[name];
      if (descriptor == null) {
        // Unknown to this catalog: reported, but still handed to the host so a
        // newer host can honor it (FR-012 - never dropped).
        unsupported.add(name);
        if (value != null) appliedSettings[name] = value;
        continue;
      }
      if (hasMatrix && descriptor.support == SettingSupport.unsupported) {
        unsupported.add(name);
        continue;
      }
      if (hasMatrix &&
          previousJson != null &&
          descriptor.mutability == SettingMutability.creationOnly) {
        ignored.add(name);
        continue;
      }
      applied.add(name);
      if (value != null) appliedSettings[name] = value;
    }

    // At creation the platform also receives the honored defaults, so the view
    // is configured identically whichever fields the caller supplied.
    if (previousJson == null) {
      for (final descriptor in WebViewSettingsCatalog.fields) {
        if (hasMatrix && descriptor.support != SettingSupport.honored) {
          continue;
        }
        if (!requested.contains(descriptor.name)) {
          final value = values[descriptor.name];
          if (value != null) appliedSettings[descriptor.name] = value;
        }
      }
    }

    final conflicts = effective.valueOrNull!.conflicts;
    for (final line in conflicts) {
      final loser = line.split(' ').first;
      if (!requested.contains(loser)) continue;
      // The main pass already classified the loser: keep that single bucket
      // (an unsupported setting stays unsupported, an ignored one ignored)
      // instead of listing it twice or in two buckets at once.
      if (unsupported.contains(loser) || ignored.contains(loser)) continue;
      applied.remove(loser);
      appliedSettings.remove(loser);
      ignored.add(loser);
    }

    applied.sort();
    unsupported.sort();
    ignored.sort();

    return Result.ok(
      SettingsPlan(
        platform: platform,
        applied: applied,
        unsupported: unsupported,
        ignored: ignored,
        conflicts: conflicts,
        appliedSettings: appliedSettings,
        effectiveJson: jsonEncode(values),
        effective: values,
      ),
    );
  }

  /// The settings that actually changed between [previousJson] and
  /// [nextJson].
  ///
  /// Both sides are resolved first, so an omitted key equals its default and
  /// an unchanged payload produces an empty diff. An invalid payload produces
  /// an empty diff - the caller validates with [resolve] first (FR-012).
  Map<String, Object?> diff(String previousJson, String nextJson) {
    final previous = _effectiveLenient(previousJson);
    final next = _effectiveLenient(nextJson);
    if (previous == null || next == null) return const <String, Object?>{};
    final changed = _changedNames(previous, next);
    return <String, Object?>{
      for (final entry in next.entries)
        if (changed.contains(entry.key)) entry.key: entry.value,
    };
  }

  /// The names whose resolved value differs between [previous] and [next].
  ///
  /// The legacy 11-field surface is diffed field by field with its real
  /// equality (a list compares by content, a union by its variant). Every
  /// other catalog field keeps its encoded comparison.
  static Set<String> _changedNames(
    Map<String, Object?> previous,
    Map<String, Object?> next,
  ) {
    final changedFields = _changedLegacyNames(
      _legacySettings(previous),
      _legacySettings(next),
    );
    return <String>{
      for (final entry in next.entries)
        if (changedFields.contains(entry.key) ||
            (!WebViewSettingsCatalog.legacyNames.contains(entry.key) &&
                jsonEncode(previous[entry.key]) != jsonEncode(entry.value)))
          entry.key,
    };
  }

  /// [values] as the legacy 11-field [WebViewSettings] model.
  ///
  /// A missing value falls back to the catalog's documented default, so a
  /// partial resolved profile still produces a total value to diff against
  /// and no default is duplicated here.
  static WebViewSettings _legacySettings(Map<String, Object?> values) {
    Object? value(String name) =>
        values[name] ?? WebViewSettingsCatalog.byName[name]!.defaultValue;
    return WebViewSettings.fromTrusted(
      javaScriptEnabled: value('javaScriptEnabled') as bool,
      domStorageEnabled: value('domStorageEnabled') as bool,
      userAgent: value('userAgent') as String?,
      mediaPlaybackRequiresUserGesture:
          value('mediaPlaybackRequiresUserGesture') as bool,
      mixedContentMode: _mixedContentMode(value('mixedContentMode')),
      supportZoom: value('supportZoom') as bool,
      backgroundColor: value('backgroundColor') as int,
      debuggingEnabled: value('debuggingEnabled') as bool,
      bridgeEnabled: value('bridgeEnabled') as bool,
      bridgeAllowedOrigins:
          (value('bridgeAllowedOrigins') as List?)?.cast<String>() ??
          const <String>[],
      captureEnabled: value('captureEnabled') as bool,
    );
  }

  /// The legacy 11-field names whose value differs between [previous] and
  /// [next].
  ///
  /// Each field is compared with its real equality rather than its encoded
  /// form: a collection compares by content and a union by its variant (see
  /// [_sameValue]).
  static Set<String> _changedLegacyNames(
    WebViewSettings previous,
    WebViewSettings next,
  ) {
    final changed = <String>{};
    void check(String name, Object? before, Object? after) {
      if (!_sameValue(before, after)) changed.add(name);
    }

    check(
      'javaScriptEnabled',
      previous.javaScriptEnabled,
      next.javaScriptEnabled,
    );
    check(
      'domStorageEnabled',
      previous.domStorageEnabled,
      next.domStorageEnabled,
    );
    check('userAgent', previous.userAgent, next.userAgent);
    check(
      'mediaPlaybackRequiresUserGesture',
      previous.mediaPlaybackRequiresUserGesture,
      next.mediaPlaybackRequiresUserGesture,
    );
    check('mixedContentMode', previous.mixedContentMode, next.mixedContentMode);
    check('supportZoom', previous.supportZoom, next.supportZoom);
    check('backgroundColor', previous.backgroundColor, next.backgroundColor);
    check('debuggingEnabled', previous.debuggingEnabled, next.debuggingEnabled);
    check('bridgeEnabled', previous.bridgeEnabled, next.bridgeEnabled);
    check(
      'bridgeAllowedOrigins',
      previous.bridgeAllowedOrigins,
      next.bridgeAllowedOrigins,
    );
    check('captureEnabled', previous.captureEnabled, next.captureEnabled);
    return changed;
  }

  /// Structural equality for a legacy field value: a list compares element by
  /// element, everything else by `==`.
  static bool _sameValue(Object? before, Object? after) {
    if (before is List && after is List) {
      if (before.length != after.length) return false;
      for (var index = 0; index < before.length; index++) {
        if (!_sameValue(before[index], after[index])) return false;
      }
      return true;
    }
    return before == after;
  }

  /// The [MixedContentMode] variant named by each catalog wire value.
  static const Map<String, MixedContentMode> _mixedContentModes =
      <String, MixedContentMode>{
        'neverAllow': NeverAllow(),
        'compatibilityMode': CompatibilityMode(),
        'alwaysAllow': AlwaysAllow(),
      };

  /// The [MixedContentMode] variant named by a catalog wire value.
  static MixedContentMode _mixedContentMode(Object? value) {
    final mode = _mixedContentModes[value];
    assert(mode != null, 'no MixedContentMode variant for $value');
    return mode!;
  }

  Map<String, Object?>? _effectiveLenient(String settingsJson) {
    final effective = _effective(settingsJson);
    return effective.isOk ? effective.valueOrNull!.values : null;
  }

  /// The effective profile: documented defaults overlaid with the supplied
  /// values, validated, then precedence applied.
  Result<_Effective, AppFailure> _effective(
    String settingsJson, {
    Map<String, Object?>? base,
  }) {
    final decoded = _decode(settingsJson);
    if (decoded.isErr) return Result.err(decoded.errorOrNull!);
    final supplied = decoded.valueOrNull!;

    for (final entry in supplied.entries) {
      final descriptor = WebViewSettingsCatalog.byName[entry.key];
      if (descriptor == null) continue;
      final error = descriptor.validate(entry.value);
      if (error != null) {
        return Result.err(_invalid(entry.key, error));
      }
    }

    final values = <String, Object?>{
      for (final descriptor in WebViewSettingsCatalog.fields)
        if (descriptor.defaultValue != null)
          descriptor.name: descriptor.defaultValue,
      ...?base,
      ...supplied,
    };

    final maximum = values['maximumZoomScale'];
    final minimum = values['minimumZoomScale'];
    if (maximum is num && minimum is num && maximum < minimum) {
      return Result.err(
        _invalid(
          'maximumZoomScale',
          'must be greater than or equal to minimumZoomScale ($minimum)',
        ),
      );
    }

    final bridge = values['bridgeEnabled'];
    if (bridge == true) {
      final origins = values['bridgeAllowedOrigins'];
      if (origins is! List || origins.isEmpty) {
        return Result.err(
          _invalid(
            'bridgeAllowedOrigins',
            'bridgeEnabled requires at least one allowed origin',
          ),
        );
      }
    }

    final precedences = _precedences();
    final conflicts = <String>[
      for (final rule in precedences)
        if (rule.when(values)) '${rule.loser} overridden by ${rule.winner}',
    ];
    for (final rule in precedences) {
      if (!rule.when(values)) continue;
      // Only a field supplied in this request is rewritten. An unrequested
      // loser keeps its previous value here, because the host still has it:
      // resetting it would make the tracked profile claim a change that was
      // never sent.
      if (!supplied.containsKey(rule.loser)) continue;
      final descriptor = WebViewSettingsCatalog.byName[rule.loser];
      if (descriptor == null || descriptor.defaultValue == null) {
        values.remove(rule.loser);
      } else {
        values[rule.loser] = descriptor.defaultValue;
      }
    }
    return Result.ok(_Effective(values, conflicts));
  }

  Set<String> _suppliedNames(String settingsJson) {
    final decoded = _decode(settingsJson);
    return decoded.isOk ? decoded.valueOrNull!.keys.toSet() : <String>{};
  }

  Result<Map<String, Object?>, AppFailure> _decode(String settingsJson) {
    final Object? decoded;
    try {
      decoded = jsonDecode(settingsJson);
    } on FormatException {
      return Result.err(_invalid('settingsJson', 'is not JSON'));
    }
    if (decoded is! Map) {
      return Result.err(_invalid('settingsJson', 'is not a JSON object'));
    }
    return Result.ok(decoded.cast<String, Object?>());
  }

  AppFailure _invalid(String field, String detail) => AppFailure.unexpected(
    message: field == 'settingsJson'
        ? 'settingsJson $detail'
        : 'invalid setting "$field": $detail',
    code: 'webview.invalidRequest',
  );
}

/// The resolved values together with the precedence conflicts they triggered.
final class _Effective {
  const _Effective(this.values, this.conflicts);

  final Map<String, Object?> values;
  final List<String> conflicts;
}
