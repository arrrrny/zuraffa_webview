// Navigation, viewport and scrolling descriptors.
//
// Split out of the shared settings catalog; the descriptor model and the
// macOS support matrix live in ../web_view_settings_catalog.dart.

import '../web_view_settings_catalog.dart';

/// Navigation, viewport and scrolling descriptors.
abstract final class SettingsCatalogNavigation {
  /// The descriptors, in the order they were declared in the unified
  /// catalog before the split.
  static const List<SettingDescriptor> descriptors = <SettingDescriptor>[
    SettingDescriptor(
      name: 'useShouldOverrideUrlLoading',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'useOnLoadResource',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'useOnDownloadStart',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'userAgent',
      kind: SettingKind.text,
      group: 'userAgent',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'applicationNameForUserAgent',
      kind: SettingKind.text,
      group: 'userAgent',
      defaultValue: '',
    ),
    SettingDescriptor(
      name: 'verticalScrollBarEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'horizontalScrollBarEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'disableVerticalScroll',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'disableHorizontalScroll',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'supportZoom',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'builtInZoomControls',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'displayZoomControls',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'useWideViewPort',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'loadWithOverviewMode',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'initialScale',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
      minimum: 0,
      maximum: 100,
    ),
    SettingDescriptor(
      name: 'supportMultipleWindows',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'regexToCancelOverrideUrlLoading',
      kind: SettingKind.text,
      group: 'contentBlockers',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'overScrollMode',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: 'ALWAYS',
      allowedValues: <String>['ALWAYS', 'IF_CONTENT_SCROLLS', 'NEVER'],
    ),
    SettingDescriptor(
      name: 'scrollBarStyle',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: null,
      allowedValues: <String>[
        'INSIDE_OVERLAY',
        'INSIDE_INSET',
        'OUTSIDE_OVERLAY',
        'OUTSIDE_INSET',
      ],
    ),
    SettingDescriptor(
      name: 'verticalScrollbarPosition',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: null,
      allowedValues: <String>[
        'POSITION_UNSPECIFIED',
        'POSITION_LEFT',
        'POSITION_RIGHT',
      ],
    ),
    SettingDescriptor(
      name: 'scrollBarDefaultDelayBeforeFade',
      kind: SettingKind.integer,
      group: 'scrolling',
      defaultValue: 0,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'scrollbarFadingEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'scrollBarFadeDuration',
      kind: SettingKind.integer,
      group: 'scrolling',
      defaultValue: 0,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'verticalScrollbarThumbColor',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
    ),
    SettingDescriptor(
      name: 'verticalScrollbarTrackColor',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
    ),
    SettingDescriptor(
      name: 'horizontalScrollbarThumbColor',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
    ),
    SettingDescriptor(
      name: 'horizontalScrollbarTrackColor',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
    ),
    SettingDescriptor(
      name: 'disallowOverScroll',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'enableViewportScale',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'allowsBackForwardNavigationGestures',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'ignoresViewportScaleLimits',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'automaticallyAdjustsScrollIndicatorInsets',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'decelerationRate',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: 'NORMAL',
      allowedValues: <String>['NORMAL', 'FAST'],
    ),
    SettingDescriptor(
      name: 'alwaysBounceVertical',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'alwaysBounceHorizontal',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'bouncesHorizontally',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'bouncesVertically',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'scrollsToTop',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'isPagingEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'contentInsetAdjustmentBehavior',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: 'NEVER',
      allowedValues: <String>[
        'AUTOMATIC',
        'SCROLLABLE_AXES',
        'NEVER',
        'ALWAYS',
      ],
    ),
    SettingDescriptor(
      name: 'isDirectionalLockEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'useOnNavigationResponse',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'minimumViewportInset',
      kind: SettingKind.numberList,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'maximumViewportInset',
      kind: SettingKind.numberList,
      group: 'platform',
      defaultValue: null,
    ),
  ];
}
