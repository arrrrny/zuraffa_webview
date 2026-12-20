import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The Darwin hosts that inject the passkey shim, one per host.
const Map<String, String> _shimSources = {
  'macOS': 'macos/zuraffa_webview/Sources/zuraffa_webview/WebViewScripts.swift',
  'iOS': 'ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+BridgeAndChannels.swift',
};

/// The raw-string body of `static let passkeyShim` in [source].
String _passkeyShim(String source, String platform) {
  const marker = 'static let passkeyShim = #"""';
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('$platform injects no passkey shim');
  final contentStart = source.indexOf('\n', start) + 1;
  final end = source.indexOf('"""#', contentStart);
  if (end == -1) throw StateError('$platform passkey shim is unterminated');
  return source.substring(contentStart, end);
}

/// Whether this host can drive the extracted shim.
bool _hasNode() {
  try {
    return Process.runSync('node', ['--version']).exitCode == 0;
  } on ProcessException {
    return false;
  }
}

void main() {
  for (final entry in _shimSources.entries) {
    test('the ${entry.key} passkey shim drives WebAuthn through the bridge', () async {
      final directory = Directory.systemTemp.createTempSync('passkey_shim_');
      addTearDown(() => directory.deleteSync(recursive: true));
      final shim = File('${directory.path}/shim.js')
        ..writeAsStringSync(
          _passkeyShim(File(entry.value).readAsStringSync(), entry.key),
        );
      final harness = File('${directory.path}/harness.js')
        ..writeAsStringSync(_harness);
      final result = await Process.run('node', [harness.path, shim.path]);
      expect(
        result.exitCode,
        0,
        reason:
            'the shim failed its harness:\n${result.stdout}\n${result.stderr}',
      );
      expect(result.stdout, contains('11 scenarios passed'));
    }, skip: _hasNode() ? false : 'node is not installed on this host');
  }
}

