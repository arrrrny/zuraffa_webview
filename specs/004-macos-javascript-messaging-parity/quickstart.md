# Quickstart: JavaScript and messaging

```dart
final controller = (await WebViewController.create(
  port: adapter,
  runner: runner,
)).valueOrNull!;

// Async evaluation with arguments - the function is called, its promise awaited.
final sum = await controller.evaluateJavaScript(
  script: 'async (a, b) => { await new Promise(r => setTimeout(r, 1)); return a + b; }',
  arguments: [1, 2],
);
// sum.valueOrNull is JavaScriptNumber(3). A throw is JavaScriptException
// with the JS message and stack.

// A handler: the payload arrives decoded, the reply resolves the page promise.
await controller.registerJavaScriptHandler(
  name: 'save',
  onMessage: (payload) async => {'saved': payload},
);

// Injection from a string, an asset or a URL.
await controller.injectStyleSheet(
  content: StringInjection.fromTrusted(content: 'body { background: #fff; }'),
  injectionTime: const DocumentEnd(),
);
await controller.injectJavaScript(
  content: AssetInjection.fromTrusted(assetPath: 'assets/boot.js'),
);

// A group is installed and removed as one unit.
await controller.addUserScriptGroup(
  UserScriptGroup.fromTrusted(
    id: 'bootstrap',
    injectionTime: const DocumentStart(),
    forMainFrameOnly: true,
    scripts: [UrlInjection.fromTrusted(url: 'https://cdn.example/app.js')],
    styles: [StringInjection.fromTrusted(content: 'h1 { color: teal; }')],
  ),
);
await controller.removeUserScriptGroup('bootstrap');

// Messaging.
controller.webMessages.listen((message) {
  // message.channelId, message.dataJson, message.sourceOrigin, message.sourceFrameId
});
final channel = await controller.createWebMessageChannel();
await controller.postWebMessage(channelId: channel.valueOrNull!.id, data: {'ping': 1});
await controller.closeWebMessageChannel(channelId: channel.valueOrNull!.id);
```

On the page:

```html
<script>
  window.zuraffaWebview.onMessage('channel-1', (data) => console.log('app said', data));
  window.zuraffaWebview.postMessage('channel-1', {hello: 'app'});
  window.zuraffaWebview.callHandler('save', {name: 'x'}).then(console.log);
</script>
```

URL injection needs a transport:

```dart
createMacosWebViewAdapter(
  injectionResolver: InjectionContentResolver(fetch: myFetcher),
);
```
