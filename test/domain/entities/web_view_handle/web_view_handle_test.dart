import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';

void main() {
  group('WebViewHandle', () {
    test('descriptor carries the principal key', () {
      final baseline = WebViewHandleMockData.single();
      expect(WebViewHandle.descriptor.principalKeyFields.single.name, 'id');
      expect(baseline.principalKey, baseline.id);
      expect(WebViewHandle.descriptor.encodeKey(baseline), {'id': baseline.id});
      expect(WebViewHandle.descriptor.validateKey(baseline).isOk, isTrue);
      expect(
        WebViewHandle.descriptor.keyDigest(baseline),
        WebViewHandle.descriptor.keyDigest(WebViewHandleMockData.single()),
      );
      expect(
        WebViewHandle.descriptor.keyComponent(baseline, 'id'),
        baseline.id,
      );
    });
    test('a patch applies field by field', () {
      final baseline = WebViewHandleMockData.single();
      final patch = WebViewHandleMockData.samplePatch();
      final applied = patch.apply(baseline);
      expect(WebViewHandlePatch().isEmpty, isTrue);
      expect(
        WebViewHandlePatch.diff(baseline, applied).apply(baseline),
        applied,
      );
      final decoded = WebViewHandlePatch.fromWire(
        patch.toEnvelope(principalKey: baseline.principalKey),
      );
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull!.apply(baseline), applied);
    });
    test('a lens gets and sets one field', () {
      final baseline = WebViewHandleMockData.single();
      final other = WebViewHandleMockData.single(seed: 1);
      final lens = WebViewHandle.lenses.settingsReportJson;
      expect(lens.path, '/settingsReportJson');
      expect(lens.get(baseline), baseline.settingsReportJson);
      final updated = lens.set(baseline, other.settingsReportJson);
      expect(
        updated,
        baseline.copyWith(settingsReportJson: other.settingsReportJson),
      );
      expect(
        WebViewHandleFields.settingsReportJson.pointer,
        '/settingsReportJson',
      );
      expect(WebViewHandle.resolvePath('/settingsReportJson'), isNotNull);
    });
    test('fromWire(toWire()) round-trips', () {
      final baseline = WebViewHandleMockData.single();
      final wire = baseline.toWire();
      final decoded = WebViewHandle.fromWire(wire);
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull, baseline);
      expect(WebViewHandle.descriptor.fromWire(wire).valueOrNull, baseline);
    });
    test('fromWire rejects a corrupt map', () {
      final wire = WebViewHandleMockData.single().toWire();
      wire.remove('id');
      expect(WebViewHandle.fromWire(wire).isOk, isFalse);
    });
  });
}
