import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/notification_permission/notification_permission.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_request/passkey_request.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_result/passkey_result.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

Future<WebViewController> liveController(RecordingWebViewPort port) async {
  final created = await WebViewController.create(port: port);
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return created.valueOrNull!;
}

PasskeyRequested passkeyRequest() => PasskeyRequested.fromTrusted(
  webViewId: 'w1',
  request: PasskeyRequest.fromTrusted(
    requestId: 'p1',
    kind: 'create',
    relyingParty: 'a.test',
    challenge: 'Y2hhbGxlbmdl',
    userJson: '{"id":"u1"}',
    optionsJson: '{"userVerification":"required"}',
  ),
);

Future<void> settle() => Future<void>.delayed(Duration.zero);

void main() {
  group('WebViewController passkeys (FR-001, FR-002)', () {
    test('a page request surfaces as a typed PasskeyRequest', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final requests = <PasskeyRequest>[];
      controller.passkeyRequests.listen(requests.add);

      port.emit(passkeyRequest());
      await settle();

      final request = requests.single;
      expect(request.requestId, 'p1');
      expect(request.kind, 'create');
      expect(request.relyingParty, 'a.test');
      expect(request.challenge, 'Y2hhbGxlbmdl');
      expect(request.userJson, '{"id":"u1"}');
      expect(request.optionsJson, '{"userVerification":"required"}');
      await controller.dispose();
    });

    test('a credential answer is forwarded to the port', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final credential = PasskeyCredential.fromTrusted(
        credentialJson: '{"id":"c"}',
      );

      final result = await controller.respondToPasskey(
        requestId: 'p1',
        result: credential,
      );

      expect(result.isOk, isTrue);
      expect(port.respondToPasskeyCalls, 1);
      expect(port.passkeyRequestId, 'p1');
      expect(port.passkeyResult, credential);
      await controller.dispose();
    });

    test('a cancellation is forwarded as its typed result', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);

      await controller.respondToPasskey(
        requestId: 'p1',
        result: PasskeyCancelled.fromTrusted(),
      );

      expect(port.passkeyResult, isA<PasskeyCancelled>());
      await controller.dispose();
    });

    test('a disposed view refuses the answer', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      await controller.dispose();

      final result = await controller.respondToPasskey(
        requestId: 'p1',
        result: PasskeyCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.disposed');
      expect(port.respondToPasskeyCalls, 0);
    });
  });

  group('WebViewController notifications (FR-004..FR-006)', () {
    test('a permission request surfaces and its answer is forwarded', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final requests = <NotificationPermissionRequested>[];
      controller.notificationPermissionRequests.listen(requests.add);

      port.emit(
        NotificationPermissionRequested.fromTrusted(
          webViewId: 'w1',
          requestId: 'p1',
        ),
      );
      await settle();
      final result = await controller.respondToNotificationPermission(
        requestId: requests.single.requestId,
        permission: NotificationGranted.fromTrusted(),
      );

      expect(result.isOk, isTrue);
      expect(port.respondToNotificationPermissionCalls, 1);
      expect(port.permissionRequestId, 'p1');
      expect(port.permission, isA<NotificationGranted>());
      await controller.dispose();
    });

    test('a click surfaces with its payload', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final clicks = <WebNotification>[];
      controller.notificationClicks.listen(clicks.add);

      port.emit(
        NotificationClicked.fromTrusted(
          webViewId: 'w1',
          notification: WebNotification.fromTrusted(
            id: 'n1',
            title: 'T',
            body: 'B',
            dataJson: '{"a":1}',
          ),
        ),
      );
      await settle();

      final click = clicks.single;
      expect(click.id, 'n1');
      expect(click.title, 'T');
      expect(click.body, 'B');
      expect(click.dataJson, '{"a":1}');
      await controller.dispose();
    });

    test('showing a notification is forwarded', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final notification = WebNotification.fromTrusted(
        id: 'n1',
        title: 'T',
        body: 'B',
        dataJson: '{}',
      );

      final result = await controller.showNotification(notification);

      expect(result.isOk, isTrue);
      expect(port.showNotificationCalls, 1);
      expect(port.shownNotification, notification);
      await controller.dispose();
    });

    test('a disposed view refuses permission and display', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      await controller.dispose();

      final answered = await controller.respondToNotificationPermission(
        requestId: 'p1',
        permission: NotificationDenied.fromTrusted(),
      );
      final shown = await controller.showNotification(
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(answered.errorOrNull?.code, 'webview.disposed');
      expect(shown.errorOrNull?.code, 'webview.disposed');
      expect(port.respondToNotificationPermissionCalls, 0);
      expect(port.showNotificationCalls, 0);
    });
  });
}
