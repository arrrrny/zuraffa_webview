import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/android/android_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/linux/linux_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/web/web_webview_capabilities.dart';
import 'package:zuraffa_webview/src/data/platforms/windows/windows_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';

import '../helpers/platform_parity_doc.dart';
import '../helpers/platform_parity_matrix.dart';

/// Every platform descriptor, in documentation order.
///
/// The descriptor functions are called directly so this file needs no channel
/// binding and no platform host.
Map<String, PlatformCapabilities> platformDescriptors() => {
  'macOS': macosWebViewCapabilities(),
  'iOS': iosWebViewCapabilities(),
  'Android': androidWebViewCapabilities(),
  'Web': webWebViewCapabilities(),
  'Windows': windowsWebViewCapabilities(),
  'Linux': linuxWebViewCapabilities(),
};

void main() {
  test('every descriptor names only port operations, once each', () {
    for (final entry in platformDescriptors().entries) {
      final declared = entry.value.supportedOperations;
      expect(
        declared.toSet().difference(
          portOperations.toSet().union(hostRoutedOperations),
        ),
        isEmpty,
        reason: '${entry.key} declares a name that is not a port operation',
      );
      expect(
        declared.length,
        declared.toSet().length,
        reason: '${entry.key} declares an operation twice',
      );
    }
  });

  test('a descriptor that omits operations records the reason', () {
    for (final entry in platformDescriptors().entries) {
      final declared = entry.value.supportedOperations.toSet();
      final missing = portOperations.where((op) => !declared.contains(op));
      if (missing.isEmpty) continue;
      expect(
        entry.value.notes,
        isNotNull,
        reason: '${entry.key} omits ${missing.toList()} without a notes reason',
      );
      expect(entry.value.notes, isNotEmpty, reason: entry.key);
    }
  });

  test('a platform that can create a view can dispose it', () {
    for (final entry in platformDescriptors().entries) {
      final operations = entry.value.supportedOperations;
      if (operations.isEmpty) continue;
      expect(
        operations,
        containsAll(['createView', 'disposeView']),
        reason: entry.key,
      );
    }
  });

  test('doc/platform-parity.md matches the descriptors', () {
    final document = File('doc/platform-parity.md').readAsStringSync();
    final begin = document.indexOf(parityDocBegin);
    final end = document.indexOf(parityDocEnd);
    expect(begin, isNonNegative, reason: 'missing $parityDocBegin');
    expect(end, greaterThan(begin), reason: 'missing $parityDocEnd');
    final actual = document
        .substring(begin + parityDocBegin.length, end)
        .trim();
    final expected = generatePlatformParitySection(platformDescriptors())
        .trim();
    expect(actual, expected);
  });
}
