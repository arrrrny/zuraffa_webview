import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/profile_store_registry.dart';

void main() {
  group('ProfileStoreRegistry (FR-006..FR-008, SC-002, SC-003)', () {
    test('a named profile resolves to its own stable key', () {
      final registry = ProfileStoreRegistry(processNonce: 'run-1');

      expect(registry.storeKey('shopping'), 'shopping');
      expect(registry.storeKey('default'), 'default');
    });

    test('a named profile keeps its key across a simulated restart', () {
      final first = ProfileStoreRegistry(processNonce: 'run-1');
      final second = ProfileStoreRegistry(processNonce: 'run-2');

      expect(first.storeKey('shopping'), second.storeKey('shopping'));
    });

    test('two named profiles never share a key', () {
      final registry = ProfileStoreRegistry(processNonce: 'run-1');

      expect(registry.storeKey('a'), isNot(registry.storeKey('b')));
    });

    test('an incognito profile gets an ephemeral key, not its name', () {
      final registry = ProfileStoreRegistry(processNonce: 'run-1');

      final key = registry.storeKey('shopping', incognito: true);

      expect(key, isNot('shopping'));
      expect(key, contains('shopping'));
    });

    test('an incognito profile gets a fresh key after a simulated restart', () {
      final first = ProfileStoreRegistry(processNonce: 'run-1');
      final second = ProfileStoreRegistry(processNonce: 'run-2');

      expect(
        first.storeKey('shopping', incognito: true),
        isNot(second.storeKey('shopping', incognito: true)),
      );
    });

    test('concurrent views of one incognito profile share a key', () {
      final registry = ProfileStoreRegistry(processNonce: 'run-1');

      expect(
        registry.storeKey('shopping', incognito: true),
        registry.storeKey('shopping', incognito: true),
      );
    });

    test('two incognito profiles never share a key', () {
      final registry = ProfileStoreRegistry(processNonce: 'run-1');

      expect(
        registry.storeKey('a', incognito: true),
        isNot(registry.storeKey('b', incognito: true)),
      );
    });

    test('an incognito profile is never the named profile key', () {
      final registry = ProfileStoreRegistry(processNonce: 'run-1');

      expect(
        registry.storeKey('shopping', incognito: true),
        isNot(registry.storeKey('shopping')),
      );
    });

    test('an empty profile name is refused typed', () {
      final registry = ProfileStoreRegistry(processNonce: 'run-1');

      expect(() => registry.storeKey(''), throwsA(isA<ArgumentError>()));
    });

    test('an empty profile name names the field and the reason', () {
      final registry = ProfileStoreRegistry(processNonce: 'run-1');

      try {
        registry.storeKey('');
        fail('expected an ArgumentError');
      } on ArgumentError catch (error) {
        expect(error.name, 'profileId');
        expect(error.message, 'must not be empty');
        expect(error.invalidValue, '');
      }
    });

    test('the default nonce joins its two parts with a dash', () {
      final registry = ProfileStoreRegistry();

      expect(
        registry.storeKey('shopping', incognito: true),
        matches(RegExp(r'^incognito:shopping:[0-9a-z]+-\d+$')),
      );
    });

    test('the process nonce makes two default registries distinct', () {
      final first = ProfileStoreRegistry();
      final second = ProfileStoreRegistry();

      expect(
        first.storeKey('shopping', incognito: true),
        isNot(second.storeKey('shopping', incognito: true)),
      );
    });

    test('the shared registry reuses one key for the process', () {
      expect(
        ProfileStoreRegistry.shared.storeKey('shopping', incognito: true),
        ProfileStoreRegistry.shared.storeKey('shopping', incognito: true),
      );
    });
  });
}
