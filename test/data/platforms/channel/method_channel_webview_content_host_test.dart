
  test('history and page-info operations send their envelopes', () async {
    final ops = <String>[];
    final payloads = <String, Map<Object?, Object?>>{};
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = (call.arguments as Map).cast<Object?, Object?>();
      ops.add(args['op'] as String);
      payloads[args['op'] as String] =
          (args['payload'] as Map).cast<Object?, Object?>();
      return {'ok': true, 'value': null};
    });
    final h = host();
    await h.goToHistoryEntry('w1', 3);
    await h.readWebHistory('w1');
    await h.reloadFromOrigin('w1');
    await h.readPageInfo('w1');
    expect(ops, [
      'goToHistoryEntry',
      'readWebHistory',
      'reloadFromOrigin',
      'readPageInfo',
    ]);
    expect(payloads['goToHistoryEntry'], {'webViewId': 'w1', 'index': 3});
    expect(payloads['readWebHistory'], {'webViewId': 'w1'});
  });
