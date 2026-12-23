@TestOn('browser')
library;

import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:flutter_test/flutter_test.dart';
import 'package:web/web.dart' as web;
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/web/dom_web_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';

import '../helpers/platform_parity_matrix.dart';
import '../helpers/platform_port_contract.dart';
import '../helpers/web_adapter_harness.dart';

void main() {
  late web.HTMLDivElement container;
  late DomWebViewContentHost host;

  setUp(() {
    container = web.document.createElement('div') as web.HTMLDivElement;
    web.document.body?.append(container);
    host = DomWebViewContentHost(container: container);
  });

  tearDown(() {
    container.remove();
  });

  test('a same-origin view reports its navigation state', () async {
    final created = await host.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;

    final state = await host.readNavigationState(id);

    expect(state.isOk, isTrue);
    expect(state.valueOrNull?.url, Uri.parse('about:blank'));
    await host.disposeView(id);
  });

  test('a cross-origin view reports a typed policy failure', () async {
    final created = await host.createView(
      initialUrl: 'data:text/html,<p>hi</p>',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;
    // Wait for the document to commit, so the opaque origin is in effect.
    await host.eventsOf(id).first.timeout(const Duration(seconds: 10));

    final state = await host.readNavigationState(id);

    expect(state.isErr, isTrue);
    expect(state.errorOrNull?.code, 'webview.crossOrigin');
    await host.disposeView(id);
  });

  test('on a cross-origin view storage and script are refused', () async {
    final created = await host.createView(
      initialUrl: 'data:text/html,<p>hi</p>',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;
    await host.eventsOf(id).first.timeout(const Duration(seconds: 10));

    final storage = await host.writeStorage(id, 'local', {'k': 'v'});
    final script = await host.evaluateJavaScript(id, '1');
    final cookies = await host.readCookies(id, Uri.parse('https://a.test/'));
    final setCookie = await host.setCookie(id, {'name': 'n', 'value': 'v'});

    expect(storage.errorOrNull?.code, 'webview.crossOrigin');
    expect(script.errorOrNull?.code, 'webview.crossOrigin');
    expect(cookies.errorOrNull?.code, 'webview.crossOrigin');
    expect(setCookie.errorOrNull?.code, 'webview.crossOrigin');
    await host.disposeView(id);
  });

  test('on a same-origin view storage and script succeed', () async {
    final created = await host.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;

    final storage = await host.writeStorage(id, 'local', {'k': 'v'});
    final read = await host.readStorage(id, 'local');
    final script = await host.evaluateJavaScript(id, '1 + 1');

    expect(storage.isOk, isTrue);
    expect(read.valueOrNull.toString(), contains('v'));
    expect(script.valueOrNull, 2);
    await host.disposeView(id);
  });

  test('navigate updates the frame and dispose removes it', () async {
    final created = await host.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;
    expect(container.querySelectorAll('iframe').length, 1);

    final navigated = await host.navigate(id, Uri.parse('about:blank?step=2'));
    final disposed = await host.disposeView(id);
    final second = await host.disposeView(id);

    expect(navigated.isOk, isTrue);
    expect(disposed.isOk, isTrue);
    expect(second.isOk, isTrue);
    expect(container.querySelectorAll('iframe').length, 0);
  });

  test('navigate refuses a method, headers or body it cannot honor', () async {
    final created = await host.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;

    final post = await host.navigate(
      id,
      Uri.parse('https://a.test/'),
      method: 'POST',
      body: 'a=1',
    );
    final headers = await host.navigate(
      id,
      Uri.parse('https://a.test/'),
      headers: {'x': 'y'},
    );

    expect(post.errorOrNull?.code, 'webview.unsupported');
    expect(headers.errorOrNull?.code, 'webview.unsupported');
    await host.disposeView(id);
  });

  test('loadHtml escapes the base URI into the base tag', () async {
    final created = await host.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;

    await host.loadHtml(
      id,
      '<p>hi</p>',
      baseUri: Uri.parse("https://a.test/?q='&x=<1>"),
    );

    final iframe = container.querySelector('iframe') as web.HTMLIFrameElement;
    expect(
      iframe.srcdoc,
      '<base href="https://a.test/?q=&#39;&amp;x=%3C1%3E"><p>hi</p>',
    );
    await host.disposeView(id);
  });

  test('loadHtml keeps the doctype leading and injects into head', () async {
    final created = await host.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;

    await host.loadHtml(
      id,
      '<!DOCTYPE html><html><head><title>t</title></head><body></body></html>',
      baseUri: Uri.parse('https://a.test/base/'),
    );

    final iframe = container.querySelector('iframe') as web.HTMLIFrameElement;
    expect(iframe.srcdoc, startsWith('<!DOCTYPE html>'));
    expect(iframe.srcdoc, contains('<head><base href="https://a.test/base/">'));
    await host.disposeView(id);
  });

  test('loadHtml keeps an existing base element', () async {
    final created = await host.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;
    const html =
        '<!DOCTYPE html><html><head>'
        '<base href="https://existing/"></head></html>';

    await host.loadHtml(id, html, baseUri: Uri.parse('https://a.test/base/'));

    final iframe = container.querySelector('iframe') as web.HTMLIFrameElement;
    expect(iframe.srcdoc, html);
    await host.disposeView(id);
  });

  test('disposeView closes the events when the iframe detach throws', () async {
    final created = await host.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;
    final iframe = container.querySelector('iframe') as web.HTMLIFrameElement;
    var removedListener = false;
    iframe.setProperty(
      'removeEventListener'.toJS,
      ((String type, JSFunction listener) => removedListener = true).toJS,
    );
    void throwDetach() => throw StateError('detach failed');
    iframe.setProperty('remove'.toJS, throwDetach.toJS);
    final eventsClosed = expectLater(host.eventsOf(id), emitsDone);

    await expectLater(host.disposeView(id), throwsA(isA<Object>()));

    expect(removedListener, isTrue);
    await eventsClosed;
  });

  test(
    'a JS syntax or runtime error is not reported as cross-origin',
    () async {
      final created = await host.createView(
        initialUrl: 'about:blank',
        settingsJson: '{}',
      );
      final id = created.valueOrNull!;

      final syntax = await host.evaluateJavaScript(id, 'this is not js');
      final runtime = await host.evaluateJavaScript(id, 'missingFunction()');

      expect(syntax.isErr, isTrue);
      expect(syntax.errorOrNull?.code, isNot('webview.crossOrigin'));
      expect(runtime.isErr, isTrue);
      expect(runtime.errorOrNull?.code, isNot('webview.crossOrigin'));
      await host.disposeView(id);
    },
  );

  test('dispose closes the view events', () async {
    final created = await host.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );
    final id = created.valueOrNull!;
    var done = false;
    host.eventsOf(id).listen((_) {}, onDone: () => done = true);

    await host.disposeView(id);
    await Future<void>.delayed(Duration.zero);

    expect(done, isTrue);
  });

  test('an unknown view is refused with webview.disposed', () async {
    final state = await host.readNavigationState('ghost');

    expect(state.isErr, isTrue);
    expect(state.errorOrNull?.code, 'webview.disposed');
  });

  test('the descriptor is honest about the iframe limits', () {
    expect(host.capabilities.supportedOperations, contains('loadRequest'));
    expect(host.capabilities.supportsBridge, isFalse);
    expect(host.capabilities.supportsCapture, isFalse);
  });

  // The same port contract the VM runs, compiled to JavaScript.
  runPlatformPortContract('Web adapter in a browser', WebAdapterHarness.new);

  // The parity matrix over the REAL DOM host, not a fake: the descriptor must
  // match what the host actually serves, and the host must not serve more than
  // it declares.
  runPlatformParityMatrix('Web DOM host', DomHostHarness.new);
}

/// The parity matrix over the real [DomWebViewContentHost].
///
/// [platformCalls] is unobservable here: the host is the platform itself, so
/// there is no boundary to count at. Descriptor/behavior agreement is still
/// pinned row by row.
final class DomHostHarness implements PortHarness {
  DomHostHarness() {
    _container = web.document.createElement('div') as web.HTMLDivElement;
    web.document.body?.append(_container);
    _adapter = HostWebViewAdapter(DomWebViewContentHost(container: _container));
  }

  late final web.HTMLDivElement _container;
  late final HostWebViewAdapter _adapter;

  @override
  WebViewPlatformPort get port => _adapter;

  @override
  int? get platformCalls => null;

  @override
  void emit(WebViewEvent event) =>
      throw UnsupportedError('the real web host emits its own events');

  @override
  Future<void> close() async => _container.remove();
}
