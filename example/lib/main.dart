import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

void main() => runApp(const ExampleApp());

/// The adapter for the running platform, or null where none is installed yet.
WebViewPlatformPort? adapterForPlatform() {
  if (defaultTargetPlatform == TargetPlatform.iOS) return createIosWebViewAdapter();
  if (defaultTargetPlatform == TargetPlatform.macOS) return createMacosWebViewAdapter();
  return null;
}

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'zuraffa_webview demo',
    home: const WebViewDemoPage(),
  );
}

/// Drives one headless view: open, load, read state, dispose.
class WebViewDemoPage extends StatefulWidget {
  const WebViewDemoPage({super.key});

  @override
  State<WebViewDemoPage> createState() => _WebViewDemoPageState();
}

class _WebViewDemoPageState extends State<WebViewDemoPage> {
  WebViewController? _controller;
  String _status = 'No view';
  String _url = 'https://example.com';

  WebViewPlatformPort? get _adapter => adapterForPlatform();

  Future<void> _open() async {
    final adapter = _adapter;
    if (adapter == null) {
      setState(() => _status = 'No adapter for this platform yet');
      return;
    }
    final created = await WebViewController.create(
      port: adapter,
      runner: ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'example',
      ),
    );
    setState(() {
      _controller = created.valueOrNull;
      _status = created.isOk
          ? 'Opened ${created.valueOrNull!.handle.id}'
          : 'Open failed: ${created.errorOrNull!.message}';
    });
  }

  Future<void> _load() async {
    final controller = _controller;
    if (controller == null) return;
    final result = await controller.loadRequest(uri: _url);
    setState(() => _status = result.isOk ? 'Loading $_url' : 'Load failed: ${result.errorOrNull!.message}');
  }

  Future<void> _readState() async {
    final controller = _controller;
    if (controller == null) return;
    final result = await controller.readNavigationState();
    final state = result.valueOrNull;
    setState(() {
      _status = result.isOk
          ? 'url=${state!.url} title=${state.title} progress=${state.progress}'
          : 'Read failed: ${result.errorOrNull!.message}';
    });
  }

  Future<void> _dispose() async {
    final controller = _controller;
    if (controller == null) return;
    final result = await controller.dispose();
    setState(() {
      _controller = null;
      _status = result.isOk ? 'Disposed' : 'Dispose failed: ${result.errorOrNull!.message}';
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('zuraffa_webview')),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            decoration: const InputDecoration(labelText: 'URL'),
            controller: TextEditingController(text: _url),
            onChanged: (value) => _url = value,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              FilledButton(onPressed: _open, child: const Text('Open')),
              FilledButton(onPressed: _load, child: const Text('Load')),
              FilledButton(onPressed: _readState, child: const Text('Read state')),
              FilledButton(onPressed: _dispose, child: const Text('Dispose')),
            ],
          ),
          const SizedBox(height: 16),
          Text(_status),
        ],
      ),
    ),
  );
}
