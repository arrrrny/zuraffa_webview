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
export 'src/domain/entities/bridge_direction/bridge_direction.dart';
export 'src/domain/entities/bridge_message/bridge_message.dart';
export 'src/domain/entities/browser_chrome_options/browser_chrome_options.dart';
export 'src/domain/entities/captured_exchange/captured_exchange.dart';
export 'src/domain/entities/cookie/cookie.dart';
export 'src/domain/entities/interception_action/interception_action.dart';
export 'src/domain/entities/interception_rule/interception_rule.dart';
export 'src/domain/entities/mixed_content_mode/mixed_content_mode.dart';
export 'src/domain/entities/navigation_state/navigation_state.dart';
export 'src/domain/entities/platform_capabilities/platform_capabilities.dart';
export 'src/domain/entities/same_site_policy/same_site_policy.dart';
export 'src/domain/entities/script_injection_time/script_injection_time.dart';
export 'src/domain/entities/user_script/user_script.dart';
export 'src/domain/entities/web_resource_error/web_resource_error.dart';
export 'src/domain/entities/web_view_configuration/web_view_configuration.dart';
export 'src/domain/entities/web_view_event/web_view_event.dart';
export 'src/domain/entities/web_view_handle/web_view_handle.dart';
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

// Presentation facade.
export 'src/presentation/webview/webview_controller.dart';
export 'src/presentation/webview/webview_widget.dart';
