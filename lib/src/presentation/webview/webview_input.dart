import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Tracks an IME composition and yields each committed run of text once.
///
/// A composing value is provisional and yields nothing. When the composition
/// ends, only the delta since the last committed text is returned, so a value
/// that re-delivers already-sent text commits nothing (SC-001).
final class WebViewInputRelay {
  String _committed = '';
  bool _composing = false;

  /// Whether a composition is currently in flight.
  bool get isComposing => _composing;

  /// Consumes the newest editing [value].
  ///
  /// Returns the text to send to the page, or null when there is nothing new
  /// to commit (an in-flight composition, or a value already committed).
  String? consume(TextEditingValue value) {
    final composing = value.composing;
    if (composing.isValid && !composing.isCollapsed) {
      _composing = true;
      return null;
    }
    final text = value.text;
    _composing = false;
    if (text == _committed) return null;
    final delta = text.startsWith(_committed)
        ? text.substring(_committed.length)
        : text;
    _committed = text;
    return delta.isEmpty ? null : delta;
  }

  /// Forgets the committed text, e.g. when the input field is cleared.
  void reset() {
    _committed = '';
    _composing = false;
  }
}

/// One key the page should see, already resolved from a Flutter key event.
final class WebViewKeyStroke {
  const WebViewKeyStroke({
    required this.type,
    required this.key,
    required this.code,
    required this.keyCode,
    this.ctrl = false,
    this.shift = false,
    this.alt = false,
    this.meta = false,
  });

  /// `keydown` or `keyup`.
  final String type;

  /// The DOM `key` value.
  final String key;

  /// The DOM `code` value.
  final String code;

  /// The legacy numeric key code.
  final int keyCode;

  final bool ctrl;
  final bool shift;
  final bool alt;
  final bool meta;

  /// The JavaScript that dispatches this stroke on the focused element.
  String toScript() {
    final options = <String, Object?>{
      'key': key,
      'code': code,
      'keyCode': keyCode,
      'which': keyCode,
      'ctrlKey': ctrl,
      'shiftKey': shift,
      'altKey': alt,
      'metaKey': meta,
      'bubbles': true,
      'cancelable': true,
    };
    final encoded = jsonEncode(options);
    return 'document.activeElement.dispatchEvent('
        'new KeyboardEvent(${jsonEncode(type)}, $encoded));';
  }
}

/// Resolves a Flutter [event] into the stroke the page should receive.
///
/// Printable characters are left to the IME path when no command modifier is
/// held, so a typed letter is never delivered twice. Returns null when the
/// page should not see the event.
WebViewKeyStroke? resolveWebViewKeyStroke(
  KeyEvent event, {
  Set<LogicalKeyboardKey> pressed = const <LogicalKeyboardKey>{},
}) {
  final type = switch (event) {
    KeyUpEvent() => 'keyup',
    KeyDownEvent() || KeyRepeatEvent() => 'keydown',
    _ => 'keydown',
  };
  final ctrl = pressed.contains(LogicalKeyboardKey.control);
  final shift = pressed.contains(LogicalKeyboardKey.shift);
  final alt = pressed.contains(LogicalKeyboardKey.alt);
  final meta = pressed.contains(LogicalKeyboardKey.meta);
  final character = event.character;
  final printable =
      character != null &&
      character.isNotEmpty &&
      character.codeUnits.first >= 0x20;
  if (printable && !ctrl && !alt && !meta) return null;
  final special = _specialKeys[event.logicalKey];
  // A command-modified key carries a control character, not the letter: use
  // the logical label there so the page sees "a", not "\u0001".
  final key =
      special?.$1 ?? (printable ? character : event.logicalKey.keyLabel);
  if (key.isEmpty || key.codeUnitAt(0) < 0x20) return null;
  return WebViewKeyStroke(
    type: type,
    key: key,
    code: special?.$2 ?? _codeFor(character),
    keyCode: special?.$3 ?? _codeUnitOf(character),
    ctrl: ctrl,
    shift: shift,
    alt: alt,
    meta: meta,
  );
}

