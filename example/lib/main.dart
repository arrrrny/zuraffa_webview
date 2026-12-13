import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) =>
      MaterialApp(title: 'zuraffa_webview demo', home: const WebViewDemoPage());
}

/// An embedded WebView with a URL bar and the navigation toolbar.
class WebViewDemoPage extends StatefulWidget {
  const WebViewDemoPage({super.key});

  @override
  State<WebViewDemoPage> createState() => _WebViewDemoPageState();
}

class _WebViewDemoPageState extends State<WebViewDemoPage> {
  final ZfaTaskRunner _runner = ZfaTaskRunner(
    storage: InMemoryTaskStorage(),
    ownerId: 'example',
  );
  final TextEditingController _url = TextEditingController(
    text: 'https://flutter.dev',
  );
  WebViewPlatformPort? _port;
  WebViewController? _controller;
  String _status = 'No view';

  @override
  void initState() {
    super.initState();
    unawaited(_open());
  }

  @override
  void dispose() {
    _controller?.navigationState.removeListener(_onState);
    unawaited(_controller?.dispose());
    _url.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    final port = createWebViewAdapterForPlatform();
    if (port == null) {
      setState(() => _status = 'No adapter for this platform yet');
      return;
    }
    final created = await WebViewController.create(
      port: port,
      runner: _runner,
      initialUrl: _url.text,
    );
    if (!mounted) {
      await created.valueOrNull?.dispose();
      return;
    }
    setState(() {
      _port = port;
      _controller = created.valueOrNull;
      _status = created.isOk
          ? 'Opened ${created.valueOrNull!.handle.id}'
          : 'Open failed: ${created.errorOrNull!.message}';
    });
    _controller?.navigationState.addListener(_onState);
  }

  void _onState() {
    final state = _controller!.navigationState.value;
    setState(() {
      final url = state.url;
      if (url != null) _url.text = url.toString();
      _status =
          '${state.isLoading ? 'Loading' : 'Idle'} '
          '${(state.progress * 100).round()}% ${state.title ?? ''}';
    });
  }

  Future<void> _run(Future<Object?> Function(WebViewController) action) async {
    final controller = _controller;
    if (controller == null) return;
    await action(controller);
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final port = _port;
    return Scaffold(
      appBar: AppBar(title: const Text('zuraffa_webview')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: _url,
              decoration: const InputDecoration(
                labelText: 'URL',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) =>
                  _run((controller) => controller.loadRequest(uri: _url.text)),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: 'Back',
                onPressed: controller == null
                    ? null
                    : () => _run((controller) => controller.goBack()),
                icon: const Icon(Icons.arrow_back),
              ),
              IconButton(
                tooltip: 'Forward',
                onPressed: controller == null
                    ? null
                    : () => _run((controller) => controller.goForward()),
                icon: const Icon(Icons.arrow_forward),
              ),
              IconButton(
                tooltip: 'Reload',
                onPressed: controller == null
                    ? null
                    : () => _run((controller) => controller.reload()),
                icon: const Icon(Icons.refresh),
              ),
              IconButton(
                tooltip: 'Stop',
                onPressed: controller == null
                    ? null
                    : () => _run((controller) => controller.stopLoading()),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          Expanded(
            child: controller == null || port == null
                ? Center(child: Text(_status))
                : WebView(controller: controller, port: port, runner: _runner),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(_status, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