/// A Node harness: it loads the extracted shim with a mocked WebKit reply
/// bridge and exercises every page-visible path (availability, create, get,
/// cancellation, typed failure, missing/throwing bridge, malformed options).
const String _harness = r'''
'use strict';
const fs = require('fs');
const assert = require('assert');

const shim = fs.readFileSync(process.argv[2], 'utf8');

function load(options) {
  options = options || {};
  const posted = [];
  const answers = (options.answers || []).slice();
  const handlers = {};
  if (!options.noHandler) {
    handlers.zuraffaPasskey = {
      postMessage(message) {
        posted.push(message);
        if (options.throwOnPost) throw new Error('bridge exploded');
        const answer = answers.length
          ? answers.shift()
          : Promise.resolve({ status: 'failed' });
        return typeof answer === 'function' ? answer(message) : answer;
      }
    };
  }
  const window = {
    webkit: { messageHandlers: handlers },
    location: { hostname: 'example.com', origin: 'https://example.com' },
    PublicKeyCredential: function PublicKeyCredential() {}
  };
  const navigator = { credentials: {} };
  new Function('window', 'navigator', 'PublicKeyCredential', shim)(
    window, navigator, window.PublicKeyCredential);
  return { window, navigator, posted };
}

function base64url(text) {
  return Buffer.from(text).toString('base64url');
}

function registration() {
  return {
    id: 'cred-1', rawId: 'cred-1', type: 'public-key',
    authenticatorAttachment: 'platform',
    response: {
      clientDataJSON: base64url('client'),
      attestationObject: base64url('attestation'),
      transports: ['internal'],
      publicKeyAlgorithm: -7
    }
  };
}

function assertion() {
  return {
    id: 'cred-2', rawId: 'cred-2', type: 'public-key',
    response: {
      clientDataJSON: base64url('client'),
      authenticatorData: base64url('auth'),
      signature: base64url('sig'),
      userHandle: base64url('user')
    }
  };
}

function createOptions() {
  return { publicKey: {
    challenge: new Uint8Array([1, 2, 3]),
    rp: { id: 'example.com' },
    user: { id: new Uint8Array([7]), name: 'alice', displayName: 'Alice' },
    userVerification: 'required',
    excludeCredentials: [{ type: 'public-key', id: new Uint8Array([9]) }]
  } };
}

function getOptions() {
  return { publicKey: {
    challenge: new Uint8Array([1]),
    rpId: 'example.com',
    userVerification: 'preferred',
    allowCredentials: [{ type: 'public-key', id: new Uint8Array([8]) }]
  } };
}

async function main() {
  let passed = 0;
  async function scenario(name, run) {
    try {
      await run();
      passed += 1;
    } catch (error) {
      throw new Error(
        'scenario "' + name + '" failed: ' + ((error && error.stack) || error));
    }
  }

  await scenario('availability resolves the platform answer', async () => {
    const { window } = load({ answers: [Promise.resolve(true)] });
    const available =
      await window.PublicKeyCredential
        .isUserVerifyingPlatformAuthenticatorAvailable();
    assert.strictEqual(available, true);
  });

  await scenario('availability is false when the bridge rejects', async () => {
    const { window } = load({ answers: [Promise.reject(new Error('nope'))] });
    const available =
      await window.PublicKeyCredential
        .isUserVerifyingPlatformAuthenticatorAvailable();
    assert.strictEqual(available, false);
  });

  await scenario('create returns a registration the reply backs', async () => {
    const { navigator, posted } = load({
      answers: [Promise.resolve({
        status: 'credential',
        credentialJson: JSON.stringify(registration())
      })]
    });
    const result = await navigator.credentials.create(createOptions());
    assert.strictEqual(result.id, 'cred-1');
    assert.ok(result.response.attestationObject instanceof ArrayBuffer);
    assert.strictEqual(result.response.getPublicKey, undefined);
    assert.strictEqual(result.response.getAuthenticatorData, undefined);
    assert.deepStrictEqual(result.response.getTransports(), ['internal']);
    assert.strictEqual(result.response.getPublicKeyAlgorithm(), -7);
    assert.strictEqual(posted.length, 1);
    assert.strictEqual(posted[0].ceremony, 'create');
    assert.strictEqual(posted[0].relyingParty, 'example.com');
    const options = JSON.parse(posted[0].optionsJson);
    assert.strictEqual(options.userVerification, 'required');
    assert.strictEqual(
      options.excludeCredentials[0].id.__buffer,
      Buffer.from([9]).toString('base64url'));
    assert.strictEqual(JSON.parse(posted[0].userJson).displayName, 'Alice');
  });

  await scenario('get returns an assertion the reply backs', async () => {
    const { navigator, posted } = load({
      answers: [Promise.resolve({
        status: 'credential',
        credentialJson: JSON.stringify(assertion())
      })]
    });
    const result = await navigator.credentials.get(getOptions());
    assert.ok(result.response.signature instanceof ArrayBuffer);
    assert.ok(result.response.authenticatorData instanceof ArrayBuffer);
    assert.ok(result.response.userHandle instanceof ArrayBuffer);
    assert.strictEqual(result.response.attestationObject, undefined);
    const options = JSON.parse(posted[0].optionsJson);
    assert.strictEqual(
      options.allowCredentials[0].id.__buffer,
      Buffer.from([8]).toString('base64url'));
    assert.strictEqual(options.userVerification, 'preferred');
  });

  await scenario('a cancelled ceremony is an AbortError', async () => {
    const { navigator } = load({
      answers: [Promise.resolve({ status: 'cancelled' })]
    });
    await assert.rejects(
      navigator.credentials.get(getOptions()),
      (error) => error.name === 'AbortError');
  });

  await scenario('a failed reply with code cancelled is an AbortError',
    async () => {
      const { navigator } = load({
        answers: [Promise.resolve({ status: 'failed', code: 'cancelled' })]
      });
      await assert.rejects(
        navigator.credentials.get(getOptions()),
        (error) => error.name === 'AbortError');
    });

  await scenario('a typed failure is a NotAllowedError with its message',
    async () => {
      const { navigator } = load({
        answers: [Promise.resolve({
          status: 'failed', code: 'notInteractive', message: 'no window'
        })]
      });
      await assert.rejects(
        navigator.credentials.get(getOptions()),
        (error) =>
          error.name === 'NotAllowedError' && error.message === 'no window');
    });

  await scenario('a registration without attestation rejects', async () => {
    const { navigator } = load({
      answers: [Promise.resolve({
        status: 'credential',
        credentialJson: JSON.stringify({
          id: 'eA', rawId: 'eA', response: { clientDataJSON: '' }
        })
      })]
    });
    await assert.rejects(
      navigator.credentials.create(createOptions()),
      (error) => error.name === 'NotAllowedError');
  });

  await scenario('a missing bridge rejects instead of throwing', async () => {
    const { navigator } = load({ noHandler: true });
    const pending = navigator.credentials.get(getOptions());
    assert.ok(pending instanceof Promise);
    await assert.rejects(pending, /passkey bridge is not available/);
  });

  await scenario('a throwing bridge rejects instead of throwing', async () => {
    const { navigator } = load({ throwOnPost: true });
    const pending = navigator.credentials.get(getOptions());
    assert.ok(pending instanceof Promise);
    await assert.rejects(pending, /bridge exploded/);
  });

  await scenario('malformed options reject without posting', async () => {
    const { navigator, posted } = load({});
    await assert.rejects(
      navigator.credentials.get({ publicKey: {} }), TypeError);
    await assert.rejects(navigator.credentials.get({}), TypeError);
    await assert.rejects(
      navigator.credentials.create({ publicKey: { challenge: new Uint8Array([1]) } }),
      TypeError);
    assert.strictEqual(posted.length, 0);
  });

  console.log('passkey shim: ' + passed + ' scenarios passed');
}

main().catch((error) => {
  console.error((error && error.stack) || error);
  process.exit(1);
});
''';
