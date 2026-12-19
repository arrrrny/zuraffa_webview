import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../domain/entities/dropped_file/dropped_file.dart';

/// Decides which dropped files are accepted and routes them to the app.
///
/// A file is accepted when its path is non-empty and its MIME type is
/// supported: any non-empty type when [supportedMimeTypes] is null, otherwise
/// an exact match or a `family/*` wildcard. Everything else is a typed
/// rejection, never a silent drop (FR-007).
final class FileDropController {
  FileDropController({
    required this.onDropped,
    required this.onRejected,
    this.supportedMimeTypes,
  });

  /// Receives an accepted file.
  final void Function(DroppedFile file) onDropped;

  /// Receives a rejected file.
  final void Function(DroppedFile file) onRejected;

  /// The accepted MIME types; null accepts every non-empty type.
  final Set<String>? supportedMimeTypes;

  /// Whether [file] is accepted.
  bool accepts(DroppedFile file) {
    if (file.path.isEmpty || file.mimeType.isEmpty) return false;
    final supported = supportedMimeTypes;
    if (supported == null) return true;
    if (supported.contains(file.mimeType)) return true;
    final slash = file.mimeType.indexOf('/');
    return slash > 0 &&
        supported.contains('${file.mimeType.substring(0, slash)}/*');
  }

  /// Routes [file] to [onDropped] or [onRejected].
  void deliver(DroppedFile file) {
    if (accepts(file)) {
      onDropped(file);
    } else {
      onRejected(file);
    }
  }
}

/// Accepts files dropped onto [child], from inside the app or from the host.
///
/// In-app drags arrive through a [DragTarget]; native drops arrive on
/// [nativeDrops] (the platform's file-drop stream). Both go through the same
/// [FileDropController], so the acceptance rule is applied once.
final class WebViewFileDropRegion extends StatefulWidget {
  const WebViewFileDropRegion({
    super.key,
    required this.controller,
    required this.child,
    this.nativeDrops,
  });

  /// The acceptance policy and app callbacks.
  final FileDropController controller;

  /// The wrapped surface.
  final Widget child;

  /// Files dropped by the host, if the host can report them.
  final Stream<DroppedFile>? nativeDrops;

  @override
  State<WebViewFileDropRegion> createState() => _WebViewFileDropRegionState();
}

final class _WebViewFileDropRegionState extends State<WebViewFileDropRegion> {
  StreamSubscription<DroppedFile>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscribe();
  }

  @override
  void didUpdateWidget(WebViewFileDropRegion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.nativeDrops != widget.nativeDrops ||
        oldWidget.controller != widget.controller) {
      final previous = _subscription;
      _subscription = null;
      unawaited(previous?.cancel());
      _subscribe();
    }
  }

  void _subscribe() {
    _subscription = widget.nativeDrops?.listen(widget.controller.deliver);
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DragTarget<DroppedFile>(
      onAcceptWithDetails: (details) => widget.controller.deliver(details.data),
      builder: (context, candidate, rejected) => widget.child,
    );
  }
}
