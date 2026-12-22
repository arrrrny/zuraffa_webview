import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:web/web.dart' as web;

import '../../../domain/entities/context_menu_entry/context_menu_entry.dart';
import '../../../domain/entities/content_blocker_rule/content_blocker_rule.dart';
import '../../../domain/entities/dropped_file/dropped_file.dart';
import '../../../domain/entities/embedded_view_size/embedded_view_size.dart';
import '../../../domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import '../../../domain/entities/navigation_state/navigation_state.dart';
import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/entities/trace_event/trace_event.dart';
import '../../../domain/entities/user_script/user_script.dart';
import '../../../domain/entities/web_notification/web_notification.dart';
import '../../../domain/entities/web_view_event/web_view_event.dart';
import '../base_href.dart';
import '../webview_content_host.dart';
import 'dom/cookie_header.dart';
import 'dom/dom_view_teardown.dart';
import 'web_webview_capabilities.dart';

part 'dom/dom_web_content_host_operations.dart';
part 'dom/dom_web_content_host_unsupported.dart';
part 'dom/dom_web_view.dart';

/// The real iframe-backed [WebViewContentHost] for Flutter Web.
///
/// It is deliberately thin: it owns iframe elements and translates browser
/// answers into typed results. Cross-origin access is a browser security
/// boundary, so it is reported as a typed `policyDenied` failure instead of
/// being swallowed. The Flutter widget layer decides where the iframe is
/// shown; this host only manages the element and its events.
///
/// The class is split across part files under `dom/`: the operations the
/// browser can serve, the ones it cannot, and the iframe-backed view.
final class DomWebViewContentHost extends _DomHostBase
    with _DomOperations, _DomUnsupportedOperations {
  DomWebViewContentHost({web.HTMLElement? container})
    : _container = container ?? _documentBody();

  /// The document body, or a clear [StateError] before one exists.
  static web.HTMLElement _documentBody() {
    final body = web.document.body;
    if (body == null) {
      throw StateError(
        'DomWebViewContentHost needs an explicit container before the '
        'document has a body',
      );
    }
    return body;
  }

  final web.HTMLElement _container;
  int _nextId = 0;

  @override
  PlatformCapabilities capabilities = webWebViewCapabilities();

  @override
  Future<Result<String, AppFailure>> createView({
    required String initialUrl,
    required String settingsJson,
    String profileId = 'default',
  }) async {
    final id = 'web-${_nextId++}';
    final iframe = web.HTMLIFrameElement()
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%';
    final view = _DomView(iframe: iframe);
    final onLoad = ((web.Event event) {
      if (view.events.isClosed) return;
      final state = _readState(iframe, id);
      if (state.isOk) {
        final s = state.valueOrNull!;
        view.events.add(
          NavigationStateChanged.fromTrusted(
            webViewId: id,
            state: s.copyWith(progress: 1, isLoading: false),
          ),
        );
      } else {
        final failure = state.errorOrNull!;
        view.events.add(
          LoadFailed.fromTrusted(
            webViewId: id,
            code: failure.code ?? 'webview.unknown',
            message: failure.message,
            statusCode: null,
            isMainFrame: true,
          ),
        );
      }
    }).toJS;

    view.onLoad = onLoad;
    iframe.addEventListener('load', onLoad);
    iframe.src = initialUrl;
    _container.append(iframe);
    _views[id] = view;
    return Result.ok(id);
  }

  @override
  Future<Result<void, AppFailure>> disposeView(String webViewId) async {
    final view = _views.remove(webViewId);
    if (view == null) return Result.ok(null);
    await view.dispose();
    return Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> navigate(
    String webViewId,
    Uri uri, {
    String method = 'GET',
    Map<String, String> headers = const <String, String>{},
    String? body,
  }) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    if (method.toUpperCase() != 'GET' ||
        headers.isNotEmpty ||
        (body != null && body.isNotEmpty)) {
      return Result.err(_unsupported('navigate'));
    }
    view.iframe.src = uri.toString();
    return Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> loadHtml(
    String webViewId,
    String html, {
    Uri? baseUri,
  }) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    view.iframe.srcdoc =
        (baseUri == null ? html : withBaseHref(html, baseUri)).toJS;
    return Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> applySettings(
    String webViewId,
    String changedSettingsJson,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.err(_unsupported('applySettings'));
  }

  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.err(_unsupported('addUserScript'));
  }

  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.err(_unsupported('removeUserScript'));
  }

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      _views[webViewId]?.events.stream ?? const Stream<WebViewEvent>.empty();
}

/// The state and typed failure vocabulary shared by the host's parts.
///
/// The mixins only see this base: the views map they drive and the failure
/// constructors they answer with.
abstract base class _DomHostBase implements WebViewContentHost {
  final Map<String, _DomView> _views = <String, _DomView>{};

  AppFailure _unsupported(String operation) => AppFailure.unexpected(
    message: 'The Web host does not support $operation',
    code: 'webview.unsupported',
  );

  AppFailure _invalidRequest(String message) =>
      AppFailure.unexpected(message: message, code: 'webview.invalidRequest');

  AppFailure _crossOrigin() => AppFailure.policyDenied(
    message: 'The page is cross-origin: the browser sandbox denies this access',
    code: 'webview.crossOrigin',
  );

  AppFailure _scriptError(Object error) => AppFailure.unexpected(
    message: 'JavaScript evaluation failed: $error',
    code: 'webview.javascriptException',
  );

  AppFailure _gone() => AppFailure.conflict(
    message: 'The WebView has been disposed',
    code: 'webview.disposed',
  );
}
