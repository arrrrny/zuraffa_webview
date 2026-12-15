package dev.zuraffa.zuraffa_webview

import android.content.Context
import android.graphics.Bitmap
import android.os.Handler
import android.os.Looper
import android.webkit.CookieManager
import android.webkit.JavascriptInterface
import android.webkit.ValueCallback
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
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject
import org.json.JSONTokener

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
    private val bridgeEnabled = mutableSetOf<String>()
    private val bridgeInterfaces = mutableSetOf<String>()
    private val bridgeNonces = mutableMapOf<String, String>()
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
            "evaluateJavaScript" ->
                withView(payload, result) { webView, _ ->
                    val script = payload["script"] as? String
                    if (script == null) {
                        reject(result, "invalidRequest", "Missing script")
                    } else {
                        webView.evaluateJavascript(script) { value ->
                            main.post { result.success(ok(decodeJavascriptValue(value))) }
                        }
                    }
                }
            "setCookie" ->
                withView(payload, result) { _, _ ->
                    val cookie = payload["cookie"] as? Map<*, *>
                    val name = cookie?.get("name") as? String
                    val value = cookie?.get("value") as? String
                    val domain = cookie?.get("domain") as? String
                    if (name == null || value == null || domain == null) {
                        reject(result, "invalidRequest", "Missing cookie")
                    } else {
                        val path = cookie["path"] as? String ?: "/"
                        val expires = rfc1123(cookie["expiresAt"] as? String)
                        val builder = StringBuilder("$name=$value; Path=$path; Domain=$domain")
                        if (cookie["secure"] == true) builder.append("; Secure")
                        if (cookie["httpOnly"] == true) builder.append("; HttpOnly")
                        if (expires != null) builder.append("; Expires=$expires")
                        CookieManager.getInstance()
                            .setCookie("https://$domain$path", builder.toString())
                        CookieManager.getInstance().flush()
                        result.success(ok(null))
                    }
                }
            "readCookies" ->
                withView(payload, result) { _, _ ->
                    val url = payload["url"] as? String
                    if (url == null) {
                        reject(result, "invalidRequest", "Missing url")
                    } else {
                        val raw = CookieManager.getInstance().getCookie(url)
                        val cookies = raw?.split(";")?.mapNotNull { entry ->
                            val parts = entry.trim().split("=", limit = 2)
                            if (parts.size != 2) null else mapOf(
                                "name" to parts[0],
                                "value" to parts[1],
                                "domain" to (android.net.Uri.parse(url).host ?: ""),
                                "path" to "/",
                                "secure" to url.startsWith("https"),
                                "httpOnly" to false,
                                "sameSite" to "unspecified",
                            )
                        } ?: emptyList()
                        result.success(ok(cookies))
                    }
                }
            "deleteCookie" ->
                withView(payload, result) { _, _ ->
                    val name = payload["name"] as? String
                    val domain = payload["domain"] as? String
                    if (name == null || domain == null) {
                        reject(result, "invalidRequest", "Missing name or domain")
                    } else {
                        val path = payload["path"] as? String ?: "/"
                        CookieManager.getInstance().setCookie(
                            "https://$domain$path",
                            "$name=; Path=$path; Domain=$domain; Max-Age=0",
                        )
                        CookieManager.getInstance().flush()
                        result.success(ok(null))
                    }
                }
            "clearCookies" ->
                withView(payload, result) { _, _ ->
                    CookieManager.getInstance().removeAllCookies {
                        main.post { result.success(ok(null)) }
                    }
                }
            "writeStorage" ->
                withView(payload, result) { webView, _ ->
                    val area = storageArea(payload)
                    val entries = payload["entriesJson"] as? String
                    val decoded = entries?.let {
                        try {
                            JSONObject(it).toMap()
                        } catch (error: JSONException) {
                            null
                        }
                    }
                    if (decoded == null) {
                        reject(result, "invalidRequest", "entriesJson is not a JSON object")
                    } else {
                        val script = decoded.entries.joinToString("") { entry ->
                            "$area.setItem(${JSONObject.quote(entry.key.toString())}, " +
                                "${JSONObject.quote(entry.value.toString())});"
                        }
                        webView.evaluateJavascript(script) { _ ->
                            main.post { result.success(ok(null)) }
                        }
                    }
                }
            "readStorage" ->
                withView(payload, result) { webView, _ ->
                    val area = storageArea(payload)
                    webView.evaluateJavascript(
                        "JSON.stringify(Object.fromEntries(Object.keys($area)" +
                            ".map(function (k) { return [k, $area.getItem(k)]; })))",
                    ) { value ->
                        main.post {
                            result.success(ok(decodeJavascriptValue(value)))
                        }
                    }
                }
            "clearStorage" ->
                withView(payload, result) { webView, _ ->
                    val area = storageArea(payload)
                    webView.evaluateJavascript("$area.clear()") { _ ->
                        main.post { result.success(ok(null)) }
                    }
                }
            "sendBridgeMessage" ->
                withView(payload, result) { webView, _ ->
                    val handler = payload["handler"] as? String
                    val payloadJson = payload["payloadJson"] as? String
                    if (handler == null || payloadJson == null) {
                        reject(result, "invalidRequest", "Missing bridge message")
                    } else if (!isJson(payloadJson)) {
                        reject(result, "invalidRequest", "payloadJson is not valid JSON")
                    } else {
                        dispatchReply(webView, handler, payloadJson) { _ ->
                            main.post { result.success(ok(null)) }
                        }
                    }
                }
            "applySettings" ->
                withView(payload, result) { webView, id ->
                    val raw = payload["settingsJson"] as? String
                    val settings = raw?.let {
                        try {
                            JSONObject(it).toMap()
                        } catch (error: JSONException) {
                            null
                        }
                    }
                    if (settings == null) {
                        reject(result, "invalidRequest", "settingsJson is not a JSON object")
                    } else {
                        val web = webView.settings
                        (settings["javaScriptEnabled"] as? Boolean)?.let { web.javaScriptEnabled = it }
                        (settings["domStorageEnabled"] as? Boolean)?.let { web.domStorageEnabled = it }
                        (settings["userAgent"] as? String)?.let { web.userAgentString = it }
                        (settings["supportZoom"] as? Boolean)?.let { web.setSupportZoom(it) }
                        (settings["debuggingEnabled"] as? Boolean)?.let {
                            WebView.setWebContentsDebuggingEnabled(it)
                        }
                        (settings["bridgeEnabled"] as? Boolean)?.let { enabled ->
                            if (enabled) {
                                enableBridge(webView, id)
                            } else {
                                disableBridge(webView, id)
                            }
                        }
                        result.success(ok(null))
                    }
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
            val settingsMap = (payload["settingsJson"] as? String)?.let {
                try {
                    JSONObject(it).toMap()
                } catch (error: JSONException) {
                    null
                }
            } ?: emptyMap()
            val webView = WebView(ctx).apply {
                settings.javaScriptEnabled = true
                settings.domStorageEnabled = true
                webViewClient = object : WebViewClient() {
                    override fun onPageStarted(view: WebView?, url: String?, favicon: Bitmap?) {
                        progressById[id] = 0.0
                        injectUserScripts(view, id, "documentStart")
                        if (bridgeEnabled.contains(id)) injectBridge(view, id, rotateNonce = true)
                        emit(id, "loadStarted", mapOf("url" to url))
                    }

                    override fun onPageFinished(view: WebView?, url: String?) {
                        progressById[id] = 1.0
                        injectUserScripts(view, id, "documentEnd")
                        // Safety net: a documentStart injection can race the new
                        // document; the shim is idempotent, the nonce is kept.
                        if (bridgeEnabled.contains(id)) injectBridge(view, id)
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
            if (settingsMap["bridgeEnabled"] == true) enableBridge(webView, id)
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
            if (id != null) {
                bridgeEnabled.remove(id)
                bridgeInterfaces.remove(id)
                bridgeNonces.remove(id)
            }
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

    private fun enableBridge(webView: WebView, id: String) {
        bridgeEnabled.add(id)
        if (bridgeInterfaces.add(id)) {
            webView.addJavascriptInterface(BridgeEndpoint(id), BRIDGE_INTERFACE_NAME)
        }
        injectBridge(webView, id, rotateNonce = true)
    }

    private fun disableBridge(webView: WebView, id: String) {
        bridgeEnabled.remove(id)
        // The nonce is deliberately kept: an already-loaded document keeps its
        // shim and JS interface (removeJavascriptInterface only affects later
        // documents), so a page call after disable still passes the nonce check
        // in onBridgeMessage and is answered with the typed
        // webview.bridgeDisabled error instead of being dropped silently.
        if (bridgeInterfaces.remove(id)) {
            webView.removeJavascriptInterface(BRIDGE_INTERFACE_NAME)
        }
    }

    /**
     * Installs the page shim. Rotating [bridgeNonces] invalidates every shim of
     * an earlier document, so only the main frame that ran this injection can
     * post: the JS interface itself is visible to every frame.
     */
    private fun injectBridge(webView: WebView?, id: String, rotateNonce: Boolean = false) {
        if (rotateNonce || !bridgeNonces.containsKey(id)) {
            bridgeNonces[id] = java.util.UUID.randomUUID().toString()
        }
        val nonce = bridgeNonces[id] ?: return
        // The shim reads the nonce at send time, so publishing it here also
        // reaches an already-installed shim: the shim's early return keeps the
        // old closure, and a re-enable that rotated the nonce stays in sync
        // instead of leaving every postMessage with a stale nonce.
        webView?.evaluateJavascript(
            "window.__zuraffaBridgeNonce = ${JSONObject.quote(nonce)};\n" +
                bridgeShim.replace("__NONCE__", nonce),
            null,
        )
    }

    /** One page-to-host message from the shim, dispatched as a bridge event. */
    private fun onBridgeMessage(id: String, raw: String) {
        val webView = views[id] ?: return
        // A cheap bound before parsing: the payload cap below only applies after
        // JSONObject(raw) has already run on the main thread, so a multi-megabyte
        // page message would block the UI thread first. A UTF-8 char is never
        // shorter than one byte, so this also bounds the decoded size.
        if (raw.length > MAX_BRIDGE_MESSAGE_CHARS) return
        val body = try {
            JSONObject(raw)
        } catch (error: JSONException) {
            return
        }
        if (body.optString("nonce") != bridgeNonces[id]) return
        val messageId = body.optString("id")
        val handler = body.optString("handler")
        val payloadJson = body.optString("payloadJson", "{}")
        if (messageId.isEmpty() || handler.isEmpty()) return
        if (!bridgeEnabled.contains(id)) {
            dispatchReplyError(
                webView, messageId, "webview.bridgeDisabled", "The page bridge is disabled")
            return
        }
        if (payloadJson.toByteArray(Charsets.UTF_8).size > MAX_BRIDGE_PAYLOAD_BYTES) {
            dispatchReplyError(
                webView, messageId, "webview.resultTooLarge",
                "The payload exceeds $MAX_BRIDGE_PAYLOAD_BYTES bytes")
            return
        }
        emit(id, "bridgeMessage", mapOf(
            "messageId" to messageId,
            "handler" to handler,
            "payloadJson" to payloadJson,
            "origin" to originOf(webView),
        ))
    }

    private fun originOf(webView: WebView): String {
        val uri = webView.url?.let { android.net.Uri.parse(it) } ?: return ""
        val scheme = uri.scheme ?: return ""
        // A host-less URL (about:blank, data:) has no origin; the bare scheme
        // is rejected by the Dart allowlist normalizer, which is the intent.
        val host = uri.host ?: return scheme
        // location.origin drops the scheme's default port; keeping it would
        // deny a legitimate origin when the allowlist compares strings.
        val defaultPort = when (scheme) {
            "https" -> 443
            "http" -> 80
            else -> -1
        }
        val port = if (uri.port >= 0 && uri.port != defaultPort) ":${uri.port}" else ""
        return "$scheme://$host$port"
    }

    private fun dispatchReply(
        webView: WebView,
        handler: String,
        replyJson: String,
        callback: ValueCallback<String>? = null,
    ) {
        // The reply travels as a quoted JS string and is parsed in the page:
        // interpolating it as source would let a JSON value with trailing text
        // ("1, x: alert(1)") execute as injected JavaScript.
        val script =
            "window.dispatchEvent(new CustomEvent('zuraffaWebview.reply', " +
                "{detail: {handler: ${JSONObject.quote(handler)}, " +
                "reply: JSON.parse(${JSONObject.quote(replyJson)})}}));"
        webView.evaluateJavascript(script, callback)
    }

    private fun dispatchReplyError(
        webView: WebView,
        replyTo: String,
        code: String,
        message: String,
    ) {
        dispatchReply(
            webView,
            "",
            """{"replyTo": ${JSONObject.quote(replyTo)}, "error": {"code": ${JSONObject.quote(code)}, "message": ${JSONObject.quote(message)}}}""",
        )
    }

    /** True only when the WHOLE string is one JSON value (no trailing text). */
    private fun isJson(raw: String): Boolean = try {
        val tokener = JSONTokener(raw)
        tokener.nextValue()
        tokener.nextClean() == '\u0000'
    } catch (error: JSONException) {
        false
    }

    /** The `window.zuraffaWebviewNative` surface: one message per page call. */
    private inner class BridgeEndpoint(private val id: String) {
        @JavascriptInterface
        fun postMessage(message: String) {
            main.post { onBridgeMessage(id, message) }
        }
    }

    private fun storageArea(payload: Map<String, Any?>): String =
        if (payload["area"] == "session") "sessionStorage" else "localStorage"

    private fun rfc1123(iso: String?): String? {
        if (iso == null) return null
        return try {
            val parser = java.text.SimpleDateFormat(
                "yyyy-MM-dd'T'HH:mm:ss.SSSXXX",
                java.util.Locale.US,
            )
            val date = parser.parse(iso) ?: return null
            val format = java.text.SimpleDateFormat(
                "EEE, dd MMM yyyy HH:mm:ss zzz",
                java.util.Locale.US,
            )
            format.timeZone = java.util.TimeZone.getTimeZone("GMT")
            format.format(date)
        } catch (error: java.text.ParseException) {
            null
        }
    }

    private fun decodeJavascriptValue(raw: String?): Any? {
        if (raw == null || raw == "null") return null
        return try {
            unwrap(JSONTokener(raw).nextValue())
        } catch (error: JSONException) {
            raw
        }
    }

    private fun unwrap(value: Any?): Any? = when (value) {
        is JSONObject -> value.toMap()
        is JSONArray -> value.toList()
        JSONObject.NULL -> null
        else -> value
    }

    private fun JSONObject.toMap(): Map<String, Any?> =
        keys().asSequence().associateWith { key -> unwrap(get(key)) }

    private fun JSONArray.toList(): List<Any?> =
        (0 until length()).map { index -> unwrap(get(index)) }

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
            bridgeEnabled.clear()
            bridgeInterfaces.clear()
            bridgeNonces.clear()
        }
    }

    private fun ok(value: Any?): Map<String, Any?> = mapOf("ok" to true, "value" to value)

    private fun reject(result: MethodChannel.Result, code: String, message: String) {
        result.success(mapOf("ok" to false, "code" to code, "message" to message))
    }

    private companion object {
        const val BRIDGE_INTERFACE_NAME = "zuraffaWebviewNative"
        const val MAX_BRIDGE_PAYLOAD_BYTES = 1024 * 1024

        /** Raw message bound checked before parsing: the payload cap plus envelope headroom. */
        const val MAX_BRIDGE_MESSAGE_CHARS = MAX_BRIDGE_PAYLOAD_BYTES + 64 * 1024

        /** The page shim: mirrors the macOS/iOS `window.zuraffaWebview`. */
        val bridgeShim = """
(function () {
  if (window.zuraffaWebview) return;
  var nonce = "__NONCE__";
  var pending = {};
  function send(message) {
    message.nonce = window.__zuraffaBridgeNonce || nonce;
    window.zuraffaWebviewNative.postMessage(JSON.stringify(message));
  }
  function parse(json, fallback) {
    try { return JSON.parse(json); } catch (_) { return fallback; }
  }
  window.zuraffaWebview = {
    version: 2,
    callHandler: function (handler, payload) {
      return new Promise(function (resolve, reject) {
        var id = 'p-' + Math.random().toString(36).slice(2) + Date.now();
        pending[id] = { resolve: resolve, reject: reject };
        send({
          id: id,
          handler: handler,
          payloadJson: JSON.stringify(payload === undefined ? null : payload)
        });
      });
    }
  };
  window.addEventListener('zuraffaWebview.reply', function (event) {
    var reply = event.detail && event.detail.reply;
    if (!reply) return;
    var entry = pending[reply.replyTo];
    if (!entry) return;
    delete pending[reply.replyTo];
    if (reply.error) {
      entry.reject(new Error(reply.error.code || 'webview.bridgeError'));
      return;
    }
    entry.resolve(parse(reply.payloadJson, reply.payloadJson));
  });
})();
"""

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
