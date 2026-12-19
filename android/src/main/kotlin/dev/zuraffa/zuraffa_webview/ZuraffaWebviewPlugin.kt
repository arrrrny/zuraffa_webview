package dev.zuraffa.zuraffa_webview

import android.content.Context
import android.view.View
import android.webkit.WebView
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

/** Registers `dev.zuraffa.webview/android`: one envelope channel, events back. */
class ZuraffaWebviewPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private var channel: MethodChannel? = null
    private val host = WebViewHost()

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        val channel = MethodChannel(binding.binaryMessenger, "dev.zuraffa.webview/android")
        channel.setMethodCallHandler(this)
        this.channel = channel
        host.channel = channel
        host.context = binding.applicationContext
        host.sweepArchiveFiles()
        binding.platformViewRegistry.registerViewFactory(
            "dev.zuraffa.webview/wkwebview", WebViewFactory(host))
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel?.setMethodCallHandler(null)
        channel = null
        host.disposeAll()
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (call.method != "invoke") {
            result.notImplemented()
            return
        }
        val envelope = call.arguments as? Map<*, *>
        val id = envelope?.get("id") as? String
        val op = envelope?.get("op") as? String
        @Suppress("UNCHECKED_CAST")
        val payload = (envelope?.get("payload") as? Map<String, Any?>) ?: emptyMap()
        if (id == null || op == null) {
            result.success(mapOf("ok" to false, "code" to "invalidRequest", "message" to "Malformed envelope"))
            return
        }
        host.handle(op, payload, result)
    }
}

/** Embeds an existing [WebView] in the Flutter widget tree. */
private class WebViewFactory(private val host: WebViewHost) :
    PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val params = args as? Map<*, *>
        return WebViewPlatformView(
            host.viewFor(params?.get("webViewId") as? String), context)
    }
}

private class WebViewPlatformView(
    private val webView: WebView?,
    private val context: Context,
) : PlatformView {
    override fun getView(): View = webView ?: View(context)
    override fun dispose() {}
}
