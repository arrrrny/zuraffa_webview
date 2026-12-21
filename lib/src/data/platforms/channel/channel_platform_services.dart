part of 'method_channel_webview_content_host.dart';

mixin _ChannelPlatformServices on _MethodChannelHostCore {
  @override
  Stream<TraceEvent> get traceEvents => _traceEvents.stream;

  @override
  Future<Result<void, AppFailure>> setProxy(Map<String, Object?> settings) =>
      _void('setProxy', settings);

  @override
  Future<Result<void, AppFailure>> clearProxy({String? profileId}) =>
      _void('clearProxy', <String, Object?>{'profileId': profileId});

  @override
  Future<Result<Object?, AppFailure>> readProxy({String? profileId}) =>
      _invoke('readProxy', <String, Object?>{'profileId': profileId});

  @override
  Future<Result<Object?, AppFailure>> storeCredentials(
    Map<String, Object?> credentials,
  ) => _invoke('storeCredentials', credentials);

  @override
  Future<Result<Object?, AppFailure>> readCredentials(
    String host,
    String realm,
  ) => _invoke('readCredentials', {'host': host, 'realm': realm});

  @override
  Future<Result<void, AppFailure>> deleteCredentials(
    String host,
    String realm,
  ) => _void('deleteCredentials', {'host': host, 'realm': realm});

  @override
  Future<Result<Object?, AppFailure>> startLocalhostServer(
    String root,
    int port,
  ) => _invoke('startLocalhostServer', {'root': root, 'port': port});

  @override
  Future<Result<Object?, AppFailure>> stopLocalhostServer() =>
      _invoke('stopLocalhostServer', const {});

  @override
  Future<Result<Object?, AppFailure>> listServiceWorkers() =>
      _invoke('listServiceWorkers', const {});

  @override
  Future<Result<Object?, AppFailure>> unregisterServiceWorker(String scope) =>
      _invoke('unregisterServiceWorker', {'scope': scope});

  @override
  Future<Result<void, AppFailure>> configureTracing(
    Map<String, Object?> settings,
  ) => _void('configureTracing', settings);

  @override
  Future<Result<Object?, AppFailure>> startTracing() =>
      _invoke('startTracing', const {});

  @override
  Future<Result<Object?, AppFailure>> stopTracing() =>
      _invoke('stopTracing', const {});

  @override
  Future<Result<Object?, AppFailure>> startWebAuthSession(
    String url,
    String callbackScheme,
  ) => _invoke('startWebAuthSession', {
    'url': url,
    'callbackScheme': callbackScheme,
  });

  @override
  Future<Result<Object?, AppFailure>> listPrintJobs() =>
      _invoke('listPrintJobs', const {});

  @override
  Future<Result<Object?, AppFailure>> cancelPrintJob(String jobId) =>
      _invoke('cancelPrintJob', {'jobId': jobId});
}
