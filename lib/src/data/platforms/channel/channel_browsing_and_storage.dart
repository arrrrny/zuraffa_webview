part of 'method_channel_webview_content_host.dart';

mixin _ChannelBrowsingAndStorage on _MethodChannelHostCore {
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
  Future<Result<void, AppFailure>> navigate(
    String webViewId,
    Uri uri, {
    String method = 'GET',
    Map<String, String> headers = const <String, String>{},
    String? body,
  }) => _void('loadRequest', {
    'webViewId': webViewId,
    'uri': uri.toString(),
    'method': method,
    'headersJson': jsonEncode(headers),
    'body': body,
  });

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
  Future<Result<Object?, AppFailure>> sweepOrphanedStores(
    List<String> activeProfileIds,
  ) => _invoke('sweepOrphanedStores', {'activeProfileIds': activeProfileIds});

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
}
