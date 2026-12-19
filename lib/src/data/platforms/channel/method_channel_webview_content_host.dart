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

/// A [WebViewContentHost] over one Flutter [MethodChannel].
///
/// One Dart side serves every native adapter (Android, iOS, macOS, Windows,
/// Linux): commands travel as versioned envelopes and native events arrive on
/// the same channel as `event` calls. The channel is injected so tests can
/// intercept it with the default binary messenger and no native code runs
/// (contracts/platform-port.md).
final class MethodChannelWebViewContentHost implements WebViewContentHost {
  MethodChannelWebViewContentHost({
    required MethodChannel channel,
    required PlatformCapabilities capabilities,
    WebViewFailureMapper mapper = const WebViewFailureMapper(),
    Duration timeout = const Duration(seconds: 10),
    bool decodesTaggedJson = false,
  }) : this._(channel, capabilities, mapper, timeout, decodesTaggedJson);

  MethodChannelWebViewContentHost._(
    this._channel,
    this._capabilities,
    this._mapper,
    this.timeout,
    this._decodesTaggedJson,
  ) {
    _channel.setMethodCallHandler(_handleNativeCall);
  }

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
  int _nextCommandId = 0;

  @override
  PlatformCapabilities get capabilities => _capabilities;

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      (_events[webViewId] ??= StreamController<WebViewEvent>.broadcast())
          .stream;

  @override
  Future<Result<String, AppFailure>> createView({
    required String initialUrl,
    required String settingsJson,
    String profileId = 'default',
  }) async {
    final result = await _invoke('createView', {
      'initialUrl': initialUrl,
      'settingsJson': settingsJson,
      'profileId': profileId,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    final id = result.valueOrNull;
    if (id is! String || id.isEmpty) {
      return Result.err(
        _mapper.map(
          platformCode: 'unknown',
          message: 'createView returned no handle',
        ),
      );
    }
    return Result.ok(id);
  }

  @override
  Future<Result<void, AppFailure>> disposeView(String webViewId) async {
    final result = await _invoke('disposeView', {'webViewId': webViewId});
    await _events.remove(webViewId)?.close();
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> navigate(String webViewId, Uri uri) =>
      _void('loadRequest', {'webViewId': webViewId, 'uri': uri.toString()});

  @override
  Future<Result<void, AppFailure>> loadHtml(
    String webViewId,
    String html, {
    Uri? baseUri,
  }) => _void('loadHtml', {
    'webViewId': webViewId,
    'html': html,
    'baseUri': baseUri?.toString(),
  });

  @override
  Future<Result<void, AppFailure>> reload(String webViewId) =>
      _void('reload', {'webViewId': webViewId});

  @override
  Future<Result<void, AppFailure>> stop(String webViewId) =>
      _void('stopLoading', {'webViewId': webViewId});

  @override
  Future<Result<void, AppFailure>> goBack(String webViewId) =>
      _void('goBack', {'webViewId': webViewId});

  @override
  Future<Result<void, AppFailure>> goForward(String webViewId) =>
      _void('goForward', {'webViewId': webViewId});

  @override
  Future<Result<Object?, AppFailure>> evaluateJavaScript(
    String webViewId,
    String script,
  ) async {
    final result = await _invoke('evaluateJavaScript', {
      'webViewId': webViewId,
      'script': script,
    });
    if (result.isErr) return result;
    // The Linux host answers with a tagged JSON string so a JavaScript
    // container keeps its shape across the channel (`__zuraffaJson`).
    final value = result.valueOrNull;
    if (_decodesTaggedJson &&
        value is Map &&
        value['__zuraffaJson'] is String) {
      final raw = value['__zuraffaJson'] as String;
      try {
        return Result.ok(jsonDecode(raw));
      } on FormatException {
        return Result.ok(raw);
      }
    }
    return result;
  }

  @override
  Future<Result<void, AppFailure>> applySettings(
    String webViewId,
    String changedSettingsJson,
  ) => _void('applySettings', {
    'webViewId': webViewId,
    'settingsJson': changedSettingsJson,
  });

  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) => _void('addUserScript', {
    'webViewId': webViewId,
    'script': {
      'id': script.id,
      'source': script.source,
      'injectionTime': switch (script.injectionTime) {
        DocumentStart() => 'documentStart',
        DocumentEnd() => 'documentEnd',
      },
      'allowList': script.allowList,
      'blockList': script.blockList,
      'forMainFrameOnly': script.forMainFrameOnly ?? true,
    },
  });

  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) =>
      _void('removeUserScript', {'webViewId': webViewId, 'scriptId': scriptId});

  @override
  Future<Result<void, AppFailure>> setCookie(
    String webViewId,
    Map<String, Object?> cookie,
  ) async {
    final result = await _invoke('setCookie', {
      'webViewId': webViewId,
      'cookie': cookie,
    });
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  }

  @override
  Future<Result<Object?, AppFailure>> readCookies(String webViewId, Uri url) =>
      _invoke('readCookies', {'webViewId': webViewId, 'url': url.toString()});

  @override
  Future<Result<void, AppFailure>> clearCookies(String webViewId) =>
      _void('clearCookies', {'webViewId': webViewId});

  @override
  Future<Result<void, AppFailure>> writeStorage(
    String webViewId,
    String area,
    Map<String, String> entries,
  ) async {
    final result = await _invoke('writeStorage', {
      'webViewId': webViewId,
      'area': area,
      'entries': entries,
    });
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  }

  @override
  Future<Result<Object?, AppFailure>> readStorage(
    String webViewId,
    String area,
  ) => _invoke('readStorage', {'webViewId': webViewId, 'area': area});

  @override
  Future<Result<void, AppFailure>> clearStorage(
    String webViewId,
    String area,
  ) async {
    final result = await _invoke('clearStorage', {
      'webViewId': webViewId,
      'area': area,
    });
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  }

  @override
  Future<Result<Object?, AppFailure>> listStorageOrigins(
    String webViewId,
    String? area,
  ) => _invoke('listStorageOrigins', {'webViewId': webViewId, 'area': area});

  @override
  Future<Result<Object?, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  ) => _invoke('readOriginStorage', {
    'webViewId': webViewId,
    'origin': origin,
    'area': area,
  });

