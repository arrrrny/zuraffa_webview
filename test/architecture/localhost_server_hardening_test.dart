import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Regression for arrrrny/zuraffa_webview#154: the native loopback file
/// servers leaked connections, served requests on the main thread, read whole
/// files into memory and let a peer hold a thread or a buffer forever.
///
/// The native hosts cannot run on this host, so the behavior is pinned at the
/// source level, the same way the page-bridge shims are pinned: each rule the
/// issue states must be present in each host's `LocalhostServer`.
const Map<String, String> _sources = {
  'iOS': 'ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost.swift',
  'macOS':
      'macos/zuraffa_webview/Sources/zuraffa_webview/LocalhostServer.swift',
  'Android': 'android/src/main/kotlin/dev/zuraffa/zuraffa_webview/AndroidLocalhostServer.kt',
};

const List<String> _swiftHosts = ['iOS', 'macOS'];

/// The balanced-brace body of the construct starting at [marker] in [source].
String _bracedBody(String source, String marker) {
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('no "$marker"');
  final open = source.indexOf('{', start);
  if (open == -1) throw StateError('$marker has no body');
  var depth = 0;
  for (var index = open; index < source.length; index++) {
    final char = source[index];
    if (char == '{') depth++;
    if (char == '}') {
      depth--;
      if (depth == 0) return source.substring(start, index + 1);
    }
  }
  throw StateError('$marker is unterminated');
}

/// The balanced-brace body of the `LocalhostServer` class in [source].
String _localhostServer(String source, String platform) {
  const marker = 'class LocalhostServer';
  try {
    return _bracedBody(source, marker);
  } on StateError {
    throw StateError('$platform declares no LocalhostServer');
  }
}

