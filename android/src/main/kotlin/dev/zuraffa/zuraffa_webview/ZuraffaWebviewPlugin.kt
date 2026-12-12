package dev.zuraffa.zuraffa_webview

import android.content.Context
import android.graphics.Bitmap
import android.os.Handler
import android.os.Looper
import android.webkit.WebChromeClient
import android.webkit.WebResourceError
import android.webkit.WebResourceRequest
import android.webkit.WebView
import android.webkit.WebViewClient
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
import android.view.View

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

/** Owns the live headless [WebView] instances of the Android adapter. */
private class WebViewHost {
    var channel: MethodChannel? = null
    var context: Context? = null

    private val main = Handler(Looper.getMainLooper())
    private val views = mutableMapOf<String, WebView>()
    private val progressById = mutableMapOf<String, Double>()
    private val userScripts = mutableMapOf<String, MutableMap<String, Pair<String, String>>>()
    private var nextId = 0

    fun handle(op: String, payload: Map<String, Any?>, result: MethodChannel.Result) {
        when (op) {
            "createView" -> createView(payload, result)
            "disposeView" -> disposeView(payload, result)
            "loadRequest" ->
                withView(payload, result) { webView, _ ->
                    val uri = payload["uri"] as? String
                    if (uri == null) {
                        reject(result, "invalidRequest", "Missing uri")
                    } else {
                        webView.loadUrl(uri)
                        result.success(ok(null))
                    }
                }
            "loadHtml" ->
                withView(payload, result) { webView, _ ->
                    val html = payload["html"] as? String ?: ""
                    val base = payload["baseUri"] as? String
                    webView.loadDataWithBaseURL(base, html, "text/html", "UTF-8", null)
                    result.success(ok(null))
                }
            "addUserScript" ->
                withView(payload, result) { _, id ->
                    val script = payload["script"] as? Map<*, *>
                    val scriptId = script?.get("id") as? String
                    val source = script?.get("source") as? String
                    val injectionTime = script?.get("injectionTime") as? String
                    if (scriptId == null || source == null) {
                        reject(result, "invalidRequest", "Missing script")
                    } else {
                        userScripts.getOrPut(id) { mutableMapOf() }[scriptId] =
                            source to (injectionTime ?: "documentEnd")
                        result.success(ok(null))
                    }
                }
            "removeUserScript" ->
                withView(payload, result) { _, id ->
                    userScripts[id]?.remove(payload["scriptId"] as? String)
                    result.success(ok(null))
                }
            "reload" ->
                withView(payload, result) { webView, _ ->
                    webView.reload()
                    result.success(ok(null))
                }
            "stopLoading" ->
                withView(payload, result) { webView, _ ->
                    webView.stopLoading()
                    result.success(ok(null))
                }
            "goBack" ->
                withView(payload, result) { webView, _ ->
                    if (webView.canGoBack()) webView.goBack()
                    result.success(ok(null))
                }
            "goForward" ->
                withView(payload, result) { webView, _ ->
                    if (webView.canGoForward()) webView.goForward()
                    result.success(ok(null))
                }
            "readNavigationState" ->
                withView(payload, result) { webView, id ->
                    result.success(ok(mapOf(
                        "url" to webView.url,
                        "title" to webView.title,
                        "isLoading" to ((progressById[id] ?: 1.0) < 1.0),
                        "progress" to (progressById[id] ?: 1.0),
                        "canGoBack" to webView.canGoBack(),
                        "canGoForward" to webView.canGoForward(),
                    )))
                }
            else -> reject(result, "unsupported", "The Android host does not support $op")
        }
    }

    private fun createView(payload: Map<String, Any?>, result: MethodChannel.Result) {
        val ctx = context
        if (ctx == null) {
            reject(result, "unsupported", "No Android context")
            return
        }
        main.post {
            val id = "android-${nextId++}"
            val webView = WebView(ctx).apply {
                settings.javaScriptEnabled = true
                settings.domStorageEnabled = true
                webViewClient = object : WebViewClient() {
                    override fun onPageStarted(view: WebView?, url: String?, favicon: Bitmap?) {
                        progressById[id] = 0.0
                        injectUserScripts(view, id, "documentStart")
                        emit(id, "loadStarted", mapOf("url" to url))
                    }

                    override fun onPageFinished(view: WebView?, url: String?) {
                        progressById[id] = 1.0
                        injectUserScripts(view, id, "documentEnd")
                        emit(id, "loadStopped", mapOf("url" to url, "title" to view?.title))
                    }

                    override fun onReceivedError(
                        view: WebView?,
                        request: WebResourceRequest?,
                        error: WebResourceError?,
                    ) {
                        emit(id, "loadFailed", mapOf(
                            "code" to error?.errorCode?.toString(),
                            "message" to error?.description?.toString(),
                        ))
                    }
                }
                webChromeClient = object : WebChromeClient() {
                    override fun onProgressChanged(view: WebView?, newProgress: Int) {
                        val value = newProgress / 100.0
                        progressById[id] = value
                        emit(id, "progressChanged", mapOf("progress" to value))
                    }
                }
            }
            views[id] = webView
            (payload["initialUrl"] as? String)?.let { webView.loadUrl(it) }
            emit(id, "created", emptyMap<String, Any?>())
            result.success(ok(id))
        }
    }

    private fun disposeView(payload: Map<String, Any?>, result: MethodChannel.Result) {
        val id = payload["webViewId"] as? String
        main.post {
            val webView = id?.let { views.remove(it) }
            progressById.remove(id)
            userScripts.remove(id)
            webView?.stopLoading()
            webView?.destroy()
            if (id != null) emit(id, "disposed", emptyMap<String, Any?>())
            // Idempotent: disposing twice is a no-op success.
            result.success(ok(null))
        }
    }

    /** The live view registered under [id]. */
    fun viewFor(id: String?): WebView? = id?.let { views[it] }

    private fun injectUserScripts(view: WebView?, id: String, injectionTime: String) {
        val scripts = userScripts[id] ?: return
        for ((_, script) in scripts) {
            if (script.second == injectionTime) {
                view?.evaluateJavascript(script.first, null)
            }
        }
    }

    private fun withView(
        payload: Map<String, Any?>,
        result: MethodChannel.Result,
        action: (WebView, String) -> Unit,
    ) {
        val id = payload["webViewId"] as? String
        main.post {
            val webView = id?.let { views[it] }
            if (id == null || webView == null) {
                reject(result, "disposed", "Unknown WebView")
                return@post
            }
            action(webView, id)
        }
    }

    private fun emit(id: String, type: String, payload: Map<String, Any?>) {
        main.post {
            channel?.invokeMethod(
                "event",
                mapOf("webViewId" to id, "type" to type, "payload" to payload),
            )
        }
    }

    fun disposeAll() {
        main.post {
            views.values.forEach {
                it.stopLoading()
                it.destroy()
            }
            views.clear()
        }
    }

    private fun ok(value: Any?): Map<String, Any?> = mapOf("ok" to true, "value" to value)

    private fun reject(result: MethodChannel.Result, code: String, message: String) {
        result.success(mapOf("ok" to false, "code" to code, "message" to message))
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