  @override
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin,
    String? area,
  ) async {
    final result = await _invoke('deleteOriginStorage', {
      'webViewId': webViewId,
      'origin': origin,
      'area': area,
    });
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId) =>
      _void('deleteAllStorage', {'webViewId': webViewId});

  @override
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) async {
    final result = await _invoke('sendBridgeMessage', {
      'webViewId': webViewId,
      'handler': handler,
      'payloadJson': payloadJson,
    });
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  }

  @override
  Future<Result<String, AppFailure>> createMessageChannel(
    String webViewId,
  ) async {
    final result = await _invoke('createMessageChannel', {
      'webViewId': webViewId,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    final id = result.valueOrNull;
    if (id is! String || id.isEmpty) {
      return Result.err(
        _mapper.map(
          platformCode: 'unknown',
          message: 'createMessageChannel returned no channel id',
        ),
      );
    }
    return Result.ok(id);
  }

  @override
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  ) => _void('postWebMessage', {
    'webViewId': webViewId,
    'channelId': channelId,
    'dataJson': dataJson,
  });

  @override
  Future<Result<void, AppFailure>> closeMessageChannel(
    String webViewId,
    String channelId,
  ) => _void('closeMessageChannel', {
    'webViewId': webViewId,
    'channelId': channelId,
  });

  @override
  Future<Result<void, AppFailure>> deleteCookie(
    String webViewId,
    String name,
    String? domain,
    String? path,
  ) async {
    final result = await _invoke('deleteCookie', {
      'webViewId': webViewId,
      'name': name,
      'domain': domain,
      'path': path,
    });
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> goToHistoryEntry(
    String webViewId,
    int index,
  ) => _void('goToHistoryEntry', {'webViewId': webViewId, 'index': index});

  @override
  Future<Result<Object?, AppFailure>> readWebHistory(String webViewId) =>
      _invoke('readWebHistory', {'webViewId': webViewId});

  @override
  Future<Result<void, AppFailure>> reloadFromOrigin(String webViewId) =>
      _void('reloadFromOrigin', {'webViewId': webViewId});

  @override
  Future<Result<Object?, AppFailure>> readPageInfo(String webViewId) =>
      _invoke('readPageInfo', {'webViewId': webViewId});

  @override
  Future<Result<Object?, AppFailure>> readEffectiveSettings(String webViewId) =>
      _invoke('readEffectiveSettings', {'webViewId': webViewId});

  @override
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    Map<String, Object?> result,
  ) => _void('respondToPasskey', {
    'webViewId': webViewId,
    'requestId': requestId,
    'result': result,
  });

  @override
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    String permission,
  ) => _void('respondToNotificationPermission', {
    'webViewId': webViewId,
    'requestId': requestId,
    'permission': permission,
  });

  @override
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => _void('respondToJavaScriptDialog', {
    'webViewId': webViewId,
    'requestId': requestId,
    'accepted': response.accepted,
    'text': response.text,
  });

  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) => _void('respondToPermission', {
    'webViewId': webViewId,
    'requestId': requestId,
    'granted': granted,
  });

  @override
  Future<Result<void, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) => _void('respondToWindow', {
    'webViewId': webViewId,
    'requestId': requestId,
    'allow': allow,
  });

  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => _void('respondToFileChooser', {
    'webViewId': webViewId,
    'requestId': requestId,
    'paths': paths,
  });

  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow,
    String? destinationPath,
  ) => _void('respondToDownload', {
    'webViewId': webViewId,
    'requestId': requestId,
    'allow': allow,
    'destinationPath': destinationPath,
  });

  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) => _void('respondToContextMenu', {
    'webViewId': webViewId,
    'requestId': requestId,
  });

  @override
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) => _void('addContentBlockerRules', {
    'webViewId': webViewId,
    'rules': [
      for (final rule in rules)
        {
          'identifier': rule.identifier,
          'triggerJson': rule.triggerJson,
          'actionJson': rule.actionJson,
        },
    ],
  });

  @override
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) => _void('removeContentBlockerRules', {
    'webViewId': webViewId,
    'identifiers': identifiers,
  });

  @override
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    Map<String, Object?> response,
  ) => _void('respondToAuthChallenge', {
    'webViewId': webViewId,
    'challengeId': challengeId,
    'response': response,
  });

  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) => _void('showNotification', {
    'webViewId': webViewId,
    'notification': {
      'id': notification.id,
      'title': notification.title,
      'body': notification.body,
      'dataJson': notification.dataJson,
    },
  });

  @override
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  ) => _void('setPullToRefresh', {'webViewId': webViewId, 'enabled': enabled});

  @override
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  ) async {
    final result = await _invoke('takeDroppedFiles', {'webViewId': webViewId});
    if (result.isErr) return Result.err(result.errorOrNull!);
    final raw = result.valueOrNull;
    final files = <DroppedFile>[];
    if (raw is List) {
      for (final entry in raw) {
        if (entry is! Map) continue;
        final map = entry.cast<Object?, Object?>();
        final path = map['path'];
        if (path is! String || path.isEmpty) continue;
        final mime = map['mimeType'];
        files.add(
          DroppedFile.fromTrusted(
            path: path,
            mimeType: mime is String ? mime : '',
          ),
        );
      }
    }
    return Result.ok(files);
  }

  @override
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<ContextMenuEntry> entries,
  ) => _void('setContextMenuEntries', {
    'webViewId': webViewId,
    'entries': [
      for (final entry in entries) {'id': entry.id, 'label': entry.label},
    ],
  });

  @override
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId,
    EmbeddedViewSize size,
  ) => _void('reportViewSize', {
    'webViewId': webViewId,
    'width': size.width,
    'height': size.height,
    'devicePixelRatio': size.devicePixelRatio,
  });

  @override
  Future<Result<void, AppFailure>> insertText(String webViewId, String text) =>
      _void('insertText', {'webViewId': webViewId, 'text': text});

  @override
  Future<Result<Object?, AppFailure>> printPage(
    String webViewId,
    String jobName,
    String? frameName,
    String settingsJson,
  ) => _invoke('printPage', {
    'webViewId': webViewId,
    'jobName': jobName,
    'frameName': frameName,
    'settingsJson': settingsJson,
  });

  @override
  Future<Result<Object?, AppFailure>> createPdf(
    String webViewId,
    String optionsJson,
  ) => _invoke('createPdf', {
    'webViewId': webViewId,
    'optionsJson': optionsJson,
  });

  @override
  Future<Result<Object?, AppFailure>> captureScreenshot(
    String webViewId, {
    int? x,
    int? y,
    int? width,
    int? height,
  }) => _invoke('captureScreenshot', {
    'webViewId': webViewId,
    'x': x,
    'y': y,
    'width': width,
    'height': height,
  });

  @override
  Future<Result<Object?, AppFailure>> saveWebArchive(String webViewId) =>
      _invoke('saveWebArchive', {'webViewId': webViewId});

  @override
  Future<Result<void, AppFailure>> openWebArchive(
    String webViewId,
    String base64Data,
    String mimeType,
  ) => _void('openWebArchive', {
    'webViewId': webViewId,
    'data': base64Data,
    'mimeType': mimeType,
  });

  @override
  Future<Result<Object?, AppFailure>> findInPage(
    String webViewId,
    String query,
  ) => _invoke('findInPage', {'webViewId': webViewId, 'query': query});

  @override
  Future<Result<Object?, AppFailure>> findNext(String webViewId) =>
      _invoke('findNext', {'webViewId': webViewId});

  @override
  Future<Result<Object?, AppFailure>> findPrevious(String webViewId) =>
      _invoke('findPrevious', {'webViewId': webViewId});

  @override
  Future<Result<Object?, AppFailure>> clearFind(String webViewId) =>
      _invoke('clearFind', {'webViewId': webViewId});

  @override
  Future<Result<Object?, AppFailure>> stopMediaCapture(String webViewId) =>
      _invoke('stopMediaCapture', {'webViewId': webViewId});

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    String webViewId,
  ) async {
    final result = await _invoke('readNavigationState', {
      'webViewId': webViewId,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    try {
      return Result.ok(_stateFrom(result.valueOrNull));
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  /// Decodes the native navigation snapshot field by field.
  ///
  /// It deliberately does not reuse the Zorphy wire codec: the native side is
  /// not a Zorphy producer, and a missing/renamed key must degrade to a default
  /// rather than throw across the channel. Progress is clamped to its invariant
  /// range.
  NavigationState _stateFrom(Object? raw) {
    final map = (raw as Map).cast<Object?, Object?>();
    final url = map['url'];
    final title = map['title'];
    final progress = map['progress'];
    return NavigationState.fromTrusted(
      url: url is String ? Uri.tryParse(url) : null,
      title: title is String ? title : null,
      isLoading: map['isLoading'] == true,
      progress: progress is num ? progress.toDouble().clamp(0, 1) : 0,
      canGoBack: map['canGoBack'] == true,
      canGoForward: map['canGoForward'] == true,
    );
  }

  Future<Result<void, AppFailure>> _void(
    String operation,
    Map<String, Object?> payload,
  ) async {
    final result = await _invoke(operation, payload);
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  }

  @override
  Stream<TraceEvent> get traceEvents => _traceEvents.stream;

  final StreamController<TraceEvent> _traceEvents =
      StreamController<TraceEvent>.broadcast();

  @override
  Future<Result<void, AppFailure>> setProxy(Map<String, Object?> settings) =>
      _void('setProxy', settings);

  @override
  Future<Result<void, AppFailure>> clearProxy() =>
      _void('clearProxy', const {});

  @override
  Future<Result<Object?, AppFailure>> readProxy() =>
      _invoke('readProxy', const {});

  @override
  Future<Result<Object?, AppFailure>> storeCredentials(
    Map<String, Object?> credentials,
  ) => _invoke('storeCredentials', credentials);

  @override
  Future<Result<Object?, AppFailure>> readCredentials(
    String host,
    String realm,
  ) => _invoke('readCredentials', {'host': host, 'realm': realm});

  @override
  Future<Result<void, AppFailure>> deleteCredentials(
    String host,
    String realm,
  ) => _void('deleteCredentials', {'host': host, 'realm': realm});

  @override
  Future<Result<Object?, AppFailure>> startLocalhostServer(
    String root,
    int port,
  ) => _invoke('startLocalhostServer', {'root': root, 'port': port});

  @override
  Future<Result<Object?, AppFailure>> stopLocalhostServer() =>
      _invoke('stopLocalhostServer', const {});

  @override
  Future<Result<Object?, AppFailure>> listServiceWorkers() =>
      _invoke('listServiceWorkers', const {});

  @override
  Future<Result<Object?, AppFailure>> unregisterServiceWorker(String scope) =>
      _invoke('unregisterServiceWorker', {'scope': scope});

  @override
  Future<Result<void, AppFailure>> configureTracing(
    Map<String, Object?> settings,
  ) => _void('configureTracing', settings);

  @override
  Future<Result<Object?, AppFailure>> startTracing() =>
      _invoke('startTracing', const {});

  @override
  Future<Result<Object?, AppFailure>> stopTracing() =>
      _invoke('stopTracing', const {});

  @override
  Future<Result<Object?, AppFailure>> startWebAuthSession(
    String url,
    String callbackScheme,
  ) => _invoke('startWebAuthSession', {
    'url': url,
    'callbackScheme': callbackScheme,
  });

  @override
  Future<Result<Object?, AppFailure>> listPrintJobs() =>
      _invoke('listPrintJobs', const {});

  @override
  Future<Result<Object?, AppFailure>> cancelPrintJob(String jobId) =>
      _invoke('cancelPrintJob', {'jobId': jobId});

  @override
  Future<Result<Object?, AppFailure>> sweepOrphanedStores(
    List<String> activeProfileIds,
  ) => _invoke('sweepOrphanedStores', {'activeProfileIds': activeProfileIds});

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
      return Result.err(
        _mapper.map(
          platformCode: reply['code'] as String?,
          message: reply['message'] as String?,
          statusCode: reply['statusCode'] as int?,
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

  Future<void> _handleNativeCall(MethodCall call) async {
    if (call.method != 'event') return;
    final arguments = call.arguments;
    if (arguments is! Map) return;
    final map = arguments.cast<Object?, Object?>();
    if (map['type'] == 'traceEvent') {
      final trace = _decodeTraceEvent(map['payload']);
      if (trace != null && !_traceEvents.isClosed) _traceEvents.add(trace);
      return;
    }
    final webViewId = map['webViewId'];
    if (webViewId is! String) return;
    final event = _decodeEvent(webViewId, map);
    if (event == null) return;
    (_events[webViewId] ??= StreamController<WebViewEvent>.broadcast()).add(
      event,
    );
  }

  TraceEvent? _decodeTraceEvent(Object? raw) {
    if (raw is! Map) return null;
    final payload = raw.cast<Object?, Object?>();
    final name = payload['name'];
    if (name is! String) return null;
    final category = payload['category'];
    final timestamp = payload['timestampMicros'];
    final payloadJson = payload['payloadJson'];
    return TraceEvent.fromTrusted(
      name: name,
      category: category is String ? category : '',
      timestampMicros: timestamp is int ? timestamp : 0,
      payloadJson: payloadJson is String ? payloadJson : null,
    );
  }

  /// Ceiling for one console message's text, in characters.
  ///
  /// A page can log unbounded strings; the documented policy keeps the first
  /// [maxConsoleMessageChars] characters and drops the rest.
  static const int maxConsoleMessageChars = 64 * 1024;

  static String _truncate(String text, int max) =>
      text.length <= max ? text : text.substring(0, max);

  WebViewEvent? _decodeEvent(String webViewId, Map<Object?, Object?> map) {
    final rawPayload = map['payload'];
    final payload = rawPayload is Map
        ? rawPayload.cast<Object?, Object?>()
        : const <Object?, Object?>{};
    Uri? uriOf(Object? raw) => raw is String ? Uri.tryParse(raw) : null;
    String? stringOf(Object? raw) => raw is String ? raw : null;
    int? intOf(Object? raw) => raw is int ? raw : null;

    switch (map['type']) {
      case 'created':
        return Created.fromTrusted(webViewId: webViewId);
      case 'loadStarted':
        final url = uriOf(payload['url']);
        if (url == null) return null;
        return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
      case 'progressChanged':
        final progress = payload['progress'];
        if (progress is! num) return null;
        return ProgressChanged.fromTrusted(
          webViewId: webViewId,
          progress: progress.toDouble(),
        );
      case 'loadStopped':
        return LoadStopped.fromTrusted(
          webViewId: webViewId,
          url: uriOf(payload['url']),
          title: stringOf(payload['title']),
        );
      case 'loadFailed':
        return LoadFailed.fromTrusted(
          webViewId: webViewId,
          code: '${payload['code'] ?? 'webview.loadFailed'}',
          message: '${payload['message'] ?? 'Load failed'}',
          statusCode: intOf(payload['statusCode']),
        );
      case 'bridgeMessage':
        final messageId = payload['messageId'];
        final handler = payload['handler'];
        if (messageId is! String || handler is! String) return null;
        return BridgeMessageReceived.fromTrusted(
          webViewId: webViewId,
          messageId: messageId,
          handler: handler,
          payloadJson: stringOf(payload['payloadJson']) ?? '{}',
          origin: stringOf(payload['origin']) ?? '',
        );
      case 'disposed':
        return Disposed.fromTrusted(webViewId: webViewId);
      case 'pageTitleChanged':
        return PageTitleChanged.fromTrusted(
          webViewId: webViewId,
          title: stringOf(payload['title']) ?? '',
        );
      case 'pageUrlChanged':
        final url = uriOf(payload['url']);
        if (url == null) return null;
        return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
      case 'historyChanged':
        return HistoryChanged.fromTrusted(
          webViewId: webViewId,
          canGoBack: payload['canGoBack'] == true,
          canGoForward: payload['canGoForward'] == true,
        );
      case 'webMessage':
        final channelId = payload['channelId'];
        if (channelId is! String) return null;
        return WebMessageReceived.fromTrusted(
          webViewId: webViewId,
          message: WebMessage.fromTrusted(
            channelId: channelId,
            dataJson: stringOf(payload['dataJson']) ?? 'null',
            sourceOrigin: stringOf(payload['sourceOrigin']) ?? '',
            sourceFrameId: stringOf(payload['sourceFrameId']) ?? 'main',
          ),
        );
      case 'printJobStateChanged':
        final jobId = payload['jobId'];
        if (jobId is! String) return null;
        final state = _printStateFrom(payload['state']);
        if (state == null) return null;
        return PrintJobStateChanged.fromTrusted(
          webViewId: webViewId,
          jobId: jobId,
          state: state,
        );
      case 'mediaCaptureStateChanged':
        final state = _mediaStateFrom(payload);
        if (state == null) return null;
        return MediaCaptureStateChanged.fromTrusted(
          webViewId: webViewId,
          state: state,
        );
      case 'passkeyRequested':
        final requestId = payload['requestId'];
        final kind = payload['kind'];
        final relyingParty = payload['relyingParty'];
        final challenge = payload['challenge'];
        if (requestId is! String ||
            kind is! String ||
            relyingParty is! String ||
            challenge is! String) {
          return null;
        }
        return PasskeyRequested.fromTrusted(
          webViewId: webViewId,
          request: PasskeyRequest.fromTrusted(
            requestId: requestId,
            kind: kind,
            relyingParty: relyingParty,
            challenge: challenge,
            userJson: stringOf(payload['userJson']),
            optionsJson: stringOf(payload['optionsJson']) ?? '{}',
          ),
        );
      case 'notificationPermissionRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return NotificationPermissionRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
        );
      case 'notificationClicked':
        final notificationId = payload['notificationId'];
        if (notificationId is! String) return null;
        return NotificationClicked.fromTrusted(
          webViewId: webViewId,
          notification: WebNotification.fromTrusted(
            id: notificationId,
            title: stringOf(payload['title']) ?? '',
            body: stringOf(payload['body']) ?? '',
            dataJson: stringOf(payload['dataJson']) ?? '{}',
          ),
        );
      case 'javaScriptDialog':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return JavaScriptDialogRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          dialogKind: stringOf(payload['dialogKind']) ?? 'alert',
          message: stringOf(payload['message']) ?? '',
          defaultText: stringOf(payload['defaultText']) ?? '',
        );
      case 'consoleMessage':
        return ConsoleMessageLogged.fromTrusted(
          webViewId: webViewId,
          level: stringOf(payload['level']) ?? 'log',
          text: _truncate(
            stringOf(payload['text']) ?? '',
            maxConsoleMessageChars,
          ),
          source: stringOf(payload['source']) ?? '',
        );
      case 'httpError':
        final url = uriOf(payload['url']);
        final statusCode = intOf(payload['statusCode']);
        if (url == null || statusCode == null) return null;
        return HttpErrorReceived.fromTrusted(
          webViewId: webViewId,
          url: url,
          statusCode: statusCode,
        );
      case 'networkError':
        return NetworkErrorReceived.fromTrusted(
          webViewId: webViewId,
          url: uriOf(payload['url']),
          code: stringOf(payload['code']) ?? 'webview.loadFailed',
          description: stringOf(payload['description']) ?? '',
        );
      case 'processTerminated':
        return ProcessTerminated.fromTrusted(
          webViewId: webViewId,
          reason: stringOf(payload['reason']) ?? 'crash',
        );
      case 'processUnresponsive':
        return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
      case 'permissionRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return PermissionRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          resource: stringOf(payload['resource']) ?? '',
          origin: stringOf(payload['origin']) ?? '',
        );
      case 'windowRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return WindowRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          targetUrl: stringOf(payload['targetUrl']) ?? '',
          windowFeaturesJson: stringOf(payload['windowFeaturesJson']) ?? '{}',
        );
      case 'fileChooserRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return FileChooserRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          acceptTypesJson: stringOf(payload['acceptTypesJson']) ?? '[]',
          allowsMultiple: payload['allowsMultiple'] == true,
        );
      case 'fullscreenChanged':
        return FullscreenChanged.fromTrusted(
          webViewId: webViewId,
          isFullscreen: payload['isFullscreen'] == true,
        );
      case 'downloadRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return DownloadRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          url: stringOf(payload['url']) ?? '',
          mimeType: stringOf(payload['mimeType']) ?? '',
          filename: stringOf(payload['filename']) ?? '',
          disposition: stringOf(payload['disposition']) ?? 'attachment',
        );
      case 'downloadProgress':
        final downloadId = payload['downloadId'];
        if (downloadId is! String) return null;
        return DownloadProgressChanged.fromTrusted(
          webViewId: webViewId,
          downloadId: downloadId,
          receivedBytes: intOf(payload['receivedBytes']) ?? 0,
          totalBytes: intOf(payload['totalBytes']) ?? 0,
          done: payload['done'] == true,
        );
      case 'contextMenuRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return ContextMenuRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          linkUrl: stringOf(payload['linkUrl']) ?? '',
          imageUrl: stringOf(payload['imageUrl']) ?? '',
          selectionText: stringOf(payload['selectionText']) ?? '',
          isEditable: payload['isEditable'] == true,
          pageUrl: stringOf(payload['pageUrl']) ?? '',
        );
      case 'contextMenuEntrySelected':
        final entryId = payload['entryId'];
        if (entryId is! String) return null;
        return ContextMenuEntrySelected.fromTrusted(
          webViewId: webViewId,
          entryId: entryId,
        );
      case 'httpAuthRequested':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return HttpAuthRequested.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          host: stringOf(payload['host']) ?? '',
          realm: stringOf(payload['realm']) ?? '',
          scheme: stringOf(payload['scheme']) ?? '',
          previousFailure: payload['previousFailure'] == true,
        );
      case 'clientCertRequested':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return ClientCertRequested.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          protectedSpace: stringOf(payload['protectedSpace']) ?? '',
          certificateAuthoritiesJson:
              stringOf(payload['certificateAuthoritiesJson']) ?? '[]',
        );
      case 'serverTrustRequested':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return ServerTrustRequested.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          protectedSpace: stringOf(payload['protectedSpace']) ?? '',
          certificateJson: stringOf(payload['certificateJson']) ?? '{}',
        );
      case 'sslErrorOccurred':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return SslErrorOccurred.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          url: stringOf(payload['url']) ?? '',
          certificateJson: stringOf(payload['certificateJson']) ?? '{}',
        );
      case 'safeBrowsingHitOccurred':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return SafeBrowsingHitOccurred.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          threatenedUrl: stringOf(payload['threatenedUrl']) ?? '',
          threatType: stringOf(payload['threatType']) ?? '',
        );
      default:
        return null;
    }
  }

  /// Decodes one native print-job state report.
  PrintJobState? _printStateFrom(Object? raw) {
    final map = raw is Map
        ? raw.cast<Object?, Object?>()
        : const <Object?, Object?>{};
    switch (map['state'] ?? raw) {
      case 'queued':
        return PrintJobQueued();
      case 'printing':
        return PrintJobPrinting();
      case 'completed':
        return PrintJobCompleted();
      case 'failed':
        final code = map['code'];
        final message = map['message'];
        return PrintJobFailed.fromTrusted(
          code: code is String ? code : 'webview.unknown',
          message: message is String ? message : 'The print job failed',
        );
    }
    return null;
  }

  /// Decodes one native media-capture state report.
  MediaCaptureState? _mediaStateFrom(Map<Object?, Object?> payload) {
    final camera = payload['camera'] == true;
    final microphone = payload['microphone'] == true;
    switch (payload['state']) {
      case 'started':
        return MediaCaptureStarted.fromTrusted(
          camera: camera,
          microphone: microphone,
        );
      case 'stopped':
        return MediaCaptureStopped.fromTrusted(
          camera: camera,
          microphone: microphone,
        );
      case 'failed':
        final code = payload['code'];
        final message = payload['message'];
        return MediaCaptureFailed.fromTrusted(
          code: code is String ? code : 'webview.unknown',
          message: message is String ? message : 'The capture failed',
        );
    }
    return null;
  }
}
