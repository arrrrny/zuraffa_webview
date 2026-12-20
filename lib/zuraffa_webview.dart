/// Zuraffa WebView: an enterprise-grade Flutter WebView built on Zuraffa 8
/// Clean Architecture.
///
/// The public surface is the typed domain vocabulary, the one platform port
/// with its adapters, and the generated use cases behind the controller.
library;

// Platform adapters and the host-backed port.
export 'src/data/platforms/host_webview_adapter.dart';
export 'src/data/platforms/platform_adapter_selector.dart';
export 'src/data/platforms/android/android_webview_adapter.dart';
export 'src/data/platforms/ios/ios_webview_adapter.dart';
export 'src/data/platforms/linux/linux_webview_adapter.dart';
export 'src/data/platforms/windows/windows_webview_adapter.dart';
export 'src/data/platforms/macos/macos_webview_adapter.dart';
export 'src/data/datasources/webview_event_stream.dart';

// Domain vocabulary (all Zorphy-generated).
export 'src/domain/entities/auth_challenge_response/auth_challenge_response.dart';
export 'src/domain/entities/bridge_direction/bridge_direction.dart';
export 'src/domain/entities/bridge_message/bridge_message.dart';
export 'src/domain/entities/browser_chrome_options/browser_chrome_options.dart';
export 'src/domain/entities/captured_exchange/captured_exchange.dart';
export 'src/domain/entities/context_menu_entry/context_menu_entry.dart';
export 'src/domain/entities/context_menu_request/context_menu_request.dart';
export 'src/domain/entities/content_blocker_rule/content_blocker_rule.dart';
export 'src/domain/entities/console_message/console_message.dart';
export 'src/domain/entities/download_progress/download_progress.dart';
export 'src/domain/entities/download_request/download_request.dart';
export 'src/domain/entities/dropped_file/dropped_file.dart';
export 'src/domain/entities/embedded_view_size/embedded_view_size.dart';
export 'src/domain/entities/file_chooser_request/file_chooser_request.dart';
export 'src/domain/entities/java_script_dialog/java_script_dialog.dart';
export 'src/domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
export 'src/domain/entities/java_script_result/java_script_result.dart';
export 'src/domain/entities/permission_request/permission_request.dart';
export 'src/domain/entities/window_request/window_request.dart';
export 'src/domain/entities/keep_alive_config/keep_alive_config.dart';
export 'src/domain/entities/cookie/cookie.dart';
export 'src/domain/entities/cookie_collection/cookie_collection.dart';
export 'src/domain/entities/interception_action/interception_action.dart';
export 'src/domain/entities/interception_rule/interception_rule.dart';
export 'src/domain/entities/injection_content/injection_content.dart';
export 'src/domain/entities/mixed_content_mode/mixed_content_mode.dart';
export 'src/domain/entities/navigation_state/navigation_state.dart';
export 'src/domain/entities/effective_settings/effective_settings.dart';
export 'src/domain/entities/page_info/page_info.dart';
export 'src/domain/entities/settings_report/settings_report.dart';
export 'src/domain/entities/unsupported_setting/unsupported_setting.dart';
export 'src/domain/entities/notification_permission/notification_permission.dart';
export 'src/domain/entities/passkey_request/passkey_request.dart';
export 'src/domain/entities/passkey_result/passkey_result.dart';
export 'src/domain/entities/platform_capabilities/platform_capabilities.dart';
export 'src/domain/entities/same_site_policy/same_site_policy.dart';
export 'src/domain/entities/script_injection_time/script_injection_time.dart';
export 'src/domain/entities/user_script/user_script.dart';
export 'src/domain/entities/user_script_group/user_script_group.dart';
export 'src/domain/entities/web_history/web_history.dart';
export 'src/domain/entities/web_history_entry/web_history_entry.dart';
export 'src/domain/entities/web_message/web_message.dart';
export 'src/domain/entities/web_message_channel/web_message_channel.dart';
export 'src/domain/entities/web_notification/web_notification.dart';
export 'src/domain/entities/web_resource_error/web_resource_error.dart';
export 'src/domain/entities/web_view_configuration/web_view_configuration.dart';
export 'src/domain/entities/web_view_event/web_view_event.dart';
export 'src/domain/entities/web_view_handle/web_view_handle.dart';
export 'src/domain/entities/web_view_http_method/web_view_http_method.dart';
export 'src/domain/entities/web_view_load_type/web_view_load_type.dart';
export 'src/domain/entities/web_view_request/web_view_request.dart';
export 'src/domain/entities/web_view_settings/web_view_settings.dart';

// The single platform port.
export 'src/domain/ports/webview_platform_port.dart';

