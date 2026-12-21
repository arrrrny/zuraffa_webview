import AuthenticationServices
import Cocoa
import CryptoKit
import FlutterMacOS
import Network
import UserNotifications
import ObjectiveC
import Security
import WebKit
import UniformTypeIdentifiers

/// A minimal localhost HTTP file server backed by Network.framework.
///
/// It serves files under `root` with a content type derived from the
/// extension, answers 404 for a missing file, and releases its port on stop.
/// Every callback runs on `queue`, never on the main thread; a connection is
/// dropped once it closes, a request is bounded by a header cap and an idle
/// timeout, and a file is streamed in chunks.
final class LocalhostServer {
  let root: String
  private(set) var port: UInt16
  private var listener: NWListener?
  private var connections: [NWConnection] = []
  private var timeouts: [ObjectIdentifier: DispatchWorkItem] = [:]
  private var deadlines: [ObjectIdentifier: DispatchWorkItem] = [:]
  private var pending: ((Result<UInt16, Error>) -> Void)?

  private static let maxHeaderBytes = 16 * 1024
  private static let readTimeout = DispatchTimeInterval.seconds(10)
  private static let requestTimeout = DispatchTimeInterval.seconds(30)
  private static let maxConnections = 64
  private static let chunkBytes = 64 * 1024

  private let queue = DispatchQueue(label: "dev.zuraffa.localhost-server")

  init(root: String, port: UInt16) {
    self.root = root
    self.port = port
  }

  /// Starts the listener and answers once it is ready, with the bound port
  /// (an ephemeral request resolves here), or once it has failed to bind.
  /// Network.framework reports both asynchronously through the handler, so
  /// `port` is never read before the listener actually owns one.
  func start(completion: @escaping (Result<UInt16, Error>) -> Void) {
    let parameters = NWParameters.tcp
    parameters.allowLocalEndpointReuse = true
    parameters.requiredInterfaceType = .loopback
    let listener: NWListener
    do {
      listener = try NWListener(
        using: parameters, on: NWEndpoint.Port(rawValue: port) ?? .any)
    } catch {
      completion(.failure(error))
      return
    }
    pending = completion
    listener.newConnectionHandler = { [weak self] connection in
      self?.accept(connection)
    }
    listener.stateUpdateHandler = { [weak self] state in
      guard let self = self else { return }
      switch state {
      case .ready:
        if let actual = self.listener?.port?.rawValue { self.port = actual }
        self.settle(.success(self.port))
      case .failed(let error):
        self.listener?.cancel()
        self.listener = nil
        self.settle(.failure(error))
      default:
        break
      }
    }
    self.listener = listener
    listener.start(queue: queue)
  }

  /// Tears down on `queue`: `listener`, `pending` and every connection are
  /// only ever touched there, so a state change cannot race a double settle.
  func stop() {
    queue.async {
      self.listener?.cancel()
      self.listener = nil
      self.settle(.failure(NWError.posix(.ECANCELED)))
      self.timeouts.values.forEach { $0.cancel() }
      self.timeouts.removeAll()
      self.deadlines.values.forEach { $0.cancel() }
      self.deadlines.removeAll()
      self.connections.forEach { $0.cancel() }
      self.connections.removeAll()
    }
  }

  /// `deinit` runs after weak references are already nil, so it cannot hop
  /// onto `queue`: cancel synchronously instead.
  deinit {
    listener?.cancel()
    connections.forEach { $0.cancel() }
    timeouts.values.forEach { $0.cancel() }
    deadlines.values.forEach { $0.cancel() }
  }

  private func settle(_ outcome: Result<UInt16, Error>) {
    guard let completion = pending else { return }
    pending = nil
    completion(outcome)
  }

  private func accept(_ connection: NWConnection) {
    guard connections.count < Self.maxConnections else {
      // Bounded: a flood of peers is refused instead of growing forever.
      connection.cancel()
      return
    }
    connections.append(connection)
    connection.stateUpdateHandler = { [weak self, weak connection] state in
      switch state {
      case .cancelled, .failed:
        if let connection = connection { self?.drop(connection) }
      default:
        break
      }
    }
    connection.start(queue: queue)
    armDeadline(for: connection)
    receive(on: connection, buffer: Data())
  }

  private func drop(_ connection: NWConnection) {
    timeouts.removeValue(forKey: ObjectIdentifier(connection))?.cancel()
    deadlines.removeValue(forKey: ObjectIdentifier(connection))?.cancel()
    connections.removeAll { $0 === connection }
  }

  /// Arms the one-shot deadline for the whole request. Unlike the idle
  /// timeout it is never pushed forward, so a peer that trickles one byte at
  /// a time still loses the connection.
  private func armDeadline(for connection: NWConnection) {
    let identifier = ObjectIdentifier(connection)
    let work = DispatchWorkItem { [weak self, weak connection] in
      guard let self = self, let connection = connection else { return }
      self.deadlines.removeValue(forKey: identifier)
      connection.cancel()
      self.drop(connection)
    }
    deadlines[identifier] = work
    queue.asyncAfter(deadline: .now() + Self.requestTimeout, execute: work)
  }

  /// (Re)arms the idle timeout of one connection: every read and every chunk
  /// send pushes it forward, so only a peer that stops making progress is cut.
  private func armTimeout(for connection: NWConnection) {
    let identifier = ObjectIdentifier(connection)
    timeouts.removeValue(forKey: identifier)?.cancel()
    let work = DispatchWorkItem { [weak self, weak connection] in
      guard let self = self, let connection = connection else { return }
      self.timeouts.removeValue(forKey: identifier)
      connection.cancel()
      self.drop(connection)
    }
    timeouts[identifier] = work
    queue.asyncAfter(deadline: .now() + Self.readTimeout, execute: work)
  }

