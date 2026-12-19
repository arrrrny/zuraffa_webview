// JavaScript engine, platform hosts, bridge, capture and debugging descriptors.
//
// Split out of the shared settings catalog; the descriptor model and the
// macOS support matrix live in ../web_view_settings_catalog.dart.

import '../web_view_settings_catalog.dart';

/// JavaScript engine, platform hosts, bridge, capture and debugging descriptors.
abstract final class SettingsCatalogPlatformAndBridge {
  /// The descriptors, in the order they were declared in the unified
  /// catalog before the split.
  static const List<SettingDescriptor> descriptors = <SettingDescriptor>[
    SettingDescriptor(
      name: 'javaScriptEnabled',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
      dominatesWhen: false,
    ),
    SettingDescriptor(
      name: 'javaScriptCanOpenWindowsAutomatically',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: false,
      overriddenBy: 'javaScriptEnabled',
    ),
    SettingDescriptor(
      name: 'stylusHandwritingEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'disabledActionModeMenuItems',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'geolocationEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'needInitialFocus',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'hardwareAcceleration',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'useHybridComposition',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'useOnRenderProcessGone',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'rendererPriorityPolicy',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'disableDefaultErrorPage',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'allowsLinkPreview',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'dataDetectorTypes',
      kind: SettingKind.stringList,
      group: 'appearance',
      defaultValue: <String>['NONE'],
      allowedValues: <String>[
        'NONE',
        'PHONE_NUMBER',
        'LINK',
        'ADDRESS',
        'CALENDAR_EVENT',
        'TRACKING_NUMBER',
        'LOOKUP_SUGGESTION',
        'ALL',
      ],
    ),
    SettingDescriptor(
      name: 'disableInputAccessoryView',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'isSiteSpecificQuirksModeEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'isFindInteractionEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'isInspectable',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'webViewAssetLoader',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'dismissDialogues',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'consoleLogEnabled',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'insetsForWebContentToIgnore',
      kind: SettingKind.stringList,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'debuggingEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'bridgeEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
      overriddenBy: 'javaScriptEnabled',
    ),
    SettingDescriptor(
      name: 'bridgeAllowedOrigins',
      kind: SettingKind.stringList,
      group: 'platform',
      defaultValue: <String>[],
    ),
    SettingDescriptor(
      name: 'captureEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
  ];
}