/// The DOM key, code and legacy keyCode of the non-printable keys.
final Map<LogicalKeyboardKey, (String, String, int)> _specialKeys = {
  LogicalKeyboardKey.enter: ('Enter', 'Enter', 13),
  LogicalKeyboardKey.tab: ('Tab', 'Tab', 9),
  LogicalKeyboardKey.escape: ('Escape', 'Escape', 27),
  LogicalKeyboardKey.backspace: ('Backspace', 'Backspace', 8),
  LogicalKeyboardKey.delete: ('Delete', 'Delete', 46),
  LogicalKeyboardKey.arrowUp: ('ArrowUp', 'ArrowUp', 38),
  LogicalKeyboardKey.arrowDown: ('ArrowDown', 'ArrowDown', 40),
  LogicalKeyboardKey.arrowLeft: ('ArrowLeft', 'ArrowLeft', 37),
  LogicalKeyboardKey.arrowRight: ('ArrowRight', 'ArrowRight', 39),
  LogicalKeyboardKey.home: ('Home', 'Home', 36),
  LogicalKeyboardKey.end: ('End', 'End', 35),
  LogicalKeyboardKey.pageUp: ('PageUp', 'PageUp', 33),
  LogicalKeyboardKey.pageDown: ('PageDown', 'PageDown', 34),
  LogicalKeyboardKey.space: (' ', 'Space', 32),
  LogicalKeyboardKey.shift: ('Shift', 'ShiftLeft', 16),
  LogicalKeyboardKey.control: ('Control', 'ControlLeft', 17),
  LogicalKeyboardKey.alt: ('Alt', 'AltLeft', 18),
  LogicalKeyboardKey.meta: ('Meta', 'MetaLeft', 91),
};

/// The DOM `code` of a printable character (`a` -> `KeyA`, `1` -> `Digit1`).
String _codeFor(String? character) {
  if (character == null || character.isEmpty) return '';
  final unit = character.codeUnitAt(0);
  if (unit >= 0x61 && unit <= 0x7a) {
    return 'Key${String.fromCharCode(unit - 0x20)}';
  }
  if (unit >= 0x41 && unit <= 0x5a) return 'Key$character';
  if (unit >= 0x30 && unit <= 0x39) return 'Digit$character';
  return character;
}

/// The legacy keyCode of a printable character.
int _codeUnitOf(String? character) {
  if (character == null || character.isEmpty) return 0;
  final unit = character.codeUnitAt(0);
  if (unit >= 0x61 && unit <= 0x7a) return unit - 0x20;
  return unit;
}

/// A zero-size, transparent field that captures IME edits for a page.
///
/// It is the Flutter-owned input path: platform views that handle their own
/// text input leave it unfocused, while hosts without a native input (and
/// tests) focus it. Every committed run goes through [onText] exactly once.
final class WebViewInputField extends StatefulWidget {
  const WebViewInputField({super.key, required this.onText, this.focusNode});

  /// Receives each committed run of text.
  final void Function(String text) onText;

  /// The focus node that owns the IME session.
  final FocusNode? focusNode;

  @override
  State<WebViewInputField> createState() => _WebViewInputFieldState();
}

final class _WebViewInputFieldState extends State<WebViewInputField> {
  final TextEditingController _controller = TextEditingController();
  final WebViewInputRelay _relay = WebViewInputRelay();
  FocusNode? _ownedFocus;

  FocusNode get _focus => widget.focusNode ?? (_ownedFocus ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
  }

  void _onChanged() {
    final value = _controller.value;
    final text = _relay.consume(value);
    if (text != null) widget.onText(text);
    // Clearing after a commit keeps the field empty without re-committing.
    if (!value.composing.isValid && value.text.isNotEmpty) {
      _controller.clear();
      _relay.reset();
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    _ownedFocus?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 0,
      height: 0,
      child: EditableText(
        controller: _controller,
        focusNode: _focus,
        autocorrect: false,
        enableSuggestions: false,
        maxLines: 1,
        style: const TextStyle(color: Color(0x00000000)),
        cursorColor: const Color(0x00000000),
        backgroundCursorColor: const Color(0x00000000),
      ),
    );
  }
}
