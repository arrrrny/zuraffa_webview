part of '../host_webview_adapter.dart';

/// The user-script id that keeps the capture wrappers installed per document.
const String _captureScriptId = 'zuraffa.capture.instrumentation';

extension _HostWebViewMedia on _HostWebViewAdapterBase {
  // ---- Media, print and capture (spec 008) ----

  Future<Result<CaptureLog, AppFailure>> _startCaptureImpl(
    StartCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    final webViewId = intent.webViewId;
    if (!_supports('startCapture')) {
      return Result.err(_unsupportedFailure('startCapture'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    // The capture instrumentation posts through the page bridge
    // (window.zuraffaWebview.callHandler); without it the script would install
    // and silently record nothing.
    if (!_bridgeProtocols.containsKey(webViewId)) {
      return Result.err(
        AppFailure.policyDenied(
          message:
              'Capture posts through the page bridge; enable bridgeEnabled',
          code: 'webview.bridgeDisabled',
        ),
      );
    }
    final session = _captureSessions.putIfAbsent(
      webViewId,
      () => CaptureSession(
        webViewId: webViewId,
        capacity: intent.capacity ?? 200,
        bodyByteLimit: intent.bodyByteLimit ?? 512 * 1024,
      ),
    )..start();
    _captureFeeds
        .putIfAbsent(
          webViewId,
          () =>
              CaptureFeed(host: _host, webViewId: webViewId, session: session),
        )
        .start();
    // The wrappers live in the page, so a navigation replaces them and capture
    // would silently record nothing afterwards. Install them as a document
    // start script while the session runs, and evaluate them once for the
    // document that is already live.
    if (_supports('addUserScript') && !_captureScripts.containsKey(webViewId)) {
      final added = await _host.addUserScript(
        webViewId,
        UserScript.fromTrusted(
          id: _captureScriptId,
          source: captureInstrumentationScript,
          injectionTime: const DocumentStart(),
          allowList: const <String>[],
          blockList: const <String>[],
          // The one-shot evaluation this complements only reaches the main
          // frame, and macOS would otherwise pull subframe bodies into the
          // capture buffer while iOS/Android stay main-frame-only anyway.
          forMainFrameOnly: true,
        ),
      );
      if (added.isErr) {
        // Do not leave capture running behind an error the caller cannot see:
        // release the feed and the session this call started.
        await _captureFeeds.remove(webViewId)?.stop();
        _captureSessions.remove(webViewId)?.stop();
        return Result.err(added.errorOrNull!);
      }
      _captureScripts[webViewId] = _captureScriptId;
    }
    await _host.evaluateJavaScript(webViewId, captureInstrumentationScript);
    return Result.ok(CaptureLog.fromTrusted(exchanges: session.read()));
  }

  Future<Result<CaptureLog, AppFailure>> _stopCaptureImpl(
    StopCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('stopCapture')) {
      return Result.err(_unsupportedFailure('stopCapture'));
    }
    final webViewId = intent.webViewId;
    final scriptId = _captureScripts[webViewId];
    Result<void, AppFailure>? removal;
    if (scriptId != null) {
      removal = await _host.removeUserScript(webViewId, scriptId);
      // On failure the script may still be installed, so keep its id for a
      // retry; recording stops either way below.
      if (removal.isOk) _captureScripts.remove(webViewId);
    }
    await _captureFeeds.remove(webViewId)?.stop();
    final session = _captureSessions.remove(webViewId);
    final log = session == null
        ? CaptureLog.fromTrusted(exchanges: const [])
        : CaptureLog.fromTrusted(exchanges: session.read());
    session?.stop();
    if (removal != null && removal.isErr) {
      return Result.err(removal.errorOrNull!);
    }
    return Result.ok(log);
  }

  Future<Result<CaptureLog, AppFailure>> _readCapturedExchangesImpl(
    ReadCapturedExchangesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (!_supports('readCapturedExchanges')) {
      return Future.value(
        Result.err(_unsupportedFailure('readCapturedExchanges')),
      );
    }
    final session = _captureSessions[intent.webViewId];
    return Future.value(
      Result.ok(
        CaptureLog.fromTrusted(
          exchanges: session?.read(limit: intent.limit) ?? const [],
        ),
      ),
    );
  }

  Future<Result<PrintJob, AppFailure>> _printPageImpl(
    PrintPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('printPage', intent.webViewId, () async {
    if (intent.jobName.trim().isEmpty) {
      return Result.err(_invalidRequest('a print job needs a name'));
    }
    if (intent.copies < 1) {
      return Result.err(_invalidRequest('copies must be at least 1'));
    }
    final options = _pdfOptions(
      pageWidth: intent.pageWidth,
      pageHeight: intent.pageHeight,
      marginTop: intent.marginTop,
      marginRight: intent.marginRight,
      marginBottom: intent.marginBottom,
      marginLeft: intent.marginLeft,
      background: intent.background,
    );
    if (options.isErr) return Result.err(options.errorOrNull!);
    final settings = PrintSettings.fromTrusted(
      options: options.valueOrNull!,
      copies: intent.copies,
    );
    final result = await _host.printPage(
      intent.webViewId,
      intent.jobName,
      intent.frameName,
      jsonEncode(settings.toWire()),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    final id = reply?['id'];
    final state = _printStateOf(reply?['state']);
    if (id is! String || id.isEmpty || state == null) {
      return Result.err(_invalidRequest('printPage returned a malformed job'));
    }
    final name = reply?['name'];
    return Result.ok(
      PrintJob.fromTrusted(
        webViewId: intent.webViewId,
        id: id,
        name: name is String && name.isNotEmpty ? name : intent.jobName,
        state: state,
      ),
    );
  });

  Future<Result<PdfDocument, AppFailure>> _createPdfImpl(
    CreatePdfIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('createPdf', intent.webViewId, () async {
    final options = _pdfOptions(
      pageWidth: intent.pageWidth,
      pageHeight: intent.pageHeight,
      marginTop: intent.marginTop,
      marginRight: intent.marginRight,
      marginBottom: intent.marginBottom,
      marginLeft: intent.marginLeft,
      background: intent.background,
    );
    if (options.isErr) return Result.err(options.errorOrNull!);
    final result = await _host.createPdf(
      intent.webViewId,
      jsonEncode(options.valueOrNull!.toWire()),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    final bytes = _bytesOf(reply?['bytes']);
    final pageCount = _intOf(reply?['pageCount']);
    if (bytes == null || bytes.isEmpty || pageCount == null || pageCount < 1) {
      return Result.err(_invalidRequest('createPdf returned no PDF'));
    }
    return Result.ok(
      PdfDocument.fromTrusted(
        bytes: List<int>.unmodifiable(bytes),
        pageCount: pageCount,
      ),
    );
  });

  Future<Result<Screenshot, AppFailure>> _captureScreenshotImpl(
    CaptureScreenshotIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('captureScreenshot', intent.webViewId, () async {
    final hasX = intent.x != null;
    final hasY = intent.y != null;
    final hasWidth = intent.width != null;
    final hasHeight = intent.height != null;
    final anyRegion = hasX || hasY || hasWidth || hasHeight;
    if (anyRegion && !(hasX && hasY && hasWidth && hasHeight)) {
      return Result.err(
        _invalidRequest('a capture region needs x, y, width and height'),
      );
    }
    if (hasWidth && (intent.width! <= 0 || intent.height! <= 0)) {
      return Result.err(_invalidRequest('a capture region must be positive'));
    }
    if (hasX && (intent.x! < 0 || intent.y! < 0)) {
      return Result.err(_invalidRequest('a capture region cannot be negative'));
    }
    final result = await _host.captureScreenshot(
      intent.webViewId,
      x: intent.x,
      y: intent.y,
      width: intent.width,
      height: intent.height,
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    final bytes = _bytesOf(reply?['bytes']);
    final width = _intOf(reply?['width']);
    final height = _intOf(reply?['height']);
    if (bytes == null ||
        bytes.isEmpty ||
        width == null ||
        height == null ||
        width <= 0 ||
        height <= 0) {
      return Result.err(_invalidRequest('captureScreenshot returned no image'));
    }
    return Result.ok(
      Screenshot.fromTrusted(
        bytes: List<int>.unmodifiable(bytes),
        width: width,
        height: height,
      ),
    );
  });

  Future<Result<WebArchive, AppFailure>> _saveWebArchiveImpl(
    SaveWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('saveWebArchive', intent.webViewId, () async {
    final result = await _host.saveWebArchive(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    final bytes = _bytesOf(reply?['bytes']);
    if (bytes == null || bytes.isEmpty) {
      return Result.err(_invalidRequest('saveWebArchive returned no archive'));
    }
    final mimeType = reply?['mimeType'];
    return Result.ok(
      WebArchive.fromTrusted(
        bytes: List<int>.unmodifiable(bytes),
        mimeType: mimeType is String && mimeType.isNotEmpty
            ? mimeType
            : 'application/x-webarchive',
      ),
    );
  });

  Future<Result<WebViewHandle, AppFailure>> _openWebArchiveImpl(
    OpenWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('openWebArchive', intent.webViewId, () async {
    if (intent.data.isEmpty) {
      return Result.err(_invalidRequest('an archive cannot be empty'));
    }
    if (intent.mimeType.trim().isEmpty) {
      return Result.err(_invalidRequest('an archive needs a mime type'));
    }
    final result = await _host.openWebArchive(
      intent.webViewId,
      base64Encode(intent.data),
      intent.mimeType,
    );
    return result.isErr
        ? Result.err(result.errorOrNull!)
        : Result.ok(WebViewHandle.fromTrusted(id: intent.webViewId));
  });

  Future<Result<FindSession, AppFailure>> _findInPageImpl(
    FindInPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('findInPage', intent.webViewId, () async {
    if (intent.query.isEmpty) {
      final cleared = await _host.clearFind(intent.webViewId);
      if (cleared.isErr) return Result.err(cleared.errorOrNull!);
      return Result.ok(
        FindSession.fromTrusted(query: '', matchCount: 0, activeIndex: -1),
      );
    }
    final result = await _host.findInPage(intent.webViewId, intent.query);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return _findSession(intent.query, result.valueOrNull);
  });

  Future<Result<FindSession, AppFailure>> _findNextImpl(
    FindNextIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run(
    'findNext',
    intent.webViewId,
    () async => _findResult(await _host.findNext(intent.webViewId)),
  );

  Future<Result<FindSession, AppFailure>> _findPreviousImpl(
    FindPreviousIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run(
    'findPrevious',
    intent.webViewId,
    () async => _findResult(await _host.findPrevious(intent.webViewId)),
  );

  Future<Result<FindSession, AppFailure>> _clearFindImpl(
    ClearFindIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('clearFind', intent.webViewId, () async {
    final result = await _host.clearFind(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      FindSession.fromTrusted(query: '', matchCount: 0, activeIndex: -1),
    );
  });

  Future<Result<MediaCaptureState, AppFailure>> _stopMediaCaptureImpl(
    StopMediaCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('stopMediaCapture', intent.webViewId, () async {
    final result = await _host.stopMediaCapture(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    return Result.ok(
      MediaCaptureStopped.fromTrusted(
        camera: reply?['camera'] == true,
        microphone: reply?['microphone'] == true,
      ),
    );
  });

  /// Decodes a raw find reply, keeping its match invariants.
  Result<FindSession, AppFailure> _findResult(Result<Object?, AppFailure> raw) {
    if (raw.isErr) return Result.err(raw.errorOrNull!);
    return _findSession(null, raw.valueOrNull);
  }

  /// Builds a [FindSession] from a raw host reply.
  ///
  /// A missing or negative count is malformed; the active index is pinned to
  /// the match range so `matchCount == 0` always means no active match.
  Result<FindSession, AppFailure> _findSession(String? query, Object? raw) {
    final map = _mapOf(raw);
    final count = _intOf(map?['matchCount']);
    if (count == null || count < 0) {
      return Result.err(_invalidRequest('find returned no match count'));
    }
    final reportedQuery = map?['query'];
    final active = _intOf(map?['activeIndex']);
    return Result.ok(
      FindSession.fromTrusted(
        query: reportedQuery is String ? reportedQuery : (query ?? ''),
        matchCount: count,
        activeIndex: count == 0
            ? -1
            : (active == null || active < 0 || active >= count ? 0 : active),
      ),
    );
  }

  /// Validates page metrics and builds their value object (FR-009).
  Result<PdfOptions, AppFailure> _pdfOptions({
    required double pageWidth,
    required double pageHeight,
    required double marginTop,
    required double marginRight,
    required double marginBottom,
    required double marginLeft,
    required bool background,
  }) {
    if (!pageWidth.isFinite ||
        !pageHeight.isFinite ||
        pageWidth <= 0 ||
        pageHeight <= 0) {
      return Result.err(_invalidRequest('page size must be positive'));
    }
    for (final margin in <double>[
      marginTop,
      marginRight,
      marginBottom,
      marginLeft,
    ]) {
      if (!margin.isFinite || margin < 0) {
        return Result.err(_invalidRequest('margins cannot be negative'));
      }
    }
    return Result.ok(
      PdfOptions.fromTrusted(
        pageSize: PdfPageSize.fromTrusted(width: pageWidth, height: pageHeight),
        margins: PdfMargins.fromTrusted(
          top: marginTop,
          right: marginRight,
          bottom: marginBottom,
          left: marginLeft,
        ),
        background: background,
      ),
    );
  }

  /// Decodes one print job state from a name or a tagged map.
  PrintJobState? _printStateOf(Object? raw) {
    if (raw is PrintJobState) return raw;
    final map = raw is Map ? raw.cast<Object?, Object?>() : null;
    final name = raw is String ? raw : map?['state'] ?? map?['kind'];
    switch (name) {
      case 'queued':
        return PrintJobQueued();
      case 'printing':
        return PrintJobPrinting();
      case 'completed':
        return PrintJobCompleted();
      case 'failed':
        final code = map?['code'];
        final message = map?['message'];
        return PrintJobFailed.fromTrusted(
          code: code is String ? code : 'webview.unknown',
          message: message is String ? message : 'The print job failed',
        );
    }
    return null;
  }

  Map<Object?, Object?>? _mapOf(Object? raw) =>
      raw is Map ? raw.cast<Object?, Object?>() : null;

  int? _intOf(Object? raw) => raw is num ? raw.toInt() : null;

  /// Decodes bytes as a base64 string or a list of byte values.
  List<int>? _bytesOf(Object? raw) {
    if (raw is String) {
      try {
        return base64Decode(raw);
      } on FormatException {
        return null;
      }
    }
    if (raw is List) {
      final bytes = <int>[];
      for (final value in raw) {
        if (value is! int || value < 0 || value > 255) return null;
        bytes.add(value);
      }
      return bytes;
    }
    return null;
  }
}