// Intents and generated use cases.
export 'src/domain/intents/create_webview_intent.dart';
export 'src/domain/intents/dispose_webview_intent.dart';
export 'src/domain/intents/go_back_intent.dart';
export 'src/domain/intents/go_forward_intent.dart';
export 'src/domain/intents/load_request_intent.dart';
export 'src/domain/intents/read_navigation_state_intent.dart';
export 'src/domain/intents/reload_intent.dart';
export 'src/domain/intents/stop_loading_intent.dart';
export 'src/domain/usecases/create_web_view.dart';
export 'src/domain/usecases/dispose_web_view.dart';
export 'src/domain/usecases/go_back.dart';
export 'src/domain/usecases/go_forward.dart';
export 'src/domain/usecases/load_request.dart';
export 'src/domain/usecases/read_navigation_state.dart';
export 'src/domain/usecases/reload.dart';
export 'src/domain/usecases/stop_loading.dart';
export 'src/domain/intents/go_to_history_entry_intent.dart';
export 'src/domain/intents/read_effective_settings_intent.dart';
export 'src/domain/intents/read_page_info_intent.dart';
export 'src/domain/intents/read_web_history_intent.dart';
export 'src/domain/intents/reload_from_origin_intent.dart';
export 'src/domain/usecases/go_to_history_entry.dart';
export 'src/domain/usecases/read_effective_settings.dart';
export 'src/domain/usecases/read_page_info.dart';
export 'src/domain/usecases/read_web_history.dart';
export 'src/domain/usecases/reload_from_origin.dart';

// Presentation facade.
export 'src/presentation/webview/webview_controller.dart';
export 'src/presentation/webview/webview_platform_surface.dart';
export 'src/presentation/webview/webview_widget.dart';
export 'src/presentation/webview/embedded_webview.dart';
export 'src/presentation/webview/webview_context_menu.dart';
export 'src/presentation/webview/webview_file_drop.dart';
export 'src/presentation/webview/webview_input.dart';
export 'src/presentation/webview/webview_keep_alive.dart';
export 'src/presentation/webview/webview_pull_to_refresh.dart';
export 'src/presentation/webview/webview_scroll_policy.dart';

// The package's DI module, so a host can compose every use case and the
// persisted handle descriptor through the public API.
export 'src/di/webview_module.dart';

export 'src/data/datasources/bridge_protocol.dart';
export 'src/data/datasources/bridge_runtime.dart';
export 'src/data/datasources/capture_buffer.dart';
export 'src/data/datasources/capture_recorder.dart';
export 'src/data/datasources/capture_session.dart';
export 'src/data/datasources/cookie_jar.dart';
export 'src/data/datasources/profile_store_registry.dart';
export 'src/data/datasources/headless_view_pool.dart';
export 'src/data/datasources/interception_evaluator.dart';
export 'src/data/datasources/injection_content_resolver.dart';
export 'src/data/datasources/javascript_result_mapper.dart';
export 'src/data/datasources/secret_redactor.dart';
export 'src/data/datasources/webview_failure_mapper.dart';
export 'src/data/datasources/webview_lifecycle_owner.dart';
export 'src/data/datasources/web_view_session_data_source.dart';
export 'src/presentation/browser/in_app_browser.dart';
export 'src/presentation/webview/headless_webview.dart';
export 'src/domain/entities/capture_log/capture_log.dart';
export 'src/domain/entities/storage_snapshot/storage_snapshot.dart';
export 'src/domain/intents/create_headless_webview_intent.dart';
export 'src/domain/intents/read_cookies_intent.dart';
export 'src/domain/intents/set_cookie_intent.dart';
export 'src/domain/intents/delete_cookie_intent.dart';
export 'src/domain/intents/write_storage_intent.dart';
export 'src/domain/intents/read_storage_intent.dart';
export 'src/domain/intents/clear_storage_intent.dart';
export 'src/domain/intents/start_capture_intent.dart';
export 'src/domain/intents/stop_capture_intent.dart';
export 'src/domain/intents/read_captured_exchanges_intent.dart';
export 'src/domain/intents/open_browser_intent.dart';
export 'src/domain/intents/close_browser_intent.dart';
export 'src/domain/intents/evaluate_javascript_intent.dart';
export 'src/domain/usecases/create_headless_web_view.dart';
export 'src/domain/usecases/read_cookies.dart';
export 'src/domain/usecases/set_cookie.dart';
export 'src/domain/usecases/delete_cookie.dart';
export 'src/domain/usecases/write_storage.dart';
export 'src/domain/usecases/read_storage.dart';
export 'src/domain/usecases/clear_storage.dart';
export 'src/domain/usecases/start_capture.dart';
export 'src/domain/usecases/stop_capture.dart';
export 'src/domain/usecases/read_captured_exchanges.dart';
export 'src/domain/usecases/open_browser.dart';
export 'src/domain/usecases/close_browser.dart';
export 'src/domain/usecases/evaluate_java_script.dart';

