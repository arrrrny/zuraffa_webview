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
  'macOS': 'macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+BridgeAndChannels.swift',
  'Android': 'android/src/main/kotlin/dev/zuraffa/zuraffa_webview/ZuraffaWebviewPlugin.kt',
};

const List<String> _swiftHosts = ['iOS', 'macOS'];

/// The balanced-brace body of the `LocalhostServer` class in [source].
String _localhostServer(String source, String platform) {
  const marker = 'class LocalhostServer';
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('$platform declares no LocalhostServer');
  final open = source.indexOf('{', start);
  if (open == -1) throw StateError('$platform: LocalhostServer has no body');
  var depth = 0;
  for (var index = open; index < source.length; index++) {
    final char = source[index];
    if (char == '{') depth++;
    if (char == '}') {
      depth--;
      if (depth == 0) return source.substring(start, index + 1);
    }
  }
  throw StateError('$platform: LocalhostServer is unterminated');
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
  });

  group('Android LocalhostServer (issue #154)', () {
    test('bounds its worker pool and shuts it down', () {
      final server = servers['Android']!;
      expect(server, contains('Executors.newFixedThreadPool('));
      expect(server, contains('executor?.shutdownNow()'));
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
  });
}
