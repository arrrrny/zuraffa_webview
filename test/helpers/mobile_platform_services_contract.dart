import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/media_capture_state/media_capture_state.dart';
import 'package:zuraffa_webview/src/domain/intents/cancel_print_job_intent/cancel_print_job_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_proxy_intent/clear_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/configure_tracing_intent/configure_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/delete_credentials_intent/delete_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/list_print_jobs_intent/list_print_jobs_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/list_service_workers_intent/list_service_workers_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/open_web_archive_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_credentials_intent/read_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_proxy_intent/read_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/save_web_archive_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_proxy_intent/set_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_localhost_server_intent/start_localhost_server_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_tracing_intent/start_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_localhost_server_intent/stop_localhost_server_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_media_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_tracing_intent/stop_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/store_credentials_intent/store_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/unregister_service_worker_intent/unregister_service_worker_intent.dart';

import 'platform_port_contract.dart';

/// Runs the Spec 008/010 platform-service contract over a native adapter
/// (issue #85): proxy, credentials DB, localhost server, service workers,
/// tracing, print jobs, web archives and media capture.
///
/// Every operation is invoked once. Operations named in [platformRules] are
/// the ones the platform documents as refused because it exposes no public
/// API for them; those alone must answer `webview.unsupported` without
/// touching the host. Every other operation must reach the host and decode a
/// well-formed reply into its typed value.
///
/// [unsupportedProxyFeatures] names the proxy capabilities the platform's
/// engine documents as unsupported (`credentials`, `bypassList`, `tls`): a
/// `setProxy` carrying one must answer `webview.unsupported` before it
/// reaches the host.
void runPlatformServicesContract(
  String name,
  PortHarness Function() harnessFactory, {
  Set<String> platformRules = const <String>{},
  Set<String> unsupportedProxyFeatures = const <String>{},
}) {
  group('$name platform services contract', () {
    late PortHarness harness;
    late ZfaContext context;
    late String viewId;

    setUp(() async {
      harness = harnessFactory();
      context = ZfaContext.root(traceId: 'platform-services');
      final created = await harness.port.createView(
        CreateWebViewIntent(
          profileId: 'default',
          initialUrl: 'https://a.test/',
          settingsJson: '{}',
        ),
        requestId: 'create',
        context: context,
      );
      expect(
        created.isOk,
        isTrue,
        reason: 'create failed: ${created.errorOrNull}',
      );
      viewId = created.valueOrNull!.id;
    });

    tearDown(() => harness.close());

    /// Invokes [op] and asserts the platform's documented outcome.
    Future<Result<T, AppFailure>> call<T>(
      String op,
      Future<Result<T, AppFailure>> Function() invoke,
    ) async {
      final before = harness.platformCalls;
      final result = await invoke();
      if (platformRules.contains(op)) {
        expect(result.errorOrNull?.code, 'webview.unsupported', reason: op);
        if (before != null) {
          expect(
            harness.platformCalls,
            before,
            reason: '$op is a platform rule but reached the host',
          );
        }
      } else {
        expect(
          result.isOk,
          isTrue,
          reason: '$op failed: ${result.errorOrNull}',
        );
        if (before != null) {
          expect(
            harness.platformCalls,
            greaterThan(before),
            reason: '$op is declared but did not reach the host',
          );
        }
      }
      return result;
    }

    test('proxy sets, reads and clears the configuration', () async {
      final bypassList = unsupportedProxyFeatures.contains('bypassList')
          ? const <String>[]
          : const ['a.test'];
      final set = await call(
        'setProxy',
        () => harness.port.setProxy(
          SetProxyIntent(
            host: 'proxy.test',
            port: 3128,
            bypassList: bypassList,
          ),
          requestId: 'set-proxy',
          context: context,
        ),
      );
      if (!platformRules.contains('setProxy')) {
        expect(set.valueOrNull!.host, 'proxy.test');
        expect(set.valueOrNull!.port, 3128);
        expect(set.valueOrNull!.bypassList, bypassList);
      }

      final read = await call(
        'readProxy',
        () => harness.port.readProxy(
          ReadProxyIntent(),
          requestId: 'read-proxy',
          context: context,
        ),
      );
      if (!platformRules.contains('readProxy')) {
        expect(read.valueOrNull!.host, 'proxy.test');
        expect(read.valueOrNull!.port, 3128);
      }

      final cleared = await call(
        'clearProxy',
        () => harness.port.clearProxy(
          ClearProxyIntent(),
          requestId: 'clear-proxy',
          context: context,
        ),
      );
      if (!platformRules.contains('clearProxy')) {
        expect(cleared.valueOrNull!.host, isNull);
      }
    });

    test('proxy refuses features the platform cannot honor', () async {
      for (final feature in unsupportedProxyFeatures) {
        final intent = switch (feature) {
          'credentials' => SetProxyIntent(
            host: 'proxy.test',
            port: 3128,
            username: 'user',
            password: 'secret',
            bypassList: const <String>[],
          ),
          'bypassList' => SetProxyIntent(
            host: 'proxy.test',
            port: 3128,
            bypassList: const <String>['a.test'],
          ),
          'tls' => SetProxyIntent(
            host: 'https://proxy.test',
            port: 3128,
            bypassList: const <String>[],
          ),
          _ => throw ArgumentError.value(feature, 'unsupportedProxyFeatures'),
        };
        final before = harness.platformCalls;
        final result = await harness.port.setProxy(
          intent,
          requestId: 'refuse-$feature',
          context: context,
        );

        expect(
          result.errorOrNull?.code,
          'webview.unsupported',
          reason: feature,
        );
        if (before != null) {
          expect(
            harness.platformCalls,
            before,
            reason: '$feature is documented unsupported but reached the host',
          );
        }
      }
    });

    test('credentials store, read and delete', () async {
      final stored = await call(
        'storeCredentials',
        () => harness.port.storeCredentials(
          StoreCredentialsIntent(
            host: 'a.test',
            realm: 'realm',
            username: 'user',
            password: 'secret',
          ),
          requestId: 'store',
          context: context,
        ),
      );
      if (!platformRules.contains('storeCredentials')) {
        expect(stored.valueOrNull!.username, 'user');
        expect(stored.valueOrNull!.password, 'secret');
      }

      final read = await call(
        'readCredentials',
        () => harness.port.readCredentials(
          ReadCredentialsIntent(host: 'a.test', realm: 'realm'),
          requestId: 'read',
          context: context,
        ),
      );
      if (!platformRules.contains('readCredentials')) {
        expect(read.valueOrNull!.host, 'a.test');
        expect(read.valueOrNull!.realm, 'realm');
      }

      final deleted = await call(
        'deleteCredentials',
        () => harness.port.deleteCredentials(
          DeleteCredentialsIntent(host: 'a.test', realm: 'realm'),
          requestId: 'delete',
          context: context,
        ),
      );
      if (!platformRules.contains('deleteCredentials')) {
        expect(deleted.valueOrNull!.host, 'a.test');
      }
    });

    test('the localhost server starts and stops', () async {
      final started = await call(
        'startLocalhostServer',
        () => harness.port.startLocalhostServer(
          StartLocalhostServerIntent(root: '/tmp', port: 8080),
          requestId: 'start-server',
          context: context,
        ),
      );
      if (!platformRules.contains('startLocalhostServer')) {
        expect(started.valueOrNull!.running, isTrue);
        expect(started.valueOrNull!.root, '/tmp');
        expect(started.valueOrNull!.port, 8080);
      }

      final stopped = await call(
        'stopLocalhostServer',
        () => harness.port.stopLocalhostServer(
          StopLocalhostServerIntent(),
          requestId: 'stop-server',
          context: context,
        ),
      );
      if (!platformRules.contains('stopLocalhostServer')) {
        expect(stopped.valueOrNull!.running, isFalse);
      }
    });

    test('service workers list and unregister', () async {
      final listed = await call(
        'listServiceWorkers',
        () => harness.port.listServiceWorkers(
          ListServiceWorkersIntent(),
          requestId: 'workers',
          context: context,
        ),
      );
      if (!platformRules.contains('listServiceWorkers')) {
        expect(listed.valueOrNull!.workers.single.scope, 'https://a.test/');
      }

      final remaining = await call(
        'unregisterServiceWorker',
        () => harness.port.unregisterServiceWorker(
          UnregisterServiceWorkerIntent(scope: 'https://a.test/'),
          requestId: 'unregister',
          context: context,
        ),
      );
      if (!platformRules.contains('unregisterServiceWorker')) {
        expect(remaining.valueOrNull!.workers, isEmpty);
      }
    });

    test('tracing configures, starts and stops', () async {
      final configured = await call(
        'configureTracing',
        () => harness.port.configureTracing(
          ConfigureTracingIntent(categories: const ['webview']),
          requestId: 'configure',
          context: context,
        ),
      );
      if (!platformRules.contains('configureTracing')) {
        expect(configured.valueOrNull!.categories, ['webview']);
      }

      final started = await call(
        'startTracing',
        () => harness.port.startTracing(
          StartTracingIntent(),
          requestId: 'start',
          context: context,
        ),
      );
      if (!platformRules.contains('startTracing')) {
        expect(started.valueOrNull!.categories, ['webview']);
      }

      final stopped = await call(
        'stopTracing',
        () => harness.port.stopTracing(
          StopTracingIntent(),
          requestId: 'stop',
          context: context,
        ),
      );
      if (!platformRules.contains('stopTracing')) {
        expect(stopped.valueOrNull!.categories, ['webview']);
      }
    });

    test('print jobs list and cancel', () async {
      final listed = await call(
        'listPrintJobs',
        () => harness.port.listPrintJobs(
          ListPrintJobsIntent(),
          requestId: 'jobs',
          context: context,
        ),
      );
      if (!platformRules.contains('listPrintJobs')) {
        expect(listed.valueOrNull!.jobs.single.id, 'print-1');
      }

      final remaining = await call(
        'cancelPrintJob',
        () => harness.port.cancelPrintJob(
          CancelPrintJobIntent(jobId: 'print-1'),
          requestId: 'cancel',
          context: context,
        ),
      );
      if (!platformRules.contains('cancelPrintJob')) {
        expect(remaining.valueOrNull!.jobs, isEmpty);
      }
    });

    test('web archives save and reopen', () async {
      final saved = await call(
        'saveWebArchive',
        () => harness.port.saveWebArchive(
          SaveWebArchiveIntent(webViewId: viewId),
          requestId: 'save',
          context: context,
        ),
      );
      if (!platformRules.contains('saveWebArchive')) {
        expect(saved.valueOrNull!.bytes, utf8.encode('%WebArchive'));
        expect(saved.valueOrNull!.mimeType, 'application/x-webarchive');
      }

      final opened = await call(
        'openWebArchive',
        () => harness.port.openWebArchive(
          OpenWebArchiveIntent(
            webViewId: viewId,
            data: utf8.encode('%WebArchive'),
            mimeType: 'application/x-webarchive',
          ),
          requestId: 'open',
          context: context,
        ),
      );
      if (!platformRules.contains('openWebArchive')) {
        expect(opened.valueOrNull!.id, viewId);
      }
    });

    test('media capture stops', () async {
      final stopped = await call(
        'stopMediaCapture',
        () => harness.port.stopMediaCapture(
          StopMediaCaptureIntent(webViewId: viewId),
          requestId: 'media',
          context: context,
        ),
      );
      if (!platformRules.contains('stopMediaCapture')) {
        final state = stopped.valueOrNull!;
        expect(state, isA<MediaCaptureStopped>());
        expect((state as MediaCaptureStopped).camera, isTrue);
        expect(state.microphone, isFalse);
      }
    });
  });
}
