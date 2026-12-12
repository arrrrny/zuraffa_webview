import 'package:zuraffa_core/zuraffa_core.dart';

import 'webview_failure_mapper.dart';

/// The outcome of decoding one channel reply.
///
/// [settlement] is non-null only when the reply answers a waiting call; a
/// [dropReason] means the reply was discarded and nothing may be settled
/// (FR-048).
typedef ChannelReply = ({
  String? id,
  Result<Object?, AppFailure>? settlement,
  String? dropReason,
});

/// The versioned wire envelope between the Dart adapter and a native host.
///
/// A request is `{v, id, op, payload}`; a reply echoes [id] and carries either
/// `ok: true` with a value or `ok: false` with a platform code, message and
/// optional status. [decodeReply] never settles a call it cannot attribute:
/// a malformed reply, a missing id or an id that is not waiting is dropped with
/// a reason instead of completing the wrong caller.
final class WebViewChannelEnvelope {
  const WebViewChannelEnvelope({this.mapper = const WebViewFailureMapper()});

  /// The only envelope version this codec speaks.
  static const int version = 1;

  /// Translates a native error code into the public failure vocabulary.
  final WebViewFailureMapper mapper;

  /// Encodes one request for [operation] with [payload].
  Map<String, Object?> encodeRequest({
    required String id,
    required String operation,
    required Map<String, Object?> payload,
  }) => <String, Object?>{
    'v': version,
    'id': id,
    'op': operation,
    'payload': payload,
  };

  /// Decodes [raw] against the calls still waiting in [pendingIds].
  ChannelReply decodeReply(Object? raw, {required Set<String> pendingIds}) {
    if (raw is! Map) {
      return (
        id: null,
        settlement: null,
        dropReason: 'the reply is not an object',
      );
    }
    final id = raw['id'];
    if (id is! String || id.isEmpty) {
      return (id: null, settlement: null, dropReason: 'the reply has no id');
    }
    if (!pendingIds.contains(id)) {
      return (
        id: id,
        settlement: null,
        dropReason: 'no call is waiting for $id',
      );
    }
    final rawVersion = raw['v'];
    if (rawVersion != version) {
      return (
        id: id,
        settlement: Result.err(
          AppFailure.unexpected(
            message: 'Envelope version $rawVersion is not supported',
            code: 'webview.unsupported',
          ),
        ),
        dropReason: null,
      );
    }
    final ok = raw['ok'];
    if (ok == true) {
      return (id: id, settlement: Result.ok(raw['value']), dropReason: null);
    }
    if (ok != false) {
      return (id: id, settlement: null, dropReason: 'the reply has no ok flag');
    }
    final code = raw['code'];
    final message = raw['message'];
    final statusCode = raw['statusCode'];
    return (
      id: id,
      settlement: Result.err(
        mapper.map(
          platformCode: code is String ? code : null,
          message: message is String ? message : null,
          statusCode: statusCode is num ? statusCode.toInt() : null,
        ),
      ),
      dropReason: null,
    );
  }
}
