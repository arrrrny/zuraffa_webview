import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/notification_permission/notification_permission.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_result/passkey_result.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_request/passkey_request.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

const allPasskeyOperations = <String>[
  'respondToPasskey',
  'respondToNotificationPermission',
  'showNotification',
];

PlatformCapabilities passkeyCapabilities({
  List<String> operations = allPasskeyOperations,
}) => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  // Lifecycle operations are always declared: every test here opens (and
  // sometimes disposes) a view before exercising a passkey operation.
  supportedOperations: ['createView', 'disposeView', ...operations],
  supportsEmbedded: true,
  supportsHeadless: false,
  supportsBrowser: false,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: false,
  notes: null,
);

Future<HostWebViewAdapter> live({
  FakeWebViewContentHost? host,
  List<String> operations = allPasskeyOperations,
}) async {
  final contentHost = host ?? FakeWebViewContentHost();
  contentHost.capabilities = passkeyCapabilities(operations: operations);
  final adapter = HostWebViewAdapter(contentHost);
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'about:blank',
      settingsJson: '{}',
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

PasskeyRequested passkeyRequest({
  String webViewId = 'w1',
  String requestId = 'p1',
  String kind = 'create',
  String relyingParty = 'a.test',
  String challenge = 'Y2hhbGxlbmdl',
  String optionsJson = '{}',
}) => PasskeyRequested.fromTrusted(
  webViewId: webViewId,
  request: PasskeyRequest.fromTrusted(
    requestId: requestId,
    kind: kind,
    relyingParty: relyingParty,
    challenge: challenge,
    userJson: null,
    optionsJson: optionsJson,
  ),
);

Future<void> settle() => Future<void>.delayed(Duration.zero);

Future<void> open(
  HostWebViewAdapter adapter, {
  FakeWebViewContentHost? host,
  PasskeyRequested? request,
}) async {
  host!.emit(request ?? passkeyRequest());
  await settle();
}

void main() {
  group('passkey and notification events (FR-001, FR-003, FR-006)', () {
    test('valid create and get requests are delivered', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);

      host.emit(passkeyRequest());
      host.emit(passkeyRequest(requestId: 'p2', kind: 'get'));
      await settle();

      expect(
        events.whereType<PasskeyRequested>().map(
          (event) => (event.request.requestId, event.request.kind),
        ),
        [('p1', 'create'), ('p2', 'get')],
      );
    });

    test(
      'malformed passkey requests are dropped before the app sees them',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await live(host: host);
        final events = <WebViewEvent>[];
        adapter.eventsOf('w1').listen(events.add);

        for (final request in <PasskeyRequested>[
          passkeyRequest(kind: 'register'),
          passkeyRequest(relyingParty: ''),
          passkeyRequest(challenge: ''),
          passkeyRequest(optionsJson: '[]'),
          passkeyRequest(optionsJson: 'not json'),
        ]) {
          host.emit(request);
        }
        await settle();

        expect(events.whereType<PasskeyRequested>(), isEmpty);
      },
    );

    test('a notification permission request is delivered', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);

      host.emit(
        NotificationPermissionRequested.fromTrusted(
          webViewId: 'w1',
          requestId: 'p1',
        ),
      );
      await settle();

      expect(events.whereType<NotificationPermissionRequested>(), hasLength(1));
    });

    test('a notification click is delivered exactly once', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);

      final click = NotificationClicked.fromTrusted(
        webViewId: 'w1',
        notification: WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{"a":1}',
        ),
      );
      host.emit(click);
      host.emit(click);
      await settle();

      expect(events.whereType<NotificationClicked>(), hasLength(1));
    });

    test('a re-shown notification can be clicked again', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);
      host.emit(
        NotificationPermissionRequested.fromTrusted(
          webViewId: 'w1',
          requestId: 'p1',
        ),
      );
      await settle();
      await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationGranted.fromTrusted(),
      );
      final notification = WebNotification.fromTrusted(
        id: 'n1',
        title: 'T',
        body: 'B',
        dataJson: '{}',
      );
      NotificationClicked click() => NotificationClicked.fromTrusted(
        webViewId: 'w1',
        notification: WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      await adapter.showNotification('w1', notification);
      host.emit(click());
      await settle();
      await adapter.showNotification('w1', notification);
      host.emit(click());
      await settle();

      expect(events.whereType<NotificationClicked>(), hasLength(2));
    });

    test('an event of another view is not delivered', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);

      host.emit(ProgressChanged.fromTrusted(webViewId: 'other', progress: 0.5));
      host.emit(ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.5));
      await settle();

      expect(events.whereType<ProgressChanged>().single.webViewId, 'w1');
    });
  });

  group('respondToPasskey (FR-002, FR-007)', () {
    test('a credential is encoded for the host', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host);

      final result = await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyCredential.fromTrusted(credentialJson: '{"id":"c"}'),
      );

      expect(result.isOk, isTrue);
      final sent = host.passkeyResponses.single;
      expect(sent.$1, 'w1');
      expect(sent.$2, 'p1');
      expect(sent.$3, {'status': 'credential', 'credentialJson': '{"id":"c"}'});
    });

    test('a cancellation is encoded as one typed status', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host);

      await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyCancelled.fromTrusted(),
      );

      expect(host.passkeyResponses.single.$3, {'status': 'cancelled'});
    });

    test('a failure carries its code and message', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host);

      await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyFailed.fromTrusted(code: 'webview.cancelled', message: 'no'),
      );

      expect(host.passkeyResponses.single.$3, {
        'status': 'failed',
        'code': 'webview.cancelled',
        'message': 'no',
      });
    });

    test('a request that was never delivered is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.passkeyResponses, isEmpty);
    });

    test('an empty request id is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host);

      final result = await adapter.respondToPasskey(
        'w1',
        '',
        PasskeyCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('a malformed credential is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host);

      for (final credentialJson in <String>['[]', 'not json']) {
        final result = await adapter.respondToPasskey(
          'w1',
          'p1',
          PasskeyCredential.fromTrusted(credentialJson: credentialJson),
        );
        expect(result.errorOrNull?.code, 'webview.invalidRequest');
      }
      expect(host.passkeyResponses, isEmpty);
    });

    test('a failure without a code is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host);

      final result = await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyFailed.fromTrusted(code: '', message: 'no'),
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('a host failure keeps the request answerable', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host);
      host.voidResult = Result.err(
        AppFailure.unexpected(message: 'down', code: 'webview.timeout'),
      );

      final failed = await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyCancelled.fromTrusted(),
      );
      host.voidResult = Result.ok(null);
      final retried = await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyCancelled.fromTrusted(),
      );

      expect(failed.isErr, isTrue);
      expect(retried.isOk, isTrue);
      expect(host.passkeyResponses, hasLength(2));
    });

    test('a delivered request cannot be answered twice', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host);

      final first = await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyCancelled.fromTrusted(),
      );
      final second = await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyCancelled.fromTrusted(),
      );

      expect(first.isOk, isTrue);
      expect(second.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('a disposed view is refused with webview.disposed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'dispose',
        context: context,
      );

      final result = await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.disposed');
    });

    test('an unsupported platform is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host);
      host.capabilities = passkeyCapabilities(operations: const []);

      final result = await adapter.respondToPasskey(
        'w1',
        'p1',
        PasskeyCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });
  });

  group('notification permission (FR-004, FR-005, SC-003)', () {
    Future<(HostWebViewAdapter, FakeWebViewContentHost)> withRequest() async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.emit(
        NotificationPermissionRequested.fromTrusted(
          webViewId: 'w1',
          requestId: 'p1',
        ),
      );
      await settle();
      return (adapter, host);
    }

    test('a grant is forwarded and enables notifications', () async {
      final (adapter, host) = await withRequest();

      final result = await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationGranted.fromTrusted(),
      );
      final shown = await adapter.showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(result.isOk, isTrue);
      expect(host.permissionResponses.single.$3, 'granted');
      expect(shown.isOk, isTrue);
      expect(host.shownNotifications.single.id, 'n1');
    });

    test('a denial persists for the session', () async {
      final (adapter, host) = await withRequest();

      await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationDenied.fromTrusted(),
      );
      final shown = await adapter.showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(host.permissionResponses.single.$3, 'denied');
      expect(shown.errorOrNull?.code, 'webview.notificationDenied');
      expect(host.shownNotifications, isEmpty);
    });

    test('a default decision is forwarded and does not enable', () async {
      final (adapter, host) = await withRequest();

      await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationDefault.fromTrusted(),
      );
      final shown = await adapter.showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(host.permissionResponses.single.$3, 'default');
      expect(shown.errorOrNull?.code, 'webview.notificationDenied');
    });

    test('a host failure does not record the decision', () async {
      final (adapter, host) = await withRequest();
      host.voidResult = Result.err(
        AppFailure.unexpected(message: 'down', code: 'webview.timeout'),
      );

      final failed = await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationGranted.fromTrusted(),
      );
      host.voidResult = Result.ok(null);
      final shown = await adapter.showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(failed.isErr, isTrue);
      expect(shown.errorOrNull?.code, 'webview.notificationDenied');
    });

    test('a host failure keeps the permission request answerable', () async {
      final (adapter, host) = await withRequest();
      host.voidResult = Result.err(
        AppFailure.unexpected(message: 'down', code: 'webview.timeout'),
      );

      final failed = await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationGranted.fromTrusted(),
      );
      host.voidResult = Result.ok(null);
      final retried = await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationGranted.fromTrusted(),
      );

      expect(failed.isErr, isTrue);
      expect(retried.isOk, isTrue);
      expect(host.permissionResponses, hasLength(2));
    });

    test('an unknown request id is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationGranted.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('an empty request id is refused typed', () async {
      final (adapter, _) = await withRequest();

      final result = await adapter.respondToNotificationPermission(
        'w1',
        '',
        NotificationGranted.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('a disposed view is refused with webview.disposed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'dispose',
        context: context,
      );

      final result = await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationGranted.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.disposed');
    });

    test('an unsupported platform is refused typed', () async {
      final (adapter, host) = await withRequest();
      host.capabilities = passkeyCapabilities(operations: const []);

      final result = await adapter.respondToNotificationPermission(
        'w1',
        'p1',
        NotificationGranted.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('a notification without a title is refused typed', () async {
      final (adapter, _) = await withRequest();

      final result = await adapter.showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: '',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('a notification before any decision is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(result.errorOrNull?.code, 'webview.notificationDenied');
    });

    test('a disposed view cannot show a notification', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'dispose',
        context: context,
      );

      final result = await adapter.showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(result.errorOrNull?.code, 'webview.disposed');
    });

    test('an unsupported platform cannot show a notification', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host, operations: const []);

      final result = await adapter.showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });
  });
}