  private func receive(on connection: NWConnection, buffer: Data) {
    armTimeout(for: connection)
    connection.receive(minimumIncompleteLength: 1, maximumLength: 65536) {
      [weak self] data, _, isComplete, error in
      guard let self = self else { return }
      var buffer = buffer
      if let data = data { buffer.append(data) }
      if buffer.count > Self.maxHeaderBytes {
        self.send(
          on: connection,
          header:
            "HTTP/1.1 431 Request Header Fields Too Large\r\nContent-Type: text/plain\r\nContent-Length: 16\r\nConnection: close\r\n\r\n",
          body: Data("Header Too Large".utf8))
        return
      }
      if let end = buffer.range(of: Data("\r\n\r\n".utf8)) {
        self.respond(on: connection, request: buffer[..<end.lowerBound])
        return
      }
      if isComplete || error != nil {
        connection.cancel()
        self.drop(connection)
        return
      }
      self.receive(on: connection, buffer: buffer)
    }
  }

  private func respond(on connection: NWConnection, request: Data) {
    let line = String(decoding: request, as: UTF8.self)
      .split(separator: "\r\n").first ?? ""
    let parts = line.split(separator: " ")
    let method = parts.count > 0 ? String(parts[0]) : ""
    let target =
      parts.count > 1
      ? String(parts[1]).split(separator: "?").first.map(String.init) ?? "/"
      : "/"
    guard method == "GET" || method == "HEAD" else {
      send(
        on: connection,
        header:
          "HTTP/1.1 405 Method Not Allowed\r\nAllow: GET, HEAD\r\nContent-Type: text/plain\r\nContent-Length: 18\r\nConnection: close\r\n\r\n",
        body: Data("Method Not Allowed".utf8))
      return
    }
    guard
      let relative = String(target.drop(while: { $0 == "/" }))
        .removingPercentEncoding
    else {
      send(
        on: connection,
        header:
          "HTTP/1.1 400 Bad Request\r\nContent-Type: text/plain\r\nContent-Length: 11\r\nConnection: close\r\n\r\n",
        body: Data("Bad Request".utf8))
      return
    }
    let headOnly = method == "HEAD"
    // Containment: `..` segments and symlinks must never escape `root`.
    // Both paths are standardized and symlink-resolved before the prefix
    // check, so neither a traversal nor a link under root can read outside it.
    let base = URL(fileURLWithPath: root).standardizedFileURL
      .resolvingSymlinksInPath()
    let file = base.appendingPathComponent(relative).standardizedFileURL
      .resolvingSymlinksInPath()
    guard file.path == base.path || file.path.hasPrefix(base.path + "/") else {
      send(
        on: connection,
        header:
          "HTTP/1.1 403 Forbidden\r\nContent-Type: text/plain\r\nContent-Length: 9\r\nConnection: close\r\n\r\n",
        body: Data("Forbidden".utf8))
      return
    }
    guard
      FileManager.default.fileExists(atPath: file.path),
      let attributes = try? FileManager.default.attributesOfItem(
        atPath: file.path),
      let size = attributes[.size] as? NSNumber
    else {
      send(
        on: connection,
        header:
          "HTTP/1.1 404 Not Found\r\nContent-Type: text/plain\r\nContent-Length: 9\r\nConnection: close\r\n\r\n",
        body: Data("Not Found".utf8))
      return
    }
    let header =
      "HTTP/1.1 200 OK\r\nContent-Type: \(LocalhostServer.contentType(for: (file.path as NSString).pathExtension))\r\nContent-Length: \(size.intValue)\r\nConnection: close\r\n\r\n"
    if headOnly {
      send(on: connection, header: header)
      return
    }
    guard let handle = FileHandle(forReadingAtPath: file.path) else {
      send(
        on: connection,
        header:
          "HTTP/1.1 404 Not Found\r\nContent-Type: text/plain\r\nContent-Length: 9\r\nConnection: close\r\n\r\n",
        body: Data("Not Found".utf8))
      return
    }
    connection.send(
      content: Data(header.utf8),
      completion: .contentProcessed { [weak self] error in
        guard error == nil else {
          handle.closeFile()
          connection.cancel()
          self?.drop(connection)
          return
        }
        self?.stream(handle, on: connection)
      })
  }

  private func send(
    on connection: NWConnection, header: String, body: Data = Data()
  ) {
    var outbound = Data(header.utf8)
    outbound.append(body)
    connection.send(
      content: outbound,
      completion: .contentProcessed { [weak self] _ in
        connection.cancel()
        self?.drop(connection)
      })
  }

  private func stream(_ handle: FileHandle, on connection: NWConnection) {
    armTimeout(for: connection)
    let chunk = handle.readData(ofLength: Self.chunkBytes)
    if chunk.isEmpty {
      handle.closeFile()
      connection.cancel()
      drop(connection)
      return
    }
    connection.send(
      content: chunk,
      completion: .contentProcessed { [weak self] error in
        guard let self = self, error == nil else {
          handle.closeFile()
          connection.cancel()
          self?.drop(connection)
          return
        }
        self.stream(handle, on: connection)
      })
  }

  static func contentType(for pathExtension: String) -> String {
    switch pathExtension.lowercased() {
    case "html", "htm": return "text/html"
    case "css": return "text/css"
    case "js": return "text/javascript"
    case "json": return "application/json"
    case "png": return "image/png"
    case "jpg", "jpeg": return "image/jpeg"
    case "svg": return "image/svg+xml"
    default: return "application/octet-stream"
    }
  }
}
