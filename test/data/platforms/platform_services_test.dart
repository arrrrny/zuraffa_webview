import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/trace_event/trace_event.dart';
import 'package:zuraffa_webview/src/domain/intents/cancel_print_job_intent/cancel_print_job_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_proxy_intent/clear_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/configure_tracing_intent/configure_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/delete_credentials_intent/delete_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/list_print_jobs_intent/list_print_jobs_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/list_service_workers_intent/list_service_workers_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_credentials_intent/read_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_proxy_intent/read_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_proxy_intent/set_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_localhost_server_intent/start_localhost_server_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_tracing_intent/start_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_web_auth_session_intent/start_web_auth_session_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_localhost_server_intent/stop_localhost_server_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_tracing_intent/stop_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/store_credentials_intent/store_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/unregister_service_worker_intent/unregister_service_worker_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

void main() {
  late FakeWebViewContentHost host;
  late HostWebViewAdapter adapter;
  late ZfaContext context;

  setUp(() {
    host = FakeWebViewContentHost();
    adapter = HostWebViewAdapter(host);
    context = ZfaContext.root(traceId: 'platform-services-test');
  });

  tearDown(() => host.close());

  AppFailure boom() =>
      AppFailure.unexpected(message: 'host failed', code: 'webview.unknown');

  group('proxy (FR-001, FR-002, FR-009)', () {
    test('setProxy validates an empty host', () async {
      final result = await adapter.setProxy(
        SetProxyIntent(host: '', port: 8080, bypassList: const []),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.appliedProxy, isEmpty);
    });

    test('setProxy validates the port range', () async {
      final result = await adapter.setProxy(
        SetProxyIntent(host: 'proxy.test', port: 0, bypassList: const []),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('setProxy sends the configuration and returns it', () async {
      final result = await adapter.setProxy(
        SetProxyIntent(
          host: 'proxy.test',
          port: 8080,
          username: 'u',
          password: 'p',
          bypassList: const ['a.test'],
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.host, 'proxy.test');
      expect(result.valueOrNull?.port, 8080);
      expect(host.appliedProxy['host'], 'proxy.test');
      expect(host.appliedProxy['bypassList'], ['a.test']);
    });

    test('readProxy maps the engine answer', () async {
      host.serviceReadResult = Result.ok(<Object?, Object?>{
        'host': 'proxy.test',
        'port': 'not-an-int',
        'username': 7,
        'password': null,
        'bypassList': [1, 'a.test'],
      });

      final result = await adapter.readProxy(
        ReadProxyIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.host, 'proxy.test');
      expect(result.valueOrNull?.port, isNull);
      expect(result.valueOrNull?.username, isNull);
      expect(result.valueOrNull?.bypassList, ['a.test']);
    });

    test(
      'readProxy treats a non-map answer as the empty configuration',
      () async {
        host.serviceReadResult = Result.ok(null);

        final result = await adapter.readProxy(
          ReadProxyIntent(),
          requestId: 'r',
          context: context,
        );

        expect(result.valueOrNull?.host, isNull);
        expect(result.valueOrNull?.bypassList, isEmpty);
      },
    );

    test('readProxy accepts a real port and bypass list', () async {
      host.serviceReadResult = Result.ok(<Object?, Object?>{
        'host': 'proxy.test',
        'port': 3128,
        'bypassList': ['a.test'],
      });

      final result = await adapter.readProxy(
        ReadProxyIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.port, 3128);
    });

    test('clearProxy clears the process proxy', () async {
      final result = await adapter.clearProxy(
        ClearProxyIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.isOk, isTrue);
      expect(host.clearProxyCalls, 1);
      expect(result.valueOrNull?.host, isNull);
    });
  });

  group('credentials database (FR-003)', () {
    test('storeCredentials validates host, realm and username', () async {
      for (final intent in <StoreCredentialsIntent>[
        StoreCredentialsIntent(
          host: '',
          realm: 'r',
          username: 'u',
          password: 'p',
        ),
        StoreCredentialsIntent(
          host: 'h',
          realm: '',
          username: 'u',
          password: 'p',
        ),
        StoreCredentialsIntent(
          host: 'h',
          realm: 'r',
          username: '',
          password: 'p',
        ),
      ]) {
        final result = await adapter.storeCredentials(
          intent,
          requestId: 'r',
          context: context,
        );
        expect(result.errorOrNull?.code, 'webview.invalidRequest');
      }
      expect(host.storedCredentials, isEmpty);
    });

    test('storeCredentials stores and returns the entry', () async {
      host.serviceReadResult = Result.ok(<Object?, Object?>{
        'host': 'h.test',
        'realm': 'realm',
        'username': 'u',
        'password': 'p',
      });

      final result = await adapter.storeCredentials(
        StoreCredentialsIntent(
          host: 'h.test',
          realm: 'realm',
          username: 'u',
          password: 'p',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.username, 'u');
      expect(host.storedCredentials.single['realm'], 'realm');
    });

    test('storing an existing host and realm updates it', () async {
      for (final password in <String>['old', 'new']) {
        host.serviceReadResult = Result.ok(<Object?, Object?>{
          'host': 'h.test',
          'realm': 'realm',
          'username': 'u',
          'password': password,
        });
        final result = await adapter.storeCredentials(
          StoreCredentialsIntent(
            host: 'h.test',
            realm: 'realm',
            username: 'u',
            password: password,
          ),
          requestId: 'r',
          context: context,
        );
        expect(result.valueOrNull?.password, password);
      }

      // Update is the upsert of one key: the host receives both writes and the
      // last one wins in its database.
      expect(host.storedCredentials, hasLength(2));
      expect(host.storedCredentials.last['password'], 'new');
    });

    test('readCredentials validates and maps the stored entry', () async {
      final invalid = await adapter.readCredentials(
        ReadCredentialsIntent(host: '', realm: 'r'),
        requestId: 'r',
        context: context,
      );
      expect(invalid.errorOrNull?.code, 'webview.invalidRequest');

      host.serviceReadResult = Result.ok(<Object?, Object?>{
        'host': 'h.test',
        'realm': 'realm',
        'username': 'u',
        'password': 'p',
      });
      final result = await adapter.readCredentials(
        ReadCredentialsIntent(host: 'h.test', realm: 'realm'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.username, 'u');
      expect(host.readCredentialQueries.single, ('h.test', 'realm'));
    });

    test('readCredentials fills missing fields from the query', () async {
      host.serviceReadResult = Result.ok(null);

      final result = await adapter.readCredentials(
        ReadCredentialsIntent(host: 'h.test', realm: 'realm'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.host, 'h.test');
      expect(result.valueOrNull?.username, '');
    });

    test(
      'deleteCredentials validates, deletes and reports the query',
      () async {
        final invalid = await adapter.deleteCredentials(
          DeleteCredentialsIntent(host: 'h', realm: ''),
          requestId: 'r',
          context: context,
        );
        expect(invalid.errorOrNull?.code, 'webview.invalidRequest');

        final result = await adapter.deleteCredentials(
          DeleteCredentialsIntent(host: 'h.test', realm: 'realm'),
          requestId: 'r',
          context: context,
        );

        expect(result.valueOrNull?.host, 'h.test');
        expect(host.deletedCredentialQueries.single, ('h.test', 'realm'));
      },
    );
  });

  group('localhost server (FR-004, FR-011)', () {
    test('start validates the root and port', () async {
      for (final intent in <StartLocalhostServerIntent>[
        StartLocalhostServerIntent(root: '', port: 8080),
        StartLocalhostServerIntent(root: '/tmp', port: 70000),
      ]) {
        final result = await adapter.startLocalhostServer(
          intent,
          requestId: 'r',
          context: context,
        );
        expect(result.errorOrNull?.code, 'webview.invalidRequest');
      }
      expect(host.startedServers, isEmpty);
    });

    test('start serves the root and maps the engine answer', () async {
      host.serviceReadResult = Result.ok(<Object?, Object?>{
        'root': '/fixtures',
        'port': 'not-an-int',
        'running': 'yes',
      });

      final result = await adapter.startLocalhostServer(
        StartLocalhostServerIntent(root: '/fixtures', port: 8123),
        requestId: 'r',
        context: context,
      );

      expect(host.startedServers.single, ('/fixtures', 8123));
      expect(result.valueOrNull?.port, 8123);
      expect(result.valueOrNull?.running, isTrue);
    });

    test('start maps a full engine answer', () async {
      host.serviceReadResult = Result.ok(<Object?, Object?>{
        'root': '/served',
        'port': 9000,
        'running': false,
      });

      final result = await adapter.startLocalhostServer(
        StartLocalhostServerIntent(root: '/fixtures', port: 8123),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.root, '/served');
      expect(result.valueOrNull?.port, 9000);
      expect(result.valueOrNull?.running, isFalse);
    });

    test('stop releases the server', () async {
      host.serviceReadResult = Result.ok(null);

      final result = await adapter.stopLocalhostServer(
        StopLocalhostServerIntent(),
        requestId: 'r',
        context: context,
      );

      expect(host.stopServerCalls, 1);
      expect(result.valueOrNull?.running, isFalse);
      expect(result.valueOrNull?.port, 0);
    });
  });

  group('service workers (FR-005)', () {
    test('list maps worker entries and skips malformed ones', () async {
      host.serviceReadResult = Result.ok(<Object?>[
        <Object?, Object?>{'scope': 'https://a.test/', 'state': 'activated'},
        'not-a-map',
      ]);

      final result = await adapter.listServiceWorkers(
        ListServiceWorkersIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.workers, hasLength(1));
      expect(result.valueOrNull?.workers.single.state, 'activated');
      expect(result.valueOrNull?.workers.single.origin, '');
    });

    test('list treats a non-list answer as no workers', () async {
      host.serviceReadResult = Result.ok(null);

      final result = await adapter.listServiceWorkers(
        ListServiceWorkersIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.workers, isEmpty);
    });

    test(
      'unregister validates the scope and returns the remaining workers',
      () async {
        final invalid = await adapter.unregisterServiceWorker(
          UnregisterServiceWorkerIntent(scope: ''),
          requestId: 'r',
          context: context,
        );
        expect(invalid.errorOrNull?.code, 'webview.invalidRequest');

        host.serviceReadResult = Result.ok(<Object?>[
          <Object?, Object?>{'scope': 'https://b.test/', 'state': 'activated'},
        ]);
        final result = await adapter.unregisterServiceWorker(
          UnregisterServiceWorkerIntent(scope: 'https://a.test/'),
          requestId: 'r',
          context: context,
        );

        expect(host.unregisteredScopes.single, 'https://a.test/');
        expect(result.valueOrNull?.workers.single.scope, 'https://b.test/');
      },
    );
  });

  group('tracing (FR-006)', () {
    test('configure validates and feeds start/stop', () async {
      final invalid = await adapter.configureTracing(
        ConfigureTracingIntent(categories: const []),
        requestId: 'r',
        context: context,
      );
      expect(invalid.errorOrNull?.code, 'webview.invalidRequest');

      final configured = await adapter.configureTracing(
        ConfigureTracingIntent(
          categories: const ['network'],
          destination: 'file',
        ),
        requestId: 'r',
        context: context,
      );
      expect(configured.valueOrNull?.categories, ['network']);
      expect(host.tracingConfigs.single['destination'], 'file');

      final started = await adapter.startTracing(
        StartTracingIntent(),
        requestId: 'r',
        context: context,
      );
      expect(started.valueOrNull?.categories, ['network']);

      final stopped = await adapter.stopTracing(
        StopTracingIntent(),
        requestId: 'r',
        context: context,
      );
      expect(stopped.valueOrNull?.destination, 'file');
      expect(host.startTracingCalls, 1);
      expect(host.stopTracingCalls, 1);
    });

    test('start and stop return the settings the host reports', () async {
      host.startTracingResult = Result.ok(<String, Object?>{
        'categories': <Object?>['network', 'render', 7],
        'destination': 'file',
      });
      host.stopTracingResult = Result.ok(<String, Object?>{
        'categories': <String>['network'],
        'destination': 7,
      });

      final started = await adapter.startTracing(
        StartTracingIntent(),
        requestId: 'r',
        context: context,
      );
      expect(started.valueOrNull?.categories, ['network', 'render']);
      expect(started.valueOrNull?.destination, 'file');

      final stopped = await adapter.stopTracing(
        StopTracingIntent(),
        requestId: 'r',
        context: context,
      );
      expect(stopped.valueOrNull?.categories, ['network']);
      expect(stopped.valueOrNull?.destination, isNull);
    });

    test('a host reply without settings keeps the configured ones', () async {
      await adapter.configureTracing(
        ConfigureTracingIntent(
          categories: const ['network'],
          destination: 'file',
        ),
        requestId: 'r',
        context: context,
      );
      host.startTracingResult = Result.ok(null);
      host.stopTracingResult = Result.ok(const <String, Object?>{
        'destination': 'console',
      });

      final started = await adapter.startTracing(
        StartTracingIntent(),
        requestId: 'r',
        context: context,
      );
      expect(started.valueOrNull?.categories, ['network']);
      expect(started.valueOrNull?.destination, 'file');

      final stopped = await adapter.stopTracing(
        StopTracingIntent(),
        requestId: 'r',
        context: context,
      );
      expect(stopped.valueOrNull?.destination, 'file');
    });

    test('trace events arrive on the adapter stream', () async {
      final events = <TraceEvent>[];
      final subscription = adapter.traceEvents.listen(events.add);
      host.emitTrace(
        TraceEvent.fromTrusted(
          name: 'load',
          category: 'network',
          timestampMicros: 5,
        ),
      );
      await pumpEventQueue();
      await subscription.cancel();

      expect(events.single.name, 'load');
    });
  });

  group('web authentication session (FR-007)', () {
    test('start validates the URL scheme', () async {
      for (final url in <String>['file:///tmp/x', 'relative/path']) {
        final result = await adapter.startWebAuthSession(
          StartWebAuthSessionIntent(url: url, callbackScheme: 'app'),
          requestId: 'r',
          context: context,
        );
        expect(result.errorOrNull?.code, 'webview.invalidRequest');
      }
    });

    test('start validates the callback scheme', () async {
      final result = await adapter.startWebAuthSession(
        StartWebAuthSessionIntent(
          url: 'https://login.test/',
          callbackScheme: '',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('start maps a cancellation', () async {
      host.serviceReadResult = Result.ok(<Object?, Object?>{
        'cancelled': true,
        'callbackUrl': 7,
        'errorMessage': 9,
      });

      final result = await adapter.startWebAuthSession(
        StartWebAuthSessionIntent(
          url: 'https://login.test/',
          callbackScheme: 'app',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.cancelled, isTrue);
      expect(result.valueOrNull?.callbackUrl, isNull);
      expect(result.valueOrNull?.errorMessage, isNull);
      expect(host.webAuthCalls.single, ('https://login.test/', 'app'));
    });

    test('start maps a callback URL', () async {
      host.serviceReadResult = Result.ok(<Object?, Object?>{
        'cancelled': false,
        'callbackUrl': 'app://done',
        'errorMessage': 'denied',
      });

      final result = await adapter.startWebAuthSession(
        StartWebAuthSessionIntent(
          url: 'http://login.test/',
          callbackScheme: 'app',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.callbackUrl, 'app://done');
      expect(result.valueOrNull?.errorMessage, 'denied');
    });
  });

  group('print jobs (FR-008)', () {
    test('list maps job entries and skips malformed ones', () async {
      host.serviceReadResult = Result.ok(<Object?>[
        <Object?, Object?>{
          'id': 'job-1',
          'name': 'Invoice',
          'state': 'pending',
        },
        42,
      ]);

      final result = await adapter.listPrintJobs(
        ListPrintJobsIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.jobs.single.id, 'job-1');
      expect(result.valueOrNull?.jobs.single.state, 'pending');
    });

    test('list treats a non-list answer as no jobs', () async {
      host.serviceReadResult = Result.ok(null);

      final result = await adapter.listPrintJobs(
        ListPrintJobsIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.jobs, isEmpty);
    });

    test('cancel validates and returns the remaining jobs', () async {
      final invalid = await adapter.cancelPrintJob(
        CancelPrintJobIntent(jobId: ''),
        requestId: 'r',
        context: context,
      );
      expect(invalid.errorOrNull?.code, 'webview.invalidRequest');

      host.serviceReadResult = Result.ok(<Object?>[
        <Object?, Object?>{'id': 'job-2', 'name': 'Report', 'state': 'pending'},
      ]);
      final result = await adapter.cancelPrintJob(
        CancelPrintJobIntent(jobId: 'job-1'),
        requestId: 'r',
        context: context,
      );

      expect(host.cancelledJobs.single, 'job-1');
      expect(result.valueOrNull?.jobs.single.id, 'job-2');
    });
  });

  group('typed failures (FR-010)', () {
    test('every service forwards a host failure', () async {
      host.serviceVoidResult = Result.err(boom());
      host.serviceReadResult = Result.err(boom());
      host.startTracingResult = Result.err(boom());
      host.stopTracingResult = Result.err(boom());

      void expectFailed(Result<Object?, AppFailure> result) {
        expect(result.isErr, isTrue);
        expect(result.errorOrNull?.code, 'webview.unknown');
      }

      expectFailed(
        await adapter.setProxy(
          SetProxyIntent(host: 'h', port: 1, bypassList: const []),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.readProxy(
          ReadProxyIntent(),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.clearProxy(
          ClearProxyIntent(),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.storeCredentials(
          StoreCredentialsIntent(
            host: 'h',
            realm: 'r',
            username: 'u',
            password: 'p',
          ),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.readCredentials(
          ReadCredentialsIntent(host: 'h', realm: 'r'),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.deleteCredentials(
          DeleteCredentialsIntent(host: 'h', realm: 'r'),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.startLocalhostServer(
          StartLocalhostServerIntent(root: '/tmp', port: 8080),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.stopLocalhostServer(
          StopLocalhostServerIntent(),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.listServiceWorkers(
          ListServiceWorkersIntent(),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.unregisterServiceWorker(
          UnregisterServiceWorkerIntent(scope: 's'),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.configureTracing(
          ConfigureTracingIntent(categories: const ['network']),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.startTracing(
          StartTracingIntent(),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.stopTracing(
          StopTracingIntent(),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.startWebAuthSession(
          StartWebAuthSessionIntent(
            url: 'https://a.test/',
            callbackScheme: 'app',
          ),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.listPrintJobs(
          ListPrintJobsIntent(),
          requestId: 'r',
          context: context,
        ),
      );
      expectFailed(
        await adapter.cancelPrintJob(
          CancelPrintJobIntent(jobId: 'job'),
          requestId: 'r',
          context: context,
        ),
      );
    });
  });
}
