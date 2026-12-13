import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/web_view_channel_envelope.dart';

void main() {
  const envelope = WebViewChannelEnvelope();
  const pending = {'r1'};

  group('WebViewChannelEnvelope (FR-048)', () {
    test('a v1 request encodes version, id, operation and payload', () {
      final request = envelope.encodeRequest(
        id: 'r1',
        operation: 'loadRequest',
        payload: {'webViewId': 'w1', 'uri': 'https://a.test/'},
      );

      expect(request, {
        'v': 1,
        'id': 'r1',
        'op': 'loadRequest',
        'payload': {'webViewId': 'w1', 'uri': 'https://a.test/'},
      });
    });

    test('an ok reply settles with its value', () {
      final reply = envelope.decodeReply({
        'v': 1,
        'id': 'r1',
        'ok': true,
        'value': 42,
      }, pendingIds: pending);

      expect(reply.id, 'r1');
      expect(reply.settlement?.valueOrNull, 42);
      expect(reply.dropReason, isNull);
    });

    test('an error reply maps to the documented failure and code', () {
      final reply = envelope.decodeReply({
        'v': 1,
        'id': 'r1',
        'ok': false,
        'code': 'timeout',
        'message': 'slow',
      }, pendingIds: pending);

      final failure = reply.settlement?.errorOrNull;
      expect(failure, isA<AppFailure>());
      expect(failure?.code, 'webview.timeout');
    });

    test('version 2 is unsupported while version 1 is accepted', () {
      final v2 = envelope.decodeReply({
        'v': 2,
        'id': 'r1',
        'ok': true,
        'value': 1,
      }, pendingIds: pending);
      final v1 = envelope.decodeReply({
        'v': 1,
        'id': 'r1',
        'ok': true,
        'value': 1,
      }, pendingIds: pending);

      expect(v2.settlement?.errorOrNull?.code, 'webview.unsupported');
      expect(v2.settlement?.errorOrNull?.message, contains('2'));
      expect(v1.settlement?.isOk, isTrue);
    });

    test('malformed replies and a missing id are dropped', () {
      for (final raw in <Object?>[
        'not a map',
        <String, Object?>{'v': 1, 'ok': true, 'value': 1},
        <String, Object?>{'v': 1, 'id': 7, 'ok': true, 'value': 1},
      ]) {
        final reply = envelope.decodeReply(raw, pendingIds: pending);
        expect(reply.settlement, isNull, reason: '$raw');
        expect(reply.dropReason, isNotNull, reason: '$raw');
      }
    });

    test('a reply for an unknown id never settles', () {
      final reply = envelope.decodeReply({
        'v': 1,
        'id': 'other',
        'ok': true,
        'value': 1,
      }, pendingIds: pending);

      expect(reply.settlement, isNull);
      expect(reply.dropReason, contains('other'));
    });
  });
}
