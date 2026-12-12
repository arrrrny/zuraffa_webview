package dev.zuraffa.zuraffa_webview

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** ZuraffaWebviewPlugin */
class ZuraffaWebviewPlugin :
    FlutterPlugin,
    ZuraffaWebviewPluginApi {
    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        ZuraffaWebviewPluginApi.setUp(flutterPluginBinding.binaryMessenger, this)
    }

    override fun getPlatformVersion(): String = "Android ${android.os.Build.VERSION.RELEASE}"

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        ZuraffaWebviewPluginApi.setUp(binding.binaryMessenger, null)
    }
}
