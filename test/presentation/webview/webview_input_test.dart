import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_input.dart';

/// A widgets-only host for the input field.
Widget host(Widget child) => Directionality(
  textDirection: TextDirection.ltr,
  child: MediaQuery(data: const MediaQueryData(), child: child),
);

KeyDownEvent down(
  LogicalKeyboardKey key, {
  PhysicalKeyboardKey? physical,
  String? character,
}) => KeyDownEvent(
  physicalKey: physical ?? PhysicalKeyboardKey.keyA,
  logicalKey: key,
  character: character,
  timeStamp: Duration.zero,
);

KeyUpEvent up(LogicalKeyboardKey key) => KeyUpEvent(
  physicalKey: PhysicalKeyboardKey.keyA,
  logicalKey: key,
  timeStamp: Duration.zero,
);

void main() {
  group('WebViewInputRelay (SC-001)', () {
    test('a plain edit commits once', () {
      final relay = WebViewInputRelay();

      expect(relay.consume(const TextEditingValue(text: 'hello')), 'hello');
      expect(relay.consume(const TextEditingValue(text: 'hello')), isNull);
    });

    test('a composition is provisional and commits once at the end', () {
      final relay = WebViewInputRelay();

      expect(
        relay.consume(
          const TextEditingValue(
            text: 'h',
            composing: TextRange(start: 0, end: 1),
          ),
        ),
        isNull,
      );
      expect(relay.isComposing, isTrue);
      expect(
        relay.consume(
          const TextEditingValue(
            text: 'he',
            composing: TextRange(start: 0, end: 2),
          ),
        ),
        isNull,
      );
      expect(relay.consume(const TextEditingValue(text: 'he')), 'he');
      expect(relay.isComposing, isFalse);
    });

    test('only the new suffix of a continued value is committed', () {
      final relay = WebViewInputRelay();

      expect(relay.consume(const TextEditingValue(text: 'ab')), 'ab');
      expect(relay.consume(const TextEditingValue(text: 'abc')), 'c');
    });

    test('a replacement commits the whole new value', () {
      final relay = WebViewInputRelay();

      expect(relay.consume(const TextEditingValue(text: 'abc')), 'abc');
      expect(relay.consume(const TextEditingValue(text: 'x')), 'x');
    });

    test('an empty value after a commit commits nothing', () {
      final relay = WebViewInputRelay();

      expect(relay.consume(const TextEditingValue(text: 'a')), 'a');
      expect(relay.consume(TextEditingValue.empty), isNull);
    });

    test('reset forgets the committed text', () {
      final relay = WebViewInputRelay();
      expect(relay.consume(const TextEditingValue(text: 'a')), 'a');

      relay.reset();

      expect(relay.consume(const TextEditingValue(text: 'a')), 'a');
    });
  });

  group('resolveWebViewKeyStroke (FR-002)', () {
    test('a printable character is left to the IME path', () {
      expect(
        resolveWebViewKeyStroke(down(LogicalKeyboardKey.keyA, character: 'a')),
        isNull,
      );
    });

    test('a command-modified character is dispatched', () {
      final stroke = resolveWebViewKeyStroke(
        down(LogicalKeyboardKey.keyA, character: 'a'),
        pressed: {LogicalKeyboardKey.meta},
      );

      expect(stroke, isNotNull);
      expect(stroke!.key, 'a');
      expect(stroke.code, 'KeyA');
      expect(stroke.meta, isTrue);
      expect(stroke.type, 'keydown');
    });

    test('a special key maps to its DOM identity', () {
      final stroke = resolveWebViewKeyStroke(
        down(LogicalKeyboardKey.arrowDown),
      );

      expect(stroke!.key, 'ArrowDown');
      expect(stroke.code, 'ArrowDown');
      expect(stroke.keyCode, 40);
    });

    test('a modifier key alone is dispatched', () {
      final stroke = resolveWebViewKeyStroke(
        down(LogicalKeyboardKey.shift),
        pressed: {LogicalKeyboardKey.shift},
      );

      expect(stroke!.key, 'Shift');
      expect(stroke.shift, isTrue);
    });

    test('a key-up resolves to keyup', () {
      expect(
        resolveWebViewKeyStroke(up(LogicalKeyboardKey.enter))!.type,
        'keyup',
      );
    });

    test('a key repeat resolves to keydown', () {
      final repeat = KeyRepeatEvent(
        physicalKey: PhysicalKeyboardKey.arrowDown,
        logicalKey: LogicalKeyboardKey.arrowDown,
        timeStamp: Duration.zero,
      );

      expect(resolveWebViewKeyStroke(repeat)!.type, 'keydown');
    });

    test('a digit key gets a Digit code', () {
      final stroke = resolveWebViewKeyStroke(
        down(LogicalKeyboardKey.digit1, character: '1'),
        pressed: {LogicalKeyboardKey.control},
      );

      expect(stroke!.code, 'Digit1');
      expect(stroke.keyCode, 49);
    });

    test('an unknown printable key falls back to its character', () {
      final stroke = resolveWebViewKeyStroke(
        down(LogicalKeyboardKey.at, character: '@'),
        pressed: {LogicalKeyboardKey.alt},
      );

      expect(stroke!.key, '@');
      expect(stroke.code, '@');
    });

    test('an empty key is not dispatched', () {
      final stroke = resolveWebViewKeyStroke(
        KeyDownEvent(
          physicalKey: PhysicalKeyboardKey.fn,
          logicalKey: const LogicalKeyboardKey(0),
          timeStamp: Duration.zero,
        ),
      );

      expect(stroke, isNull);
    });

    test('the script carries the stroke options', () {
      final script = resolveWebViewKeyStroke(
        down(LogicalKeyboardKey.enter),
        pressed: {LogicalKeyboardKey.control},
      )!.toScript();

      expect(script, contains('new KeyboardEvent("keydown"'));
      expect(script, contains('"key":"Enter"'));
      expect(script, contains('"ctrlKey":true'));
      expect(script, contains('document.activeElement.dispatchEvent'));
    });
  });

  group('WebViewInputField', () {
    testWidgets('typing commits the text once', (tester) async {
      final commits = <String>[];
      await tester.pumpWidget(host(WebViewInputField(onText: commits.add)));

      await tester.enterText(find.byType(EditableText), 'hello');
      await tester.pump();

      expect(commits, ['hello']);
    });

    testWidgets('a composition commits only when it ends', (tester) async {
      final commits = <String>[];
      await tester.pumpWidget(host(WebViewInputField(onText: commits.add)));
      final field = tester.widget<EditableText>(find.byType(EditableText));

      field.controller.value = const TextEditingValue(
        text: 'he',
        composing: TextRange(start: 0, end: 2),
      );
      await tester.pump();
      expect(commits, isEmpty);

      field.controller.value = const TextEditingValue(text: 'he');
      await tester.pump();
      expect(commits, ['he']);
    });
  });
}
