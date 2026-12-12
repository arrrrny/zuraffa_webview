import 'dart:collection';
import 'dart:convert';

import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/captured_exchange/captured_exchange.dart';

/// A bounded ring of captured exchanges, oldest evicted first.
///
/// A body is stored only when it fits [bodyByteLimit] UTF-8 bytes; otherwise the
/// exchange keeps its metadata and `body` becomes null, so the size is never
/// lost (FR-039, FR-041).
final class CaptureBuffer {
  CaptureBuffer({required this.capacity, this.bodyByteLimit = 512 * 1024}) {
    if (capacity <= 0) {
      throw ArgumentError.value(capacity, 'capacity', 'must be positive');
    }
    if (bodyByteLimit <= 0) {
      throw ArgumentError.value(
        bodyByteLimit,
        'bodyByteLimit',
        'must be positive',
      );
    }
  }

  /// Maximum number of retained exchanges.
  final int capacity;

  /// Maximum stored body size in UTF-8 bytes.
  final int bodyByteLimit;

  final ListQueue<CapturedExchange> _entries = ListQueue<CapturedExchange>();

  /// Retained exchange count.
  int get length => _entries.length;

  /// Appends [exchange], evicting the oldest entry when full.
  void add(CapturedExchange exchange) {
    final bounded = _bounded(exchange);
    _entries.removeWhere((entry) => entry.id == bounded.id);
    if (_entries.length >= capacity) _entries.removeFirst();
    _entries.addLast(bounded);
  }

  /// Retained exchanges, newest first, optionally capped to [limit].
  List<CapturedExchange> read({int? limit}) {
    final newestFirst = _entries.toList().reversed.toList(growable: false);
    if (limit == null) return newestFirst;
    if (limit <= 0) return const <CapturedExchange>[];
    return newestFirst.take(limit).toList(growable: false);
  }

  /// The stored body of exchange [id] (null when it was not stored).
  Result<String?, AppFailure> body(String id) {
    for (final entry in _entries) {
      if (entry.id == id) return Result.ok(entry.body);
    }
    return Result.err(
      AppFailure.notFound(
        message: 'No captured exchange with id $id',
        code: 'webview.captureEntryNotFound',
      ),
    );
  }

  /// Drops every retained exchange.
  void clear() => _entries.clear();

  CapturedExchange _bounded(CapturedExchange exchange) {
    final body = exchange.body;
    if (body == null) return exchange;
    if (!_isTextual(exchange.contentType)) return exchange.copyWith(body: null);
    if (utf8.encode(body).length <= bodyByteLimit) return exchange;
    return exchange.copyWith(body: null);
  }

  static bool _isTextual(String? contentType) {
    if (contentType == null) return false;
    final type = contentType.toLowerCase();
    return type.startsWith('text/') ||
        type.contains('json') ||
        type.contains('xml') ||
        type.contains('javascript') ||
        type.contains('x-www-form-urlencoded');
  }
}
