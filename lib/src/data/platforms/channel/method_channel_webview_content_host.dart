import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../../domain/entities/context_menu_entry/context_menu_entry.dart';
import '../../../domain/entities/content_blocker_rule/content_blocker_rule.dart';
import '../../../domain/entities/dropped_file/dropped_file.dart';
import '../../../domain/entities/embedded_view_size/embedded_view_size.dart';
import '../../../domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import '../../../domain/entities/media_capture_state/media_capture_state.dart';
import '../../../domain/entities/navigation_state/navigation_state.dart';
import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/entities/print_job_state/print_job_state.dart';
import '../../../domain/entities/script_injection_time/script_injection_time.dart';
import '../../../domain/entities/trace_event/trace_event.dart';
import '../../../domain/entities/user_script/user_script.dart';
import '../../../domain/entities/passkey_request/passkey_request.dart';
import '../../../domain/entities/web_message/web_message.dart';
import '../../../domain/entities/web_notification/web_notification.dart';
import '../../../domain/entities/web_view_event/web_view_event.dart';
import '../../datasources/web_view_channel_envelope.dart';
import '../../datasources/webview_failure_mapper.dart';
import '../webview_content_host.dart';

part 'channel_browsing_and_storage.dart';
part 'channel_delegates_and_media.dart';
part 'channel_native_event_decoder.dart';
part 'channel_platform_services.dart';

/// A [WebViewContentHost] over one Flutter [MethodChannel].
///
/// One Dart side serves every native adapter (Android, iOS, macOS, Windows,
/// Linux): commands travel as versioned envelopes and native events arrive on
/// the same channel as `event` calls. The channel is injected so tests can
/// intercept it with the default binary messenger and no native code runs
/// (contracts/platform-port.md).
final class MethodChannelWebViewContentHost extends _MethodChannelHostCore
    with
        _ChannelBrowsingAndStorage,
        _ChannelDelegatesAndMedia,
        _ChannelPlatformServices,
        _ChannelNativeEventDecoder
    implements WebViewContentHost {
  MethodChannelWebViewContentHost({
    required MethodChannel channel,
    required PlatformCapabilities capabilities,
    WebViewFailureMapper mapper = const WebViewFailureMapper(),
    Duration timeout = const Duration(seconds: 10),
    bool decodesTaggedJson = false,
  }) : super(channel, capabilities, mapper, timeout, decodesTaggedJson) {
    _channel.setMethodCallHandler(_handleNativeCall);
  }

  /// Ceiling for one console message's text, in characters.
  ///
  /// A page can log unbounded strings; the documented policy keeps the first
  /// [maxConsoleMessageChars] characters and drops the rest.
  static const int maxConsoleMessageChars = 64 * 1024;
}

/// The shared state and envelope transport behind
/// [MethodChannelWebViewContentHost].
///
/// Each `channel_*` part contributes one cohesive member group as a private
/// mixin over this core, so the facade stays the only exported type while
/// every file keeps a single responsibility.
abstract class _MethodChannelHostCore implements WebViewContentHost {
  _MethodChannelHostCore(
    this._channel,
    this._capabilities,
    this._mapper,
    this.timeout,
    this._decodesTaggedJson,
  );

  final MethodChannel _channel;
  final PlatformCapabilities _capabilities;
  final WebViewFailureMapper _mapper;

  /// Whether a `__zuraffaJson` tagged result is decoded.
  ///
  /// Only the Linux native host emits the tag; the other adapters share this
  /// host and must leave a JavaScript map that happens to carry the key
  /// untouched.
  final bool _decodesTaggedJson;

  /// Deadline for one command round-trip.
  final Duration timeout;

  final Map<String, StreamController<WebViewEvent>> _events =
      <String, StreamController<WebViewEvent>>{};
  final _TraceEventFanout _traceEvents = _TraceEventFanout();
  int _nextCommandId = 0;

  @override
  PlatformCapabilities get capabilities => _capabilities;

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      (_events[webViewId] ??= StreamController<WebViewEvent>.broadcast())
          .stream;

  Future<Result<void, AppFailure>> _void(
    String operation,
    Map<String, Object?> payload,
  ) async {
    final result = await _invoke(operation, payload);
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  }

  Future<Result<Object?, AppFailure>> _invoke(
    String operation,
    Map<String, Object?> payload,
  ) async {
    final id = 'cmd-${_nextCommandId++}';
    try {
      final reply = await _channel
          .invokeMethod<Map<Object?, Object?>>(
            'invoke',
            const WebViewChannelEnvelope().encodeRequest(
              id: id,
              operation: operation,
              payload: payload,
            ),
          )
          .timeout(timeout);
      if (reply == null) {
        return Result.err(
          _mapper.map(
            platformCode: 'unknown',
            message: 'The native host returned an empty reply',
          ),
        );
      }
      if (reply['ok'] == true) return Result.ok(reply['value']);
      final code = reply['code'];
      final message = reply['message'];
      final statusCode = reply['statusCode'];
      return Result.err(
        _mapper.map(
          platformCode: code is String ? code : null,
          message: message is String ? message : null,
          statusCode: statusCode is int ? statusCode : null,
        ),
      );
    } on MissingPluginException {
      return Result.err(
        _mapper.map(
          platformCode: 'unsupported',
          message: 'No native host for ${_channel.name}',
        ),
      );
    } on PlatformException catch (error) {
      return Result.err(
        _mapper.map(platformCode: error.code, message: error.message),
      );
    } on TimeoutException {
      return Result.err(_mapper.map(platformCode: 'timeout'));
    } on Object catch (error) {
      return Result.err(AppFailure.from(error));
    }
  }
}

/// A broadcast fan-out whose controller lives exactly as long as it has a
/// listener.
///
/// The host has no teardown hook of its own, so the trace stream owns its
/// controller instead of the host: it opens on first subscription and closes
/// when the last subscription cancels. Trace events arriving while nobody
/// listens are dropped, like any broadcast stream without a listener.
final class _TraceEventFanout {
  StreamController<TraceEvent>? _controller;

  Stream<TraceEvent> get stream =>
      (_controller ??= StreamController<TraceEvent>.broadcast(
        onCancel: _release,
      )).stream;

  void add(TraceEvent event) {
    final controller = _controller;
    if (controller != null && !controller.isClosed) controller.add(event);
  }

  void _release() {
    unawaited(_controller?.close());
    _controller = null;
  }
}