// Media, print and capture (spec 008).
export 'src/domain/entities/find_session/find_session.dart';
export 'src/domain/entities/media_capture_state/media_capture_state.dart';
export 'src/domain/entities/pdf_document/pdf_document.dart';
export 'src/domain/entities/pdf_margins/pdf_margins.dart';
export 'src/domain/entities/pdf_options/pdf_options.dart';
export 'src/domain/entities/pdf_page_size/pdf_page_size.dart';
export 'src/domain/entities/print_job/print_job.dart';
export 'src/domain/entities/print_job_state/print_job_state.dart';
export 'src/domain/entities/print_settings/print_settings.dart';
export 'src/domain/entities/screenshot/screenshot.dart';
export 'src/domain/entities/web_archive/web_archive.dart';
export 'src/domain/intents/capture_screenshot_intent.dart';
export 'src/domain/intents/clear_find_intent.dart';
export 'src/domain/intents/create_pdf_intent.dart';
export 'src/domain/intents/find_in_page_intent.dart';
export 'src/domain/intents/find_next_intent.dart';
export 'src/domain/intents/find_previous_intent.dart';
export 'src/domain/intents/open_web_archive_intent.dart';
export 'src/domain/intents/print_page_intent.dart';
export 'src/domain/intents/save_web_archive_intent.dart';
export 'src/domain/intents/stop_media_capture_intent.dart';
export 'src/domain/usecases/capture_screenshot.dart';
export 'src/domain/usecases/clear_find.dart';
export 'src/domain/usecases/create_pdf.dart';
export 'src/domain/usecases/find_in_page.dart';
export 'src/domain/usecases/find_next.dart';
export 'src/domain/usecases/find_previous.dart';
export 'src/domain/usecases/open_web_archive.dart';
export 'src/domain/usecases/print_page.dart';
export 'src/domain/usecases/save_web_archive.dart';
export 'src/domain/usecases/stop_media_capture.dart';
export 'src/data/datasources/print_job_manager.dart';

// Platform services (spec 010): proxy, credentials, localhost server,
// service workers, tracing, web-auth session and print jobs.
export 'src/domain/entities/auth_credentials/auth_credentials.dart';
export 'src/domain/entities/localhost_server/localhost_server.dart';
export 'src/domain/entities/print_job_info/print_job_info.dart';
export 'src/domain/entities/print_job_list/print_job_list.dart';
export 'src/domain/entities/proxy_settings/proxy_settings.dart';
export 'src/domain/entities/service_worker_info/service_worker_info.dart';
export 'src/domain/entities/service_worker_list/service_worker_list.dart';
export 'src/domain/entities/trace_event/trace_event.dart';
export 'src/domain/entities/tracing_settings/tracing_settings.dart';
export 'src/domain/entities/web_auth_session_result/web_auth_session_result.dart';
export 'src/domain/intents/cancel_print_job_intent/cancel_print_job_intent.dart';
export 'src/domain/intents/clear_proxy_intent/clear_proxy_intent.dart';
export 'src/domain/intents/configure_tracing_intent/configure_tracing_intent.dart';
export 'src/domain/intents/delete_credentials_intent/delete_credentials_intent.dart';
export 'src/domain/intents/list_print_jobs_intent/list_print_jobs_intent.dart';
export 'src/domain/intents/list_service_workers_intent/list_service_workers_intent.dart';
export 'src/domain/intents/read_credentials_intent/read_credentials_intent.dart';
export 'src/domain/intents/read_proxy_intent/read_proxy_intent.dart';
export 'src/domain/intents/set_proxy_intent/set_proxy_intent.dart';
export 'src/domain/intents/start_localhost_server_intent/start_localhost_server_intent.dart';
export 'src/domain/intents/start_tracing_intent/start_tracing_intent.dart';
export 'src/domain/intents/start_web_auth_session_intent/start_web_auth_session_intent.dart';
export 'src/domain/intents/stop_localhost_server_intent/stop_localhost_server_intent.dart';
export 'src/domain/intents/stop_tracing_intent/stop_tracing_intent.dart';
export 'src/domain/intents/store_credentials_intent/store_credentials_intent.dart';
export 'src/domain/intents/unregister_service_worker_intent/unregister_service_worker_intent.dart';
export 'src/domain/usecases/cancel_print_job.dart';
export 'src/domain/usecases/clear_proxy.dart';
export 'src/domain/usecases/configure_tracing.dart';
export 'src/domain/usecases/delete_credentials.dart';
export 'src/domain/usecases/list_print_jobs.dart';
export 'src/domain/usecases/list_service_workers.dart';
export 'src/domain/usecases/read_credentials.dart';
export 'src/domain/usecases/read_proxy.dart';
export 'src/domain/usecases/set_proxy.dart';
export 'src/domain/usecases/start_localhost_server.dart';
export 'src/domain/usecases/start_tracing.dart';
export 'src/domain/usecases/start_web_auth_session.dart';
export 'src/domain/usecases/stop_localhost_server.dart';
export 'src/domain/usecases/stop_tracing.dart';
export 'src/domain/usecases/store_credentials.dart';
export 'src/domain/usecases/unregister_service_worker.dart';
