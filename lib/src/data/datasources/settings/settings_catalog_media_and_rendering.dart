// Media playback, typography, Dark Mode and compositing descriptors.
//
// Split out of the shared settings catalog; the descriptor model and the
// macOS support matrix live in ../web_view_settings_catalog.dart.

import '../web_view_settings_catalog.dart';

/// Media playback, typography, Dark Mode and compositing descriptors.
abstract final class SettingsCatalogMediaAndRendering {
  /// The descriptors, in the order they were declared in the unified
  /// catalog before the split.
  static const List<SettingDescriptor> descriptors = <SettingDescriptor>[
    SettingDescriptor(
      name: 'mediaPlaybackRequiresUserGesture',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'minimumFontSize',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'preferredContentMode',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: 'RECOMMENDED',
      allowedValues: <String>['RECOMMENDED', 'MOBILE', 'DESKTOP'],
    ),
    SettingDescriptor(
      name: 'transparentBackground',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'disableContextMenu',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'cursiveFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'defaultFixedFontSize',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 16,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'defaultFontSize',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 16,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'defaultTextEncodingName',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'fantasyFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'fixedFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'forceDark',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: null,
      allowedValues: <String>['AUTO', 'FORCE_DARK_ON', 'FORCE_DARK_OFF'],
    ),
    SettingDescriptor(
      name: 'forceDarkStrategy',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: null,
      allowedValues: <String>[
        'WEB_CONTENT_ONLY',
        'USER_AGENT_DARKENING_ONLY',
        'ALL',
      ],
    ),
    SettingDescriptor(
      name: 'layoutAlgorithm',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
      allowedValues: <String>[
        'NORMAL',
        'SINGLE_COLUMN',
        'NARROW_COLUMNS',
        'TEXT_AUTOSIZING',
      ],
    ),
    SettingDescriptor(
      name: 'loadsImagesAutomatically',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'minimumLogicalFontSize',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 8,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'offscreenPreRaster',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'sansSerifFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'serifFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'standardFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'algorithmicDarkeningAllowed',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'defaultVideoPoster',
      kind: SettingKind.text,
      group: 'media',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'suppressesIncrementalRendering',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'allowsAirPlayForMediaPlayback',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'allowsInlineMediaPlayback',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'allowsPictureInPictureMediaPlayback',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'selectionGranularity',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: 'DYNAMIC',
      allowedValues: <String>['DYNAMIC', 'CHARACTER'],
    ),
    SettingDescriptor(
      name: 'accessibilityIgnoresInvertColors',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'maximumZoomScale',
      kind: SettingKind.decimal,
      group: 'scrolling',
      defaultValue: 1.0,
      minimum: 0.0,
    ),
    SettingDescriptor(
      name: 'minimumZoomScale',
      kind: SettingKind.decimal,
      group: 'scrolling',
      defaultValue: 1.0,
      minimum: 0.0,
    ),
    SettingDescriptor(
      name: 'mediaType',
      kind: SettingKind.text,
      group: 'media',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'pageZoom',
      kind: SettingKind.decimal,
      group: 'scrolling',
      defaultValue: 1.0,
      minimum: 0.1,
      maximum: 10.0,
    ),
    SettingDescriptor(
      name: 'disableLongPressContextMenuOnLinks',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'underPageBackgroundColor',
      kind: SettingKind.integer,
      group: 'appearance',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'isTextInteractionEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'isElementFullscreenEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: true,
      // WKPreferences.isElementFullscreenEnabled exists from these versions
      // on; the hosts guard it with #available.
      darwinMinimumOs: 'macOS 12.3 / iOS 15.4',
    ),
    SettingDescriptor(
      name: 'shouldPrintBackgrounds',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'allowBackgroundAudioPlaying',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'backgroundColor',
      kind: SettingKind.integer,
      group: 'appearance',
      defaultValue: 0,
    ),
  ];
}
