import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa/zuraffa.dart';

import '../data/datasources/webview_failure_mapper.dart';
import '../data/platforms/platform_adapter_selector.dart';
import '../domain/entities/capture_log/capture_log.dart';
import '../domain/entities/find_session/find_session.dart';
import '../domain/entities/media_capture_state/media_capture_state.dart';
import '../domain/entities/page_info/page_info.dart';
import '../domain/entities/pdf_document/pdf_document.dart';
import '../domain/entities/print_job/print_job.dart';
import '../domain/entities/screenshot/screenshot.dart';
import '../domain/entities/web_archive/web_archive.dart';
import '../domain/entities/web_history/web_history.dart';
import '../domain/entities/auth_credentials/auth_credentials.dart';
import '../domain/entities/localhost_server/localhost_server.dart';
import '../domain/entities/print_job_list/print_job_list.dart';
import '../domain/entities/proxy_settings/proxy_settings.dart';
import '../domain/entities/service_worker_list/service_worker_list.dart';
import '../domain/entities/tracing_settings/tracing_settings.dart';
import '../domain/entities/web_auth_session_result/web_auth_session_result.dart';
import '../domain/entities/cookie/cookie.dart';
import '../domain/entities/cookie_collection/cookie_collection.dart';
import '../domain/entities/java_script_result/java_script_result.dart';
import '../domain/entities/navigation_state/navigation_state.dart';
import '../domain/entities/storage_snapshot/storage_snapshot.dart';
import '../domain/entities/swept_stores_result/swept_stores_result.dart';
import '../domain/entities/web_view_handle/web_view_handle.dart';
import '../domain/intents/clear_storage_intent.dart';
import '../domain/intents/cancel_print_job_intent/cancel_print_job_intent.dart';
import '../domain/intents/clear_proxy_intent/clear_proxy_intent.dart';
import '../domain/intents/configure_tracing_intent/configure_tracing_intent.dart';
import '../domain/intents/delete_credentials_intent/delete_credentials_intent.dart';
import '../domain/intents/list_print_jobs_intent/list_print_jobs_intent.dart';
import '../domain/intents/list_service_workers_intent/list_service_workers_intent.dart';
import '../domain/intents/read_credentials_intent/read_credentials_intent.dart';
import '../domain/intents/read_proxy_intent/read_proxy_intent.dart';
import '../domain/intents/set_proxy_intent/set_proxy_intent.dart';
import '../domain/intents/start_localhost_server_intent/start_localhost_server_intent.dart';
import '../domain/intents/start_tracing_intent/start_tracing_intent.dart';
import '../domain/intents/start_web_auth_session_intent/start_web_auth_session_intent.dart';
import '../domain/intents/stop_localhost_server_intent/stop_localhost_server_intent.dart';
import '../domain/intents/stop_tracing_intent/stop_tracing_intent.dart';
import '../domain/intents/store_credentials_intent/store_credentials_intent.dart';
import '../domain/intents/unregister_service_worker_intent/unregister_service_worker_intent.dart';
import '../domain/intents/close_browser_intent.dart';
import '../domain/intents/create_headless_webview_intent.dart';
import '../domain/intents/create_webview_intent.dart';
import '../domain/intents/delete_cookie_intent.dart';
import '../domain/intents/dispose_webview_intent.dart';
import '../domain/intents/evaluate_javascript_intent.dart';
import '../domain/intents/go_back_intent.dart';
import '../domain/intents/go_forward_intent.dart';
import '../domain/intents/load_request_intent.dart';
import '../domain/intents/open_browser_intent.dart';
import '../domain/intents/read_captured_exchanges_intent.dart';
import '../domain/intents/read_cookies_intent.dart';
import '../domain/intents/read_navigation_state_intent.dart';
import '../domain/intents/read_storage_intent.dart';
import '../domain/intents/reload_intent.dart';
import '../domain/intents/set_cookie_intent.dart';
import '../domain/intents/start_capture_intent.dart';
import '../domain/intents/stop_capture_intent.dart';
import '../domain/intents/stop_loading_intent.dart';
import '../domain/intents/write_storage_intent.dart';
import '../domain/intents/apply_settings_intent.dart';
import '../domain/intents/capture_screenshot_intent.dart';
import '../domain/intents/clear_find_intent.dart';
import '../domain/intents/create_pdf_intent.dart';
import '../domain/intents/find_in_page_intent.dart';
import '../domain/intents/find_next_intent.dart';
import '../domain/intents/find_previous_intent.dart';
import '../domain/intents/go_to_history_entry_intent.dart';
import '../domain/intents/open_web_archive_intent.dart';
import '../domain/intents/print_page_intent.dart';
import '../domain/intents/read_page_info_intent.dart';
import '../domain/intents/read_web_history_intent.dart';
import '../domain/intents/reload_from_origin_intent.dart';
import '../domain/intents/save_web_archive_intent.dart';
import '../domain/intents/stop_media_capture_intent.dart';
import '../domain/intents/sweep_orphaned_stores_intent.dart';
import '../domain/ports/webview_platform_port.dart';
import '../domain/usecases/clear_storage.dart';
import '../domain/usecases/cancel_print_job.dart';
import '../domain/usecases/clear_proxy.dart';
import '../domain/usecases/configure_tracing.dart';
import '../domain/usecases/delete_credentials.dart';
import '../domain/usecases/list_print_jobs.dart';
import '../domain/usecases/list_service_workers.dart';
import '../domain/usecases/read_credentials.dart';
import '../domain/usecases/read_proxy.dart';
import '../domain/usecases/set_proxy.dart';
import '../domain/usecases/start_localhost_server.dart';
import '../domain/usecases/start_tracing.dart';
import '../domain/usecases/start_web_auth_session.dart';
import '../domain/usecases/stop_localhost_server.dart';
import '../domain/usecases/stop_tracing.dart';
import '../domain/usecases/store_credentials.dart';
import '../domain/usecases/unregister_service_worker.dart';
import '../domain/usecases/close_browser.dart';
import '../domain/usecases/create_headless_web_view.dart';
import '../domain/usecases/create_web_view.dart';
import '../domain/usecases/delete_cookie.dart';
import '../domain/usecases/dispose_web_view.dart';
import '../domain/usecases/evaluate_java_script.dart';
import '../domain/usecases/go_back.dart';
import '../domain/usecases/go_forward.dart';
import '../domain/usecases/load_request.dart';
import '../domain/usecases/open_browser.dart';
import '../domain/usecases/read_captured_exchanges.dart';
import '../domain/usecases/read_cookies.dart';
import '../domain/usecases/read_navigation_state.dart';
import '../domain/usecases/read_storage.dart';
import '../domain/usecases/reload.dart';
import '../domain/usecases/set_cookie.dart';
import '../domain/usecases/start_capture.dart';
import '../domain/usecases/stop_capture.dart';
import '../domain/usecases/stop_loading.dart';
import '../domain/usecases/write_storage.dart';
import '../domain/usecases/apply_settings.dart';
import '../domain/usecases/capture_screenshot.dart';
import '../domain/usecases/clear_find.dart';
import '../domain/usecases/create_pdf.dart';
import '../domain/usecases/find_in_page.dart';
import '../domain/usecases/find_next.dart';
import '../domain/usecases/find_previous.dart';
import '../domain/usecases/go_to_history_entry.dart';
import '../domain/usecases/open_web_archive.dart';
import '../domain/usecases/print_page.dart';
import '../domain/usecases/read_page_info.dart';
import '../domain/usecases/read_web_history.dart';
import '../domain/usecases/reload_from_origin.dart';
import '../domain/usecases/save_web_archive.dart';
import '../domain/usecases/stop_media_capture.dart';
import '../domain/usecases/sweep_orphaned_stores.dart';

/// Registers every WebView use case on a bootstrapped Zuraffa application.
///
/// It is also the package's [ZfaModule]: it owns the persisted
/// [WebViewHandle] descriptor and contributes the failure classifier and
/// cleanup reactions to the bootstrap. Headless admission belongs to the
/// platform adapter's own pool. Every capability arrives through the
/// constructor-injected [port].

part 'webview_module_class.dart';

/// Runs a use case through its [ZfaPipeline] onion.
///
/// [ZfaUseCase.call] already owns the cancellation checkpoint and the
/// typed-failure boundary, so [execute] only has to unwrap the pipeline's
/// [Result] back into the value-or-throw shape the base class expects.
final class _PipelineUseCase<I extends ZorphyIntentBase, O>
    extends ZfaUseCase<I, O> {
  _PipelineUseCase(this._pipeline, this._inner);

  final ZfaPipeline<I, O> _pipeline;
  final ZfaUseCase<I, O> _inner;

  @override
  Future<O> execute(I intent, ZfaContext ctx) async {
    final result = await _pipeline.run(
      intent,
      ctx,
      handler: (input, context) => _inner.call(input, context),
    );
    return result.fold((value) => value, (failure) => throw failure);
  }
}