void main() {
  late Map<String, String> servers;
  late Map<String, String> sources;

  setUpAll(() {
    sources = {
      for (final entry in _sources.entries)
        entry.key: File(entry.value).readAsStringSync(),
    };
    servers = {
      for (final entry in sources.entries)
        entry.key: _localhostServer(entry.value, entry.key),
    };
  });

  for (final platform in _swiftHosts) {
    group('$platform LocalhostServer (issue #154)', () {
      test('drops a connection when it closes or fails', () {
        final server = servers[platform]!;
        expect(server, contains('.stateUpdateHandler'));
        expect(server, contains('case .cancelled, .failed:'));
        expect(
          server,
          contains(r'connections.removeAll { $0 === connection }'),
        );
      });

      test('serves and reads files off the main thread', () {
        final server = servers[platform]!;
        expect(server, isNot(contains('.main')));
        expect(server, contains('DispatchQueue(label:'));
      });

      test('caps the request header and times a read out', () {
        final server = servers[platform]!;
        expect(server, contains('maxHeaderBytes = 16 * 1024'));
        expect(server, contains('buffer.count > Self.maxHeaderBytes'));
        expect(
          server,
          contains('asyncAfter(deadline: .now() + Self.readTimeout'),
        );
      });

      test('bounds the whole request and the connection count', () {
        final server = servers[platform]!;
        // A one-shot deadline, armed once per connection, so a trickling
        // peer cannot push it forward like the idle timeout.
        expect(
          server,
          contains('requestTimeout = DispatchTimeInterval.seconds('),
        );
        expect(server, contains('maxConnections'));
        expect(server, contains('armDeadline(for: connection)'));
        expect(
          server,
          contains('deadlines.removeValue(forKey: ObjectIdentifier('),
        );
      });

      test('tears down on its serial queue', () {
        final server = servers[platform]!;
        // stop() must not touch listener/pending from the caller's thread.
        expect(server, contains('func stop() {\n    queue.async {'));
        // deinit runs after weak references are nil: cancel synchronously.
        expect(server, contains('deinit {\n    listener?.cancel()'));
      });

      test('rejects a bad method and bad percent-encoding', () {
        final server = servers[platform]!;
        expect(server, contains('"HTTP/1.1 405 Method Not Allowed'));
        expect(server, contains('"HTTP/1.1 400 Bad Request'));
        expect(server, contains('let headOnly = method == "HEAD"'));
      });

      test('streams a file instead of loading it whole', () {
        final server = servers[platform]!;
        expect(server, isNot(contains('contents(atPath:')));
        expect(server, contains('FileHandle(forReadingAtPath:'));
        expect(server, contains('readData(ofLength:'));
      });
    });
  }

  test('macOS start awaits the listener instead of reading its port', () {
    final server = servers['macOS']!;
    expect(
      server,
      contains(
        'func start(completion: @escaping (Result<UInt16, Error>) -> Void)',
      ),
    );
    expect(server, contains('case .ready:'));
    expect(server, contains('case .failed(let error):'));
    expect(
      server,
      isNot(
        contains('if let actual = listener.port?.rawValue { port = actual }'),
      ),
    );
    expect(
      File(
        'macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+PlatformServicesAndMedia.swift',
      ).readAsStringSync(),
      contains('server.start { [weak self, weak server] outcome in'),
    );
    // The start completion runs on LocalhostServer's serial queue:
    // FlutterResult is platform-thread-only, so every reply hops to main.
    expect(
      _bracedBody(
        File(
          'macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+PlatformServicesAndMedia.swift',
        ).readAsStringSync(),
        'func opStartLocalhostServer',
      ),
      contains('DispatchQueue.main.async'),
    );
  });

  group('Android LocalhostServer (issue #154)', () {
    test('bounds queued work and closes every discarded socket', () {
      final server = servers['Android']!;
      // A fixed pool over an unbounded queue is not a bound: the queue is
      // capped and a rejected connection is closed at once.
      expect(server, contains('ThreadPoolExecutor('));
      expect(server, contains('ArrayBlockingQueue'));
      expect(server, contains('RejectedExecutionHandler'));
      expect(server, isNot(contains('Executors.newFixedThreadPool(')));
      // shutdownNow() discards queued runnables without running their
      // connection.use block, so stop() closes them itself.
      expect(server, contains('executor?.shutdownNow()'));
      expect(server, contains('queued?.forEach'));
      expect(server, isNot(contains('Thread { serve(connection) }')));
    });

    test('times a connection out and caps the request line', () {
      final server = servers['Android']!;
      expect(server, contains('socket.soTimeout = SOCKET_TIMEOUT_MS'));
      expect(server, contains('MAX_REQUEST_LINE = 16 * 1024'));
      expect(server, contains('line.length > MAX_REQUEST_LINE'));
    });

    test('checks the method and omits a HEAD body', () {
      final server = servers['Android']!;
      expect(server, contains('method != "GET" && method != "HEAD"'));
      expect(server, contains('"HTTP/1.1 405 Method Not Allowed'));
      expect(server, contains('val headOnly = method == "HEAD"'));
    });

    test('streams a file instead of reading it whole', () {
      final server = servers['Android']!;
      expect(server, isNot(contains('file.readBytes()')));
      expect(server, contains('copyTo(output)'));
    });

    test('keeps the java imports sorted', () {
      // The Android host is split across files (issue #118), so each import
      // lives in the file that owns its code and the ordering rule is
      // checked per file: every import block stays ASCII-sorted.
      final directory = Directory(
        'android/src/main/kotlin/dev/zuraffa/zuraffa_webview',
      );
      final files =
          directory
              .listSync()
              .whereType<File>()
              .where((file) => file.path.endsWith('.kt'))
              .toList()
            ..sort((a, b) => a.path.compareTo(b.path));
      expect(files, isNotEmpty);
      for (final file in files) {
        final imports = file
            .readAsLinesSync()
            .where((line) => line.startsWith('import '))
            .toList();
        expect(
          imports,
          orderedEquals(imports.toList()..sort()),
          reason: '${file.path} has an unsorted import block',
        );
      }
    });
  });
}
