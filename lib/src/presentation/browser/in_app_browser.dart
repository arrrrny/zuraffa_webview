import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../domain/entities/browser_chrome_options/browser_chrome_options.dart';
import '../../domain/entities/navigation_state/navigation_state.dart';
import '../webview/webview_controller.dart';

/// A browser surface over one [WebViewController].
///
/// Shows the live URL, title and progress from the controller's navigation
/// state, offers back/forward/reload/close, and honors optional
/// [BrowserChromeOptions]. The rendered web content is supplied as [surface]
/// (the embedded WebView), so this widget stays engine-agnostic.
final class InAppBrowser extends StatefulWidget {
  const InAppBrowser({
    super.key,
    required this.controller,
    this.chrome,
    this.surface,
    this.onShare,
    this.onCopy,
  });

  /// The view this browser drives.
  final WebViewController controller;

  /// Optional chrome configuration.
  final BrowserChromeOptions? chrome;

  /// The web content area; defaults to an empty expanding box.
  final Widget? surface;

  /// Runs when the share action is tapped; the action renders only when the
  /// chrome options request it.
  final VoidCallback? onShare;

  /// Runs when the copy action is tapped; defaults to copying the live URL.
  final VoidCallback? onCopy;

  @override
  State<InAppBrowser> createState() => _InAppBrowserState();
}

final class _InAppBrowserState extends State<InAppBrowser> {
  @override
  Widget build(BuildContext context) {
    final chrome = widget.chrome;
    return ColoredBox(
      color: Color(chrome?.backgroundColor ?? 0xFFFFFFFF),
      child: Column(
        children: [
          if (chrome == null || chrome.showToolbar)
            ValueListenableBuilder<NavigationState>(
              valueListenable: widget.controller.navigationState,
              builder: (context, state, _) => _Toolbar(
                state: state,
                title: chrome?.title,
                foreground: Color(chrome?.foregroundColor ?? 0xFF000000),
                showShareAction: chrome?.showShareAction ?? false,
                showCopyAction: chrome?.showCopyAction ?? false,
                onShare: widget.onShare,
                onCopy: widget.onCopy,
                onBack: () => unawaited(widget.controller.goBack()),
                onForward: () => unawaited(widget.controller.goForward()),
                onReload: () => unawaited(widget.controller.reload()),
                onClose: () => unawaited(widget.controller.dispose()),
              ),
            ),
          Expanded(child: widget.surface ?? const SizedBox.expand()),
        ],
      ),
    );
  }
}

final class _Toolbar extends StatelessWidget {
  const _Toolbar({
    required this.state,
    required this.title,
    required this.foreground,
    required this.onBack,
    required this.onForward,
    required this.onReload,
    required this.onClose,
    this.showShareAction = false,
    this.showCopyAction = false,
    this.onShare,
    this.onCopy,
  });

  final NavigationState state;
  final String? title;
  final Color foreground;
  final bool showShareAction;
  final bool showCopyAction;
  final VoidCallback? onShare;
  final VoidCallback? onCopy;
  final VoidCallback onBack;
  final VoidCallback onForward;
  final VoidCallback onReload;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final text = TextStyle(color: foreground, fontSize: 12);
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Action(
                id: 'browser-back',
                label: '<',
                onTap: state.canGoBack ? onBack : null,
                style: text,
              ),
              _Action(
                id: 'browser-forward',
                label: '>',
                onTap: state.canGoForward ? onForward : null,
                style: text,
              ),
              _Action(
                id: 'browser-reload',
                label: 'R',
                onTap: onReload,
                style: text,
              ),
              if (showShareAction)
                _Action(
                  id: 'browser-share',
                  label: 'S',
                  onTap: onShare,
                  style: text,
                ),
              if (showCopyAction)
                _Action(
                  id: 'browser-copy',
                  label: 'C',
                  onTap:
                      onCopy ??
                      () {
                        final url = state.url;
                        if (url != null) {
                          unawaited(
                            Clipboard.setData(
                              ClipboardData(text: url.toString()),
                            ),
                          );
                        }
                      },
                  style: text,
                ),
              const Spacer(),
              _Action(
                id: 'browser-close',
                label: 'X',
                onTap: onClose,
                style: text,
              ),
            ],
          ),
          Text(title ?? state.title ?? '', style: text),
          Text(state.url?.toString() ?? '', style: text),
          Text('${(state.progress * 100).round()}%', style: text),
        ],
      ),
    );
  }
}

final class _Action extends StatelessWidget {
  const _Action({
    required this.id,
    required this.label,
    required this.onTap,
    required this.style,
  });

  final String id;
  final String label;
  final VoidCallback? onTap;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => GestureDetector(
    key: ValueKey(id),
    onTap: onTap,
    child: Opacity(
      opacity: onTap == null ? 0.4 : 1,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Text(label, style: style),
      ),
    ),
  );
}
