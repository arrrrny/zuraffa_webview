import 'package:zuraffa_core/zuraffa_core.dart';

import '../entities/effective_settings/effective_settings.dart';
import '../entities/auth_challenge_response/auth_challenge_response.dart';
import '../entities/auth_credentials/auth_credentials.dart';
import '../entities/capture_log/capture_log.dart';
import '../entities/cookie/cookie.dart';
import '../entities/localhost_server/localhost_server.dart';
import '../entities/print_job_list/print_job_list.dart';
import '../entities/proxy_settings/proxy_settings.dart';
import '../entities/service_worker_list/service_worker_list.dart';
import '../entities/trace_event/trace_event.dart';
import '../entities/tracing_settings/tracing_settings.dart';
import '../entities/web_auth_session_result/web_auth_session_result.dart';
import '../entities/content_blocker_rule/content_blocker_rule.dart';
import '../entities/injection_content/injection_content.dart';
import '../entities/interception_rule/interception_rule.dart';
import '../entities/java_script_dialog_response/java_script_dialog_response.dart';
import '../entities/script_injection_time/script_injection_time.dart';
import '../entities/user_script/user_script.dart';
import '../entities/user_script_group/user_script_group.dart';
import '../entities/web_message/web_message.dart';
import '../entities/web_message_channel/web_message_channel.dart';
import '../entities/cookie_collection/cookie_collection.dart';
import '../entities/find_session/find_session.dart';
import '../entities/media_capture_state/media_capture_state.dart';
import '../entities/print_job/print_job.dart';
import '../entities/screenshot/screenshot.dart';
import '../entities/web_archive/web_archive.dart';
import '../entities/dropped_file/dropped_file.dart';
import '../entities/java_script_result/java_script_result.dart';
import '../entities/navigation_state/navigation_state.dart';
import '../entities/pdf_document/pdf_document.dart';
import '../entities/notification_permission/notification_permission.dart';
import '../entities/page_info/page_info.dart';
import '../entities/passkey_result/passkey_result.dart';
import '../entities/storage_snapshot/storage_snapshot.dart';
import '../entities/swept_stores_result/swept_stores_result.dart';
import '../entities/web_history/web_history.dart';
import '../entities/platform_capabilities/platform_capabilities.dart';
import '../entities/web_notification/web_notification.dart';
import '../entities/web_view_event/web_view_event.dart';
import '../entities/web_view_handle/web_view_handle.dart';
import '../intents/read_effective_settings_intent.dart';
import '../intents/apply_settings_intent.dart';
import '../intents/capture_screenshot_intent.dart';
import '../intents/clear_find_intent.dart';
import '../intents/clear_storage_intent.dart';
import '../intents/close_browser_intent.dart';
import '../intents/create_headless_webview_intent.dart';
import '../intents/create_pdf_intent.dart';
import '../intents/create_webview_intent.dart';
import '../intents/delete_cookie_intent.dart';
import '../intents/dispose_webview_intent.dart';
import '../intents/evaluate_javascript_intent.dart';
import '../intents/find_in_page_intent.dart';
import '../intents/find_next_intent.dart';
import '../intents/find_previous_intent.dart';
import '../intents/go_back_intent.dart';
import '../intents/go_forward_intent.dart';
import '../intents/go_to_history_entry_intent.dart';
import '../intents/open_web_archive_intent.dart';
import '../intents/print_page_intent.dart';
import '../intents/read_page_info_intent.dart';
import '../intents/read_web_history_intent.dart';
import '../intents/reload_from_origin_intent.dart';
import '../intents/load_request_intent.dart';
import '../intents/open_browser_intent.dart';
import '../intents/read_captured_exchanges_intent.dart';
import '../intents/read_cookies_intent.dart';
import '../intents/read_navigation_state_intent.dart';
import '../intents/read_storage_intent.dart';
import '../intents/save_web_archive_intent.dart';
import '../intents/set_cookie_intent.dart';
import '../intents/start_capture_intent.dart';
import '../intents/stop_capture_intent.dart';
import '../intents/stop_media_capture_intent.dart';
import '../intents/sweep_orphaned_stores_intent.dart';
import '../intents/write_storage_intent.dart';
import '../intents/reload_intent.dart';
import '../intents/stop_loading_intent.dart';
import '../intents/cancel_print_job_intent/cancel_print_job_intent.dart';
import '../intents/clear_proxy_intent/clear_proxy_intent.dart';
import '../intents/configure_tracing_intent/configure_tracing_intent.dart';
import '../intents/delete_credentials_intent/delete_credentials_intent.dart';
import '../intents/list_print_jobs_intent/list_print_jobs_intent.dart';
import '../intents/list_service_workers_intent/list_service_workers_intent.dart';
import '../intents/read_credentials_intent/read_credentials_intent.dart';
import '../intents/read_proxy_intent/read_proxy_intent.dart';
import '../intents/set_proxy_intent/set_proxy_intent.dart';
import '../intents/start_localhost_server_intent/start_localhost_server_intent.dart';
import '../intents/start_tracing_intent/start_tracing_intent.dart';
import '../intents/start_web_auth_session_intent/start_web_auth_session_intent.dart';
import '../intents/stop_localhost_server_intent/stop_localhost_server_intent.dart';
import '../intents/stop_tracing_intent/stop_tracing_intent.dart';
import '../intents/store_credentials_intent/store_credentials_intent.dart';
import '../intents/unregister_service_worker_intent/unregister_service_worker_intent.dart';
import 'print_job_registry.dart';
import 'profile_store_key_resolver.dart';

part 'webview_platform_port/interaction.dart';
part 'webview_platform_port/content.dart';
part 'webview_platform_port/services.dart';

/// The single seam between the Dart core and every platform engine.
///
/// This interface is an inward-facing abstraction owned by the domain: the
/// generated use cases depend on it, and the data-layer adapters implement it
/// over an injected transport. Adapters never add policy
/// (contracts/platform-port.md).
///
/// Request events (a JavaScript dialog, permission, new window, file chooser,
/// download or context menu) stay answerable until the app answers them. An
/// unanswered request is answered with its documented default when the
/// adapter's response timeout elapses, and every pending request is answered
/// before a dispose: a dialog is dismissed, a permission and a window are
/// denied, a file chooser and a download are cancelled, and a context menu is
/// dismissed. Each request is answered exactly once.
///
/// Every operation returns its outcome as a [Result] and MUST NOT throw: a
/// platform error is mapped to `AppFailure.from(error, stackTrace)`, so the
/// generated use cases can rely on the result contract.
///
/// `requestId` is a correlation id, not an idempotency key. One [ZfaContext]
/// is shared by every call on a controller, so distinct operations may carry
/// the same value; adapters MUST NOT deduplicate or collapse requests on it.

abstract interface class WebViewPlatformPort
    implements _InteractionPort, _ContentPort, _ServicesPort {}
