package dev.zuraffa.zuraffa_webview

import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.pdf.PdfDocument
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.print.PrintAttributes
import android.print.PrintManager
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import android.webkit.CookieManager
import android.webkit.HttpAuthHandler
import android.webkit.JavascriptInterface
import android.webkit.JsPromptResult
import android.webkit.JsResult
import android.webkit.PermissionRequest
import android.webkit.ValueCallback
import android.webkit.WebChromeClient
import android.webkit.WebResourceError
import android.webkit.WebResourceRequest
import android.webkit.WebResourceResponse
import android.webkit.WebStorage
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.webkit.ProxyConfig
import androidx.webkit.ProxyController
import androidx.webkit.TracingConfig
import androidx.webkit.TracingController
import androidx.webkit.WebViewFeature
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
import android.view.View
import java.io.ByteArrayInputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.net.HttpURLConnection
import java.net.InetAddress
import java.net.ServerSocket
import java.net.Socket
import java.net.URL
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec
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
    private var nextRequestId = 0

    /** The proxy configuration last applied through the process-wide API. */
    private var proxySettings: Map<String, Any?> = emptyMap()
    /** Stored auth credentials keyed `realm@host`. */
    private val credentialStore = mutableMapOf<String, Map<String, String>>()
    /** Whether the persisted credentials were loaded into [credentialStore]. */
    private var credentialsLoaded = false
    /** The localhost static-file server, while one is running. */
    private var localhostServer: LocalhostServer? = null
    /** The categories the tracing controller filters on. */
    private var tracingCategories: List<String> = emptyList()
    /** Where tracing writes, or null for the app cache. */
    private var tracingDestination: String? = null
    private var tracingActive = false
    /** Views whose file access was raised to open a web archive. */
    private val archiveFileAccess = mutableSetOf<String>()

    private data class PendingDialog(val jsResult: JsResult, val kind: String)
    private data class PendingWindow(
        val viewId: String,
        val temp: WebView,
        var url: String? = null,
    )
    private data class DownloadRequest(
        val requestId: String,
        val viewId: String,
        val url: String,
        val mimeType: String,
        val filename: String,
        val contentLength: Long?,
    )
    private data class BlockerRule(
        val identifier: String,
        val blockRegex: Regex?,
        val selector: String?,
    )

    /** JavaScript dialogs waiting for the app, by request id. */
    private val pendingDialogs = mutableMapOf<String, PendingDialog>()
    /** Media-capture permission requests waiting for the app. */
    private val pendingPermissions = mutableMapOf<String, PermissionRequest>()
    /** New-window requests waiting for the app. */
    private val pendingWindows = mutableMapOf<String, PendingWindow>()
    /** File choosers waiting for the app. */
    private val pendingFileChoosers = mutableMapOf<String, ValueCallback<Array<Uri>>>()
    /** HTTP authentication handlers waiting for the app. */
    private val pendingAuth = mutableMapOf<String, HttpAuthHandler>()
    /** Downloads waiting for the app's allow/destination answer. */
    private val pendingDownloads = mutableMapOf<String, DownloadRequest>()
    /** Views whose JS pull-to-refresh shim is enabled. */
    private val pullToRefresh = mutableSetOf<String>()
    /** Content blocker rules installed per view. */
    private val contentBlockers = mutableMapOf<String, MutableList<BlockerRule>>()
    /** The view each pending request belongs to, so dispose can clear them. */
    private val pendingOwners = mutableMapOf<String, String>()
    /** The latest origin reload generation per view. */
    private val reloadGenerations = mutableMapOf<String, Int>()
    /** The cache mode to restore after an origin reload, per view. */
    private val reloadCacheModes =
        mutableMapOf<String, Int>()
    /** Live web-message channels by view. */
    private val messageChannels = mutableMapOf<String, MutableSet<String>>()
    private var nextChannelId = 0
    /** The find query of each view, and the last counts the listener reported. */
    private val findQueries = mutableMapOf<String, String>()
    private val findCounts = mutableMapOf<String, Int>()
    private val findActive = mutableMapOf<String, Int>()
    /** The find call waiting for the WebView find listener, by view. */
    private val pendingFinds = mutableMapOf<String, PendingFind>()
    private var findToken = 0

    /** One find call held until `onFindResultReceived` reports the final count. */
    private data class PendingFind(
        val token: Int,
        val query: String?,
        val result: MethodChannel.Result,
    )

    /** Registers a pending request and the view that has to answer it. */
    private fun <T> putPending(
        requests: MutableMap<String, T>,
        requestId: String,
        viewId: String,
        request: T,
    ) {
        requests[requestId] = request
        pendingOwners[requestId] = viewId
    }

    /** Takes a pending request back, dropping its view ownership too. */
    private fun <T> takePending(
        requests: MutableMap<String, T>,
        requestId: String,
    ): T? {
        pendingOwners.remove(requestId)
        return requests.remove(requestId)
    }

    /** Drops every pending request that belongs to [id]. */
    private fun clearPendingRequests(id: String) {
        val owned = pendingOwners.filterValues { it == id }.keys.toList()
        for (requestId in owned) {
            pendingOwners.remove(requestId)
            pendingDialogs.remove(requestId)
            pendingPermissions.remove(requestId)
            pendingWindows.remove(requestId)?.temp?.destroy()
            pendingFileChoosers.remove(requestId)
            pendingAuth.remove(requestId)
            pendingDownloads.remove(requestId)
        }
    }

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
                withView(payload, result) { webView, id ->
                    webView.stopLoading()
                    // A stopped archive load never reaches onPageFinished.
                    lowerArchiveFileAccess(webView, id)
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
            "readPageInfo" ->
                withView(payload, result) { webView, id ->
                    result.success(ok(mapOf(
                        "url" to webView.url,
                        "originalUrl" to webView.url,
                        "title" to webView.title,
                        "progress" to (progressById[id] ?: 1.0),
                        "isLoading" to ((progressById[id] ?: 1.0) < 1.0),
                        "hasOnlySecureContent" to
                            (webView.url?.startsWith("https://") == true),
                    )))
                }
            "readWebHistory" ->
                withView(payload, result) { webView, _ ->
                    result.success(ok(historyOf(webView)))
                }
            "goToHistoryEntry" ->
                withView(payload, result) { webView, _ ->
                    val index = (payload["index"] as? Number)?.toInt()
                    val list = webView.copyBackForwardList()
                    if (index == null || index < 0 || index >= list.size) {
                        result.success(mapOf(
                            "ok" to false, "code" to "invalidRequest",
                            "message" to "History index is out of range"))
                    } else {
                        webView.goBackOrForward(index - list.currentIndex)
                        result.success(ok(null))
                    }
                }
            "reloadFromOrigin" ->
                withView(payload, result) { webView, id ->
                    val generation = (reloadGenerations[id] ?: 0) + 1
                    reloadGenerations[id] = generation
                    val previous = reloadCacheModes
                        .getOrPut(id) { webView.settings.cacheMode }
                    webView.settings.cacheMode =
                        android.webkit.WebSettings.LOAD_NO_CACHE
                    webView.reload()
                    main.postDelayed({
                        // Only the latest reload restores the mode: an
                        // overlapping earlier call must not put a stale
                        // value back and leave the view uncached.
                        if (reloadGenerations[id] == generation) {
                            webView.settings.cacheMode = previous
                            reloadGenerations.remove(id)
                            reloadCacheModes.remove(id)
                        }
                    }, 1000)
                    result.success(ok(null))
                }
            "listStorageOrigins" ->
                withView(payload, result) { webView, _ ->
                    val area = payload["area"] as? String
                    fun addSessionOrigin(origins: MutableSet<String>) {
                        webView.url?.let { url ->
                            originOfUrl(url)?.let { origins.add(it) }
                        }
                    }
                    if (area == null || area == "local") {
                        // WebStorage serves origins only through this
                        // callback, so the reply is sent from it.
                        WebStorage.getInstance().getOrigins { stored ->
                            val origins = sortedSetOf<String>()
                            stored?.keys?.forEach { origins.add(it.toString()) }
                            if (area == null) addSessionOrigin(origins)
                            result.success(ok(origins.toList()))
                        }
                    } else {
                        val origins = sortedSetOf<String>()
                        addSessionOrigin(origins)
                        result.success(ok(origins.toList()))
                    }
                }
            "readOriginStorage" ->
                withView(payload, result) { webView, _ ->
                    val origin = payload["origin"] as? String
                    val area = payload["area"] as? String ?: "local"
                    if (origin == null) {
                        reject(result, "invalidRequest", "Missing origin")
                    } else {
                        readOriginStorage(webView, origin, area) { value, error ->
                            if (error != null) {
                                result.success(mapOf(
                                    "ok" to false, "code" to "storage",
                                    "message" to error))
                            } else {
                                result.success(ok(value))
                            }
                        }
                    }
                }
            "deleteOriginStorage" ->
                withView(payload, result) { webView, _ ->
                    val origin = payload["origin"] as? String
                    val area = payload["area"] as? String
                    if (origin == null) {
                        reject(result, "invalidRequest", "Missing origin")
                    } else if (area == "session" && originOfUrl(webView.url) != origin) {
                        result.success(mapOf(
                            "ok" to false, "code" to "storage",
                            "message" to
                                "Session storage is only deletable from the view's current origin"))
                    } else {
                        WebStorage.getInstance().deleteOrigin(origin)
                        if ((area == null || area == "session") &&
                            originOfUrl(webView.url) == origin
                        ) {
                            webView.evaluateJavascript("sessionStorage.clear()") {
                                result.success(ok(null))
                            }
                        } else {
                            result.success(ok(null))
                        }
                    }
                }
            "deleteAllStorage" ->
                withView(payload, result) { webView, _ ->
                    WebStorage.getInstance().deleteAllData()
                    webView.evaluateJavascript(
                        "localStorage.clear(); sessionStorage.clear()",
                    ) {
                        result.success(ok(null))
                    }
                }
            "setPullToRefresh" ->
                withView(payload, result) { webView, id ->
                    val enabled = payload["enabled"] as? Boolean ?: false
                    if (enabled) pullToRefresh.add(id) else pullToRefresh.remove(id)
                    webView.evaluateJavascript(
                        "$pullToRefreshShim\n" +
                            "window.__zuraffaPullToRefresh && " +
                            "window.__zuraffaPullToRefresh.set($enabled);",
                        null,
                    )
                    result.success(ok(null))
                }
            "respondToJavaScriptDialog" -> {
                val requestId = payload["requestId"] as? String
                val pending =
                    requestId?.let { takePending(pendingDialogs, it) }
                if (pending == null) {
                    reject(result, "invalidRequest", "Unknown dialog request")
                } else {
                    val accepted = payload["accepted"] as? Boolean ?: false
                    val text = payload["text"] as? String
                    if (accepted) {
                        if (pending.kind == "prompt" && text != null) {
                            (pending.jsResult as JsPromptResult).confirm(text)
                        } else {
                            pending.jsResult.confirm()
                        }
                    } else {
                        pending.jsResult.cancel()
                    }
                    result.success(ok(null))
                }
            }
            "respondToPermission" -> {
                val requestId = payload["requestId"] as? String
                val request =
                    requestId?.let { takePending(pendingPermissions, it) }
                if (request == null) {
                    reject(result, "invalidRequest", "Unknown permission request")
                } else {
                    if (payload["granted"] as? Boolean == true) {
                        request.grant(request.resources)
                    } else {
                        request.deny()
                    }
                    result.success(ok(null))
                }
            }
            "respondToWindow" -> {
                val requestId = payload["requestId"] as? String
                val pending = requestId?.let { takePending(pendingWindows, it) }
                if (pending == null) {
                    reject(result, "invalidRequest", "Unknown window request")
                } else {
                    if (payload["allow"] as? Boolean == true) {
                        pending.url?.let { views[pending.viewId]?.loadUrl(it) }
                    }
                    pending.temp.destroy()
                    result.success(ok(null))
                }
            }
            "respondToFileChooser" -> {
                val requestId = payload["requestId"] as? String
                val callback =
                    requestId?.let { takePending(pendingFileChoosers, it) }
                if (callback == null) {
                    reject(result, "invalidRequest", "Unknown file chooser request")
                } else {
                    val paths = (payload["paths"] as? List<*>)
                        ?.filterIsInstance<String>() ?: emptyList()
                    if (paths.isEmpty()) {
                        callback.onReceiveValue(null)
                    } else {
                        callback.onReceiveValue(
                            paths.map { Uri.fromFile(File(it)) }.toTypedArray())
                    }
                    result.success(ok(null))
                }
            }
            "respondToDownload" -> {
                val requestId = payload["requestId"] as? String
                val request = requestId?.let { takePending(pendingDownloads, it) }
                if (request == null) {
                    reject(result, "invalidRequest", "Unknown download request")
                } else {
                    if (payload["allow"] as? Boolean == true) {
                        val requested =
                            (payload["destinationPath"] as? String)
                                ?.takeIf { it.isNotEmpty() }
                        val safeName = File(request.filename).name
                            .takeIf {
                                it.isNotEmpty() && it != "." && it != ".."
                            }
                            ?: "download"
                        val target = if (requested == null) {
                            File(defaultDownloadPath(safeName))
                        } else {
                            val file = File(requested)
                            if (file.isDirectory) {
                                File(file, safeName)
                            } else {
                                file
                            }
                        }
                        startDownload(request, target)
                    }
                    result.success(ok(null))
                }
            }
            "respondToAuthChallenge" -> {
                val challengeId = payload["challengeId"] as? String
                val handler = challengeId?.let { takePending(pendingAuth, it) }
                if (handler == null) {
                    result.success(mapOf(
                        "ok" to false, "code" to "staleChallenge",
                        "message" to "The challenge is stale or already answered"))
                } else {
                    @Suppress("UNCHECKED_CAST")
                    val response = payload["response"] as? Map<String, Any?>
                    if (response?.get("status") == "provided") {
                        handler.proceed(
                            response["username"] as? String,
                            response["password"] as? String)
                    } else {
                        handler.cancel()
                    }
                    result.success(ok(null))
                }
            }
            "addContentBlockerRules" ->
                withView(payload, result) { webView, id ->
                    val rules = payload["rules"] as? List<*>
                    val parsed = mutableListOf<BlockerRule>()
                    var failure: String? = null
                    for (entry in rules ?: emptyList<Any?>()) {
                        val rule = entry as? Map<*, *>
                        val identifier = rule?.get("identifier") as? String
                        val triggerJson = rule?.get("triggerJson") as? String
                        val actionJson = rule?.get("actionJson") as? String
                        if (identifier.isNullOrEmpty() ||
                            triggerJson == null || actionJson == null
                        ) {
                            failure =
                                "A content blocker rule needs an identifier and JSON"
                            break
                        }
                        parsed.add(parseBlockerRule(identifier, triggerJson, actionJson))
                    }
                    if (failure != null) {
                        reject(result, "invalidRequest", failure ?: "Invalid rule")
                    } else {
                        synchronized(contentBlockers) {
                            val installed =
                                contentBlockers.getOrPut(id) { mutableListOf() }
                            for (rule in parsed) {
                                installed.removeAll { it.identifier == rule.identifier }
                                installed.add(rule)
                            }
                        }
                        applyBlockerStyles(webView, id)
                        result.success(ok(null))
                    }
                }
            "removeContentBlockerRules" ->
                withView(payload, result) { webView, id ->
                    val identifiers = (payload["identifiers"] as? List<*>)
                        ?.filterIsInstance<String>() ?: emptyList()
                    synchronized(contentBlockers) {
                        contentBlockers[id]?.removeAll {
                            it.identifier in identifiers
                        }
                    }
                    applyBlockerStyles(webView, id)
                    result.success(ok(null))
                }
            "captureScreenshot" ->
                withView(payload, result) { webView, _ ->
                    main.post {
                        val bitmap = drawWebView(webView, payload)
                        if (bitmap == null) {
                            result.success(mapOf(
                                "ok" to false, "code" to "unknown",
                                "message" to "The snapshot produced no image"))
                        } else {
                            val out = ByteArrayOutputStream()
                            bitmap.compress(Bitmap.CompressFormat.PNG, 100, out)
                            result.success(ok(mapOf(
                                "bytes" to Base64.encodeToString(
                                    out.toByteArray(), Base64.NO_WRAP),
                                "width" to bitmap.width,
                                "height" to bitmap.height,
                            )))
                        }
                    }
                }
            "startWebAuthSession" -> {
                val url = payload["url"] as? String
                val callbackScheme = payload["callbackScheme"] as? String
                val uri = url?.let { Uri.parse(it) }
                val ctx = context
                if (uri == null || callbackScheme.isNullOrEmpty() ||
                    (uri.scheme != "http" && uri.scheme != "https")
                ) {
                    reject(result, "invalidRequest",
                        "The session needs an http(s) URL and callback scheme")
                } else if (ctx == null) {
                    reject(result, "unsupported", "No Android context")
                } else {
                    // The browser owns the login UI. The redirect returns to
                    // the app as a deep link; this plugin has no inbound
                    // intent surface, so the call reports the launch and the
                    // app captures the callback itself.
                    try {
                        ctx.startActivity(
                            Intent(Intent.ACTION_VIEW, uri)
                                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
                        result.success(ok(mapOf(
                            "cancelled" to false, "callbackUrl" to null)))
                    } catch (error: Throwable) {
                        result.success(ok(mapOf(
                            "cancelled" to false,
                            "errorMessage" to
                                (error.message ?: "No browser to open the session"))))
                    }
                }
            }
            "printPage" ->
                withView(payload, result) { webView, id ->
                    val jobName = payload["jobName"] as? String
                    if (jobName.isNullOrEmpty()) {
                        reject(result, "invalidRequest", "Missing job name")
                    } else {
                        layoutForPrint(webView)
                        val printManager = webView.context
                            .getSystemService(Context.PRINT_SERVICE) as? PrintManager
                        if (printManager == null) {
                            reject(result, "unsupported", "No print service")
                        } else {
                            try {
                                val jobId = "print-${java.util.UUID.randomUUID()}"
                                printManager.print(
                                    jobName,
                                    webView.createPrintDocumentAdapter(jobName),
                                    PrintAttributes.Builder().build())
                                emit(id, "printJobStateChanged",
                                    mapOf("jobId" to jobId, "state" to "queued"))
                                result.success(ok(mapOf(
                                    "id" to jobId,
                                    "name" to jobName,
                                    "state" to "queued")))
                            } catch (error: Throwable) {
                                reject(result, "unknown",
                                    error.message ?: "The print job failed")
                            }
                        }
                    }
                }
            "createPdf" ->
                withView(payload, result) { webView, _ ->
                    val options = (payload["optionsJson"] as? String)?.let {
                        try { JSONObject(it).toMap() } catch (error: JSONException) { null }
                    }
                    renderPdf(webView, options, result)
                }
            "findInPage" ->
                withView(payload, result) { webView, id ->
                    val query = payload["query"] as? String ?: ""
                    if (query.isEmpty()) {
                        webView.clearMatches()
                        findQueries.remove(id)
                        result.success(ok(mapOf(
                            "query" to "", "matchCount" to 0, "activeIndex" to -1)))
                    } else {
                        findQueries[id] = query
                        awaitFind(id, query, result) { webView.findAllAsync(query) }
                    }
                }
            "findNext" ->
                withView(payload, result) { webView, id ->
                    if (findQueries[id] == null) {
                        result.success(ok(mapOf(
                            "query" to "", "matchCount" to 0, "activeIndex" to -1)))
                    } else {
                        awaitFind(id, null, result) { webView.findNext(true) }
                    }
                }
            "findPrevious" ->
                withView(payload, result) { webView, id ->
                    if (findQueries[id] == null) {
                        result.success(ok(mapOf(
                            "query" to "", "matchCount" to 0, "activeIndex" to -1)))
                    } else {
                        awaitFind(id, null, result) { webView.findNext(false) }
                    }
                }
            "clearFind" ->
                withView(payload, result) { webView, id ->
                    webView.clearMatches()
                    findQueries.remove(id)
                    findCounts.remove(id)
                    findActive.remove(id)
                    settleFind(id, pendingFinds.remove(id))
                    result.success(ok(mapOf(
                        "query" to "", "matchCount" to 0, "activeIndex" to -1)))
                }
            "createMessageChannel" ->
                withView(payload, result) { webView, id ->
                    // The channel surface rides the bridge shim; the JS
                    // interface is installed even when the bridge is off.
                    ensureBridgeInterface(webView, id)
                    injectBridge(webView, id)
                    val channelId = "channel-${nextChannelId++}"
                    messageChannels.getOrPut(id) { mutableSetOf() }.add(channelId)
                    result.success(ok(channelId))
                }
            "postWebMessage" ->
                withView(payload, result) { webView, id ->
                    val channelId = payload["channelId"] as? String
                    val dataJson = payload["dataJson"] as? String
                    if (channelId == null || dataJson == null) {
                        reject(result, "invalidRequest", "Missing channel or data")
                    } else if (messageChannels[id]?.contains(channelId) != true) {
                        result.success(mapOf(
                            "ok" to false, "code" to "channelClosed",
                            "message" to "The message channel is closed"))
                    } else {
                        val script =
                            "window.dispatchEvent(new CustomEvent(" +
                                "'zuraffaWebview.channelMessage', {detail: {" +
                                "channelId: ${JSONObject.quote(channelId)}, " +
                                "dataJson: ${JSONObject.quote(dataJson)}}}));"
                        webView.evaluateJavascript(script) {
                            result.success(ok(null))
                        }
                    }
                }
            "closeMessageChannel" ->
                withView(payload, result) { webView, id ->
                    val channelId = payload["channelId"] as? String
                    if (channelId == null) {
                        reject(result, "invalidRequest", "Missing channel")
                    } else {
                        messageChannels[id]?.remove(channelId)
                        val script =
                            "window.dispatchEvent(new CustomEvent(" +
                                "'zuraffaWebview.channelClosed', {detail: {" +
                                "channelId: ${JSONObject.quote(channelId)}}}));"
                        webView.evaluateJavascript(script) {
                            result.success(ok(null))
                        }
                    }
                }
            "setProxy" -> {
                val host = payload["host"] as? String
                val port = (payload["port"] as? Number)?.toInt()
                if (host == null || port == null) {
                    proxySettings = emptyMap()
                    applyProxy(null)
                    result.success(ok(mapOf("bypassList" to emptyList<String>())))
                } else {
                    val settings = mutableMapOf<String, Any?>("host" to host, "port" to port)
                    (payload["username"] as? String)?.let { settings["username"] = it }
                    (payload["password"] as? String)?.let { settings["password"] = it }
                    settings["bypassList"] =
                        (payload["bypassList"] as? List<*>)?.filterIsInstance<String>()
                            ?: emptyList<String>()
                    if (!applyProxy(settings)) {
                        reject(result, "unsupported",
                            "This WebView build does not support proxy overrides")
                    } else {
                        proxySettings = settings
                        result.success(ok(settings))
                    }
                }
            }
            "readProxy" -> result.success(ok(proxySettings))
            "clearProxy" -> {
                proxySettings = emptyMap()
                applyProxy(null)
                result.success(ok(mapOf("bypassList" to emptyList<String>())))
            }
            "storeCredentials" -> {
                ensureCredentialsLoaded()
                val host = payload["host"] as? String
                val realm = payload["realm"] as? String
                val username = payload["username"] as? String
                val password = payload["password"] as? String
                if (host == null || realm == null || username == null || password == null) {
                    reject(result, "invalidRequest",
                        "Credentials need host, realm, username and password")
                } else {
                    val entry = mapOf(
                        "host" to host, "realm" to realm,
                        "username" to username, "password" to password)
                    val key = "$realm@$host"
                    credentialStore[key] = entry
                    persistCredential(key, entry)
                    result.success(ok(entry))
                }
            }
            "readCredentials" -> {
                ensureCredentialsLoaded()
                val host = payload["host"] as? String
                val realm = payload["realm"] as? String
                if (host == null || realm == null) {
                    reject(result, "invalidRequest", "Credentials need host and realm")
                } else {
                    result.success(ok(
                        credentialStore["$realm@$host"]
                            ?: mapOf(
                                "host" to host, "realm" to realm,
                                "username" to "", "password" to "")))
                }
            }
            "deleteCredentials" -> {
                ensureCredentialsLoaded()
                val host = payload["host"] as? String
                val realm = payload["realm"] as? String
                if (host == null || realm == null) {
                    reject(result, "invalidRequest", "Credentials need host and realm")
                } else {
                    val key = "$realm@$host"
                    credentialStore.remove(key)
                    persistCredential(key, null)
                    result.success(ok(null))
                }
            }
            "startLocalhostServer" -> {
                val root = payload["root"] as? String
                val port = (payload["port"] as? Number)?.toInt()
                if (root == null || port == null || port !in 1..65535) {
                    reject(result, "invalidRequest",
                        "The server needs a root and a port 1..65535")
                } else {
                    try {
                        localhostServer?.stop()
                        val server = LocalhostServer(File(root), port)
                        server.start()
                        localhostServer = server
                        result.success(ok(mapOf(
                            "root" to root, "port" to server.port, "running" to true)))
                    } catch (error: Throwable) {
                        result.success(mapOf(
                            "ok" to false, "code" to "server",
                            "message" to (error.message ?: "The server could not start")))
                    }
                }
            }
            "stopLocalhostServer" -> {
                val root = localhostServer?.root?.path ?: ""
                localhostServer?.stop()
                localhostServer = null
                result.success(ok(mapOf("root" to root, "port" to 0, "running" to false)))
            }
            "configureTracing" -> {
                tracingCategories =
                    (payload["categories"] as? List<*>)?.filterIsInstance<String>()
                        ?: emptyList()
                tracingDestination = payload["destination"] as? String
                result.success(ok(tracingSettings()))
            }
            "startTracing" -> {
                if (!WebViewFeature.isFeatureSupported(
                        WebViewFeature.TRACING_CONTROLLER_BASIC_USAGE)
                ) {
                    reject(result, "tracingUnavailable",
                        "This WebView does not support tracing")
                } else {
                    try {
                        val builder = TracingConfig.Builder()
                            .setTracingMode(TracingConfig.RECORD_CONTINUOUSLY)
                        if (tracingCategories.isEmpty()) {
                            builder.addCategories(TracingConfig.CATEGORIES_WEB_DEVELOPER)
                        } else {
                            tracingCategories.forEach { builder.addCategories(it) }
                        }
                        TracingController.getInstance().start(builder.build())
                        tracingActive = true
                        result.success(ok(tracingSettings()))
                    } catch (error: Throwable) {
                        reject(result, "tracingUnavailable",
                            error.message ?: "Tracing could not start")
                    }
                }
            }
            "stopTracing" -> {
                if (tracingActive && WebViewFeature.isFeatureSupported(
                        WebViewFeature.TRACING_CONTROLLER_BASIC_USAGE)
                ) {
                    try {
                        val destination = tracingDestination
                            ?.takeIf { it.isNotEmpty() && it != "console" }
                            ?: File(context?.cacheDir ?: File("."), "zuraffa-trace.json")
                                .absolutePath
                        val output = java.io.FileOutputStream(destination)
                        TracingController.getInstance().stop(
                            output,
                            java.util.concurrent.Executor { command ->
                                command.run()
                                runCatching { output.close() }
                            },
                        )
                    } catch (_: Throwable) {
                        // The tracing state below is the answer the app reads.
                    }
                }
                tracingActive = false
                result.success(ok(tracingSettings()))
            }
            "saveWebArchive" ->
                withView(payload, result) { webView, _ ->
                    val directory = context?.cacheDir ?: File(".")
                    val file = File.createTempFile("zuraffa-archive-", ".mht", directory)
                    webView.saveWebArchive(file.absolutePath, false) { saved ->
                        main.post {
                            val bytes = saved
                                ?.let { runCatching { File(it).readBytes() }.getOrNull() }
                            if (bytes == null || bytes.isEmpty()) {
                                reject(result, "invalidRequest",
                                    "saveWebArchive returned no archive")
                            } else {
                                result.success(ok(mapOf(
                                    "bytes" to Base64.encodeToString(
                                        bytes, Base64.NO_WRAP),
                                    "mimeType" to "multipart/related")))
                            }
                        }
                    }
                }
            "openWebArchive" ->
                withView(payload, result) { webView, id ->
                    val data = (payload["data"] as? String)?.let {
                        runCatching { Base64.decode(it, Base64.DEFAULT) }.getOrNull()
                    }
                    if (data == null || data.isEmpty()) {
                        reject(result, "invalidRequest", "Missing archive data")
                    } else {
                        val file = File.createTempFile(
                            "zuraffa-archive-", ".mht", context?.cacheDir ?: File("."))
                        file.writeBytes(data)
                        // A file URL needs file access on API 30+; the view is
                        // the caller's own, and the archive is a private cache
                        // file it just asked to open. onPageFinished lowers
                        // it again.
                        if (!webView.settings.allowFileAccess) {
                            webView.settings.allowFileAccess = true
                            archiveFileAccess.add(id)
                        }
                        webView.loadUrl("file://${file.absolutePath}")
                        result.success(ok(null))
                    }
                }
            "stopMediaCapture" ->
                withView(payload, result) { webView, _ ->
                    webView.evaluateJavascript(stopMediaScript) { value ->
                        main.post { result.success(ok(decodeJavascriptValue(value))) }
                    }
                }
            else -> reject(result, "unsupported", "The Android host does not support $op")
        }
    }

    /** Gives a headless WebView the size the print adapter renders at. */
    private fun layoutForPrint(webView: WebView) {
        if (webView.width > 0 && webView.height > 0) return
        val width = webView.width.takeIf { it > 0 }
            ?: webView.resources.displayMetrics.widthPixels
        webView.measure(
            View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
            View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED))
        webView.layout(0, 0, width, maxOf(webView.measuredHeight, 1))
    }

    /**
     * Renders the whole page of [webView] into a PDF.
     *
     * The document height comes from the page itself, the view is laid out at
     * that height and each PDF page draws its slice of it. The content width is
     * scaled into the page's printable width, so the page size only decides
     * how much of the document one sheet carries.
     */
    private fun renderPdf(
        webView: WebView,
        options: Map<String, Any?>?,
        result: MethodChannel.Result,
    ) {
        val pageSize = options?.get("pageSize") as? Map<*, *>
        val margins = options?.get("margins") as? Map<*, *>
        fun points(source: Map<*, *>?, key: String, fallback: Double): Double =
            (source?.get(key) as? Number)?.toDouble() ?: fallback
        val pageWidth = maxOf(1.0, points(pageSize, "width", 612.0))
        val pageHeight = maxOf(1.0, points(pageSize, "height", 792.0))
        val marginTop = maxOf(0.0, points(margins, "top", 0.0))
        val marginRight = maxOf(0.0, points(margins, "right", 0.0))
        val marginBottom = maxOf(0.0, points(margins, "bottom", 0.0))
        val marginLeft = maxOf(0.0, points(margins, "left", 0.0))
        val width = webView.width.takeIf { it > 0 }
            ?: webView.resources.displayMetrics.widthPixels
        val density = webView.resources.displayMetrics.density.toDouble()
        val originalWidth = webView.width
        val originalHeight = webView.height
        val originalScrollX = webView.scrollX
        val originalScrollY = webView.scrollY
        // A headless view measures its document at zero width, which inflates
        // the wrapped document height: give it the target width first.
        if (originalWidth == 0) {
            webView.measure(
                View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED))
            webView.layout(0, 0, width, maxOf(webView.measuredHeight, 1))
        }
        webView.evaluateJavascript(
            "(function () { var d = document.documentElement;" +
                " return Math.max(d.scrollHeight, d.offsetHeight," +
                " document.body ? document.body.scrollHeight : 0); })();"
        ) { raw ->
            val contentHeight = maxOf(
                ((raw?.trim('"')?.toDoubleOrNull() ?: 0.0) * density).toInt(),
                webView.height,
                1)
            webView.measure(
                View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(
                    contentHeight, View.MeasureSpec.EXACTLY))
            webView.layout(0, 0, width, contentHeight)
            val scale = maxOf(
                0.0001,
                (pageWidth - marginLeft - marginRight) / width)
            val contentPerPage = maxOf(
                1.0, (pageHeight - marginTop - marginBottom) / scale)
            val pages = maxOf(
                1, kotlin.math.ceil(contentHeight / contentPerPage).toInt())
            val document = PdfDocument()
            try {
                webView.scrollTo(0, 0)
                for (index in 0 until pages) {
                    val info = PdfDocument.PageInfo.Builder(
                        pageWidth.toInt(), pageHeight.toInt(), index + 1).create()
                    val page = document.startPage(info)
                    val canvas = page.canvas
                    canvas.translate(marginLeft.toFloat(), marginTop.toFloat())
                    canvas.scale(scale.toFloat(), scale.toFloat())
                    canvas.translate(0f, (-index * contentPerPage).toFloat())
                    webView.draw(canvas)
                    document.finishPage(page)
                }
                val out = ByteArrayOutputStream()
                document.writeTo(out)
                result.success(ok(mapOf(
                    "bytes" to Base64.encodeToString(
                        out.toByteArray(), Base64.NO_WRAP),
                    "pageCount" to pages)))
            } catch (error: Throwable) {
                reject(result, "unknown",
                    error.message ?: "The PDF creation failed")
            } finally {
                document.close()
                // The export forced a layout at document height and scrolled
                // the view: put the live view back the way it was.
                if (originalWidth > 0 && originalHeight > 0) {
                    webView.layout(0, 0, originalWidth, originalHeight)
                }
                webView.scrollTo(originalScrollX, originalScrollY)
            }
        }
    }

    /** Runs one find step and answers when the WebView reports its final count. */
    private fun awaitFind(
        id: String,
        query: String?,
        result: MethodChannel.Result,
        trigger: () -> Unit,
    ) {
        findToken += 1
        val token = findToken
        settleFind(id, pendingFinds.put(id, PendingFind(token, query, result)))
        // A destroyed or blank page may never report: answer from the last
        // known counts instead of leaving the call pending forever.
        main.postDelayed({
            val pending = pendingFinds[id]
            if (pending != null && pending.token == token) {
                pendingFinds.remove(id)
                settleFind(id, pending)
            }
        }, 3000)
        trigger()
    }

    private fun settleFind(id: String, pending: PendingFind?) {
        if (pending == null) return
        val count = findCounts[id] ?: 0
        val active = findActive[id] ?: 0
        pending.result.success(ok(mapOf(
            "query" to (pending.query ?: findQueries[id] ?: ""),
            "matchCount" to count,
            "activeIndex" to if (count == 0) -1 else minOf(active, count - 1))))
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
                        // A channel-only view (bridge off) keeps its channels
                        // open across navigation, so its shim is re-injected
                        // too: messageChannels is the channel-enabled state.
                        if (needsBridgeShim(id)) {
                            view?.let { ensureBridgeInterface(it, id) }
                            injectBridge(view, id, rotateNonce = true)
                        }
                        emit(id, "loadStarted", mapOf("url" to url))
                    }

                    override fun onPageFinished(view: WebView?, url: String?) {
                        progressById[id] = 1.0
                        injectUserScripts(view, id, "documentEnd")
                        // Safety net: a documentStart injection can race the new
                        // document; the shim is idempotent, the nonce is kept.
                        if (needsBridgeShim(id)) injectBridge(view, id)
                        if (pullToRefresh.contains(id)) {
                            view?.evaluateJavascript(
                                "$pullToRefreshShim\n" +
                                    "window.__zuraffaPullToRefresh && " +
                                    "window.__zuraffaPullToRefresh.set(true);",
                                null,
                            )
                        }
                        // The injected stylesheet lives in the document, so
                        // it is gone after every navigation: re-apply it.
                        view?.let { applyBlockerStyles(it, id) }
                        // File access was raised only to open an archive:
                        // lower it again once that document has loaded.
                        lowerArchiveFileAccess(view, id)
                        emit(id, "loadStopped", mapOf("url" to url, "title" to view?.title))
                    }

                    override fun onReceivedError(
                        view: WebView?,
                        request: WebResourceRequest?,
                        error: WebResourceError?,
                    ) {
                        // A failed archive load never reaches onPageFinished.
                        if (request?.isForMainFrame == true) {
                            lowerArchiveFileAccess(view, id)
                        }
                        emit(id, "loadFailed", mapOf(
                            "code" to error?.errorCode?.toString(),
                            "message" to error?.description?.toString(),
                        ))
                    }

                    override fun onReceivedHttpAuthRequest(
                        view: WebView?,
                        handler: HttpAuthHandler?,
                        host: String?,
                        realm: String?,
                    ) {
                        if (handler == null) return
                        nextRequestId += 1
                        val challengeId = "auth-$nextRequestId"
                        putPending(pendingAuth, challengeId, id, handler)
                        emit(id, "httpAuthRequested", mapOf(
                            "challengeId" to challengeId,
                            "host" to (host ?: ""),
                            "realm" to (realm ?: ""),
                            "scheme" to "basic",
                            "previousFailure" to false,
                        ))
                    }

                    override fun shouldInterceptRequest(
                        view: WebView?,
                        request: WebResourceRequest?,
                    ): WebResourceResponse? {
                        val target = request?.url?.toString() ?: return null
                        val rules = synchronized(contentBlockers) {
                            contentBlockers[id]?.toList() ?: emptyList()
                        }
                        for (rule in rules) {
                            if (rule.blockRegex?.containsMatchIn(target) == true) {
                                return WebResourceResponse(
                                    "text/plain", "utf-8",
                                    ByteArrayInputStream(ByteArray(0)))
                            }
                        }
                        return null
                    }
                }
                webChromeClient = object : WebChromeClient() {
                    override fun onProgressChanged(view: WebView?, newProgress: Int) {
                        val value = newProgress / 100.0
                        progressById[id] = value
                        emit(id, "progressChanged", mapOf("progress" to value))
                    }

                    override fun onJsAlert(
                        view: WebView?, url: String?, message: String?,
                        jsResult: JsResult?,
                    ): Boolean =
                        enqueueDialog(id, "alert", message ?: "", "", jsResult)

                    override fun onJsConfirm(
                        view: WebView?, url: String?, message: String?,
                        jsResult: JsResult?,
                    ): Boolean =
                        enqueueDialog(id, "confirm", message ?: "", "", jsResult)

                    override fun onJsPrompt(
                        view: WebView?, url: String?, message: String?,
                        defaultValue: String?, jsResult: JsPromptResult?,
                    ): Boolean =
                        enqueueDialog(
                            id, "prompt", message ?: "", defaultValue ?: "",
                            jsResult)

                    override fun onPermissionRequest(request: PermissionRequest?) {
                        if (request == null) return
                        nextRequestId += 1
                        val requestId = "permission-$nextRequestId"
                        putPending(pendingPermissions, requestId, id, request)
                        emit(id, "permissionRequested", mapOf(
                            "requestId" to requestId,
                            "resource" to permissionResource(request.resources),
                            "origin" to request.origin.toString(),
                        ))
                    }

                    override fun onShowFileChooser(
                        view: WebView?,
                        filePathCallback: ValueCallback<Array<Uri>>?,
                        fileChooserParams: FileChooserParams?,
                    ): Boolean {
                        if (filePathCallback == null) return false
                        nextRequestId += 1
                        val requestId = "fileChooser-$nextRequestId"
                        putPending(
                            pendingFileChoosers, requestId, id, filePathCallback)
                        val accept = fileChooserParams?.acceptTypes?.toList()
                            ?: emptyList()
                        emit(id, "fileChooserRequested", mapOf(
                            "requestId" to requestId,
                            "acceptTypesJson" to JSONArray(accept).toString(),
                            "allowsMultiple" to
                                (fileChooserParams?.mode ==
                                    WebChromeClient.FileChooserParams.MODE_OPEN_MULTIPLE),
                        ))
                        return true
                    }

                    override fun onCreateWindow(
                        view: WebView?,
                        isDialog: Boolean,
                        isUserGesture: Boolean,
                        resultMsg: android.os.Message?,
                    ): Boolean = openWindow(id, resultMsg)
                }
                setDownloadListener {
                        url, _, contentDisposition, mimeType, contentLength ->
                    nextRequestId += 1
                    val requestId = "download-$nextRequestId"
                    val filename = downloadFilename(url, contentDisposition)
                    putPending(
                        pendingDownloads, requestId, id,
                        DownloadRequest(
                            requestId, id, url, mimeType ?: "", filename,
                            contentLength.takeIf { it >= 0 }))
                    emit(id, "downloadRequested", mapOf(
                        "requestId" to requestId,
                        "url" to url,
                        "mimeType" to (mimeType ?: ""),
                        "filename" to filename,
                        "disposition" to "attachment",
                    ))
                }
                setFindListener {
                        activeMatchOrdinal, numberOfMatches, isDoneCounting ->
                    if (!isDoneCounting) return@setFindListener
                    findCounts[id] = numberOfMatches
                    findActive[id] = activeMatchOrdinal
                    settleFind(id, pendingFinds.remove(id))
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
                pullToRefresh.remove(id)
                archiveFileAccess.remove(id)
                synchronized(contentBlockers) { contentBlockers.remove(id) }
                clearPendingRequests(id)
                reloadGenerations.remove(id)
                reloadCacheModes.remove(id)
                messageChannels.remove(id)
                findQueries.remove(id)
                findCounts.remove(id)
                findActive.remove(id)
                pendingFinds.remove(id)?.result?.success(mapOf(
                    "ok" to false, "code" to "disposed",
                    "message" to "Unknown WebView"))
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
        ensureBridgeInterface(webView, id)
        injectBridge(webView, id, rotateNonce = true)
    }

    /** Installs the page-facing JS interface once per view. */
    private fun ensureBridgeInterface(webView: WebView, id: String) {
        if (bridgeInterfaces.add(id)) {
            webView.addJavascriptInterface(BridgeEndpoint(id), BRIDGE_INTERFACE_NAME)
        }
    }

    /** The view's document needs the shim: the bridge or a channel is live. */
    private fun needsBridgeShim(id: String): Boolean =
        bridgeEnabled.contains(id) || messageChannels[id]?.isNotEmpty() == true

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
        if (body.optString("kind") == "channel") {
            val channelId = body.optString("channelId")
            if (channelId.isEmpty() ||
                messageChannels[id]?.contains(channelId) != true
            ) return
            emit(id, "webMessage", mapOf(
                "channelId" to channelId,
                "dataJson" to body.optString("dataJson", "null"),
                "sourceOrigin" to originOf(webView),
                "sourceFrameId" to "main",
            ))
            return
        }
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

    private fun historyOf(webView: WebView): Map<String, Any?> {
        val list = webView.copyBackForwardList()
        val entries = (0 until list.size).map { index ->
            val item = list.getItemAtIndex(index)
            mapOf(
                "index" to index,
                "url" to item.url,
                "title" to item.title,
                "isCurrent" to (index == list.currentIndex),
            )
        }
        return mapOf("currentIndex" to list.currentIndex, "entries" to entries)
    }

    private fun originOfUrl(url: String?): String? {
        if (url == null) return null
        val uri = Uri.parse(url)
        val scheme = uri.scheme ?: return null
        val host = uri.host ?: return null
        val defaultPort = when (scheme) {
            "https" -> 443
            "http" -> 80
            else -> -1
        }
        val port =
            if (uri.port >= 0 && uri.port != defaultPort) ":${uri.port}" else ""
        return "$scheme://$host$port"
    }

    private fun storageObject(area: String): String =
        if (area == "session") "sessionStorage" else "localStorage"

    /**
     * Reads [area] of [origin]. The live view answers when it is already on
     * the origin; otherwise a temporary view loads the origin (the app-wide
     * WebView data directory is shared, so it sees the same local storage).
     */
    private fun readOriginStorage(
        webView: WebView,
        origin: String,
        area: String,
        answer: (Any?, String?) -> Unit,
    ) {
        val store = storageObject(area)
        val script =
            "JSON.stringify(Object.fromEntries(Object.keys($store).map(" +
                "function (k) { return [k, $store.getItem(k)]; })))"
        if (originOfUrl(webView.url) == origin) {
            webView.evaluateJavascript(script) { value ->
                answer(decodeJavascriptValue(value), null)
            }
            return
        }
        if (area == "session") {
            answer(
                null,
                "Session storage is only readable from the view's current origin")
            return
        }
        val ctx = context
        if (ctx == null) {
            answer(null, "No Android context")
            return
        }
        val page = WebView(ctx)
        page.settings.javaScriptEnabled = true
        page.settings.domStorageEnabled = true
        var settled = false
        val settle: (Any?, String?) -> Unit = { value, error ->
            if (!settled) {
                settled = true
                page.destroy()
                answer(value, error)
            }
        }
        page.webViewClient = object : WebViewClient() {
            override fun onPageFinished(view: WebView?, url: String?) {
                view?.evaluateJavascript(script) { value ->
                    settle(decodeJavascriptValue(value), null)
                }
            }
        }
        page.loadUrl(origin)
        main.postDelayed({ settle(null, "Timed out loading $origin") }, 10000)
    }

    /** Registers one JavaScript dialog and tells the app. */
    private fun enqueueDialog(
        id: String,
        kind: String,
        message: String,
        defaultText: String,
        jsResult: JsResult?,
    ): Boolean {
        if (jsResult == null) return false
        nextRequestId += 1
        val requestId = "dialog-$nextRequestId"
        putPending(pendingDialogs, requestId, id, PendingDialog(jsResult, kind))
        emit(id, "javaScriptDialog", mapOf(
            "requestId" to requestId,
            "dialogKind" to kind,
            "message" to message,
            "defaultText" to defaultText,
        ))
        return true
    }

    /** Holds a popup until the app answers; an allowed popup loads in place. */
    private fun openWindow(id: String, resultMsg: android.os.Message?): Boolean {
        val ctx = context ?: return false
        val message = resultMsg ?: return false
        val transport =
            message.obj as? WebView.WebViewTransport ?: return false
        nextRequestId += 1
        val requestId = "window-$nextRequestId"
        val temp = WebView(ctx)
        temp.settings.javaScriptEnabled = true
        temp.settings.domStorageEnabled = true
        val pending = PendingWindow(id, temp)
        putPending(pendingWindows, requestId, id, pending)
        temp.webViewClient = object : WebViewClient() {
            private var announced = false

            private fun announce(target: String?) {
                if (announced || target.isNullOrEmpty()) return
                announced = true
                pending.url = target
                emit(id, "windowRequested", mapOf(
                    "requestId" to requestId,
                    "targetUrl" to target,
                    "windowFeaturesJson" to "{}",
                ))
            }

            override fun shouldOverrideUrlLoading(
                view: WebView?,
                request: WebResourceRequest?,
            ): Boolean {
                announce(request?.url?.toString())
                return true
            }

            override fun onPageStarted(
                view: WebView?,
                url: String?,
                favicon: Bitmap?,
            ) {
                announce(url)
            }
        }
        transport.webView = temp
        message.sendToTarget()
        return true
    }

    private fun permissionResource(resources: Array<String>): String {
        val camera = resources.contains(PermissionRequest.RESOURCE_VIDEO_CAPTURE)
        val microphone =
            resources.contains(PermissionRequest.RESOURCE_AUDIO_CAPTURE)
        return when {
            camera && microphone -> "cameraAndMicrophone"
            camera -> "camera"
            microphone -> "microphone"
            else -> "unknown"
        }
    }

    private fun downloadFilename(url: String, disposition: String?): String {
        disposition?.split(";")?.map { it.trim() }?.firstOrNull {
            it.startsWith("filename=", ignoreCase = true)
        }?.let { pair ->
            val raw = pair.substringAfter('=').trim().trim('"')
            if (raw.isNotEmpty()) return raw
        }
        val path = runCatching { Uri.parse(url).lastPathSegment }.getOrNull()
        return if (path.isNullOrEmpty()) "download" else path
    }

    private fun defaultDownloadPath(filename: String): String {
        val ctx = context
        val dir = ctx?.getExternalFilesDir(
            android.os.Environment.DIRECTORY_DOWNLOADS) ?: ctx?.filesDir
        return if (dir == null) filename else File(dir, filename).absolutePath
    }

    /** Streams one allowed download, emitting progress the Dart side follows. */
    private fun startDownload(request: DownloadRequest, destination: File) {
        Thread {
            var connection: HttpURLConnection? = null
            try {
                destination.parentFile?.mkdirs()
                connection = URL(request.url).openConnection() as HttpURLConnection
                connection.connectTimeout = 15000
                connection.readTimeout = 15000
                connection.connect()
                val total = connection.contentLength
                    .takeIf { it >= 0 }?.toLong() ?: (request.contentLength ?: -1L)
                var received = 0L
                var lastEmit = 0L
                connection.inputStream.use { input ->
                    destination.outputStream().use { output ->
                        val buffer = ByteArray(64 * 1024)
                        while (true) {
                            val read = input.read(buffer)
                            if (read < 0) break
                            output.write(buffer, 0, read)
                            received += read
                            if (received - lastEmit > 256 * 1024) {
                                lastEmit = received
                                emit(request.viewId, "downloadProgress", mapOf(
                                    "downloadId" to request.requestId,
                                    "receivedBytes" to received,
                                    "totalBytes" to total,
                                    "done" to false,
                                ))
                            }
                        }
                    }
                }
                emit(request.viewId, "downloadProgress", mapOf(
                    "downloadId" to request.requestId,
                    "receivedBytes" to received,
                    "totalBytes" to total,
                    "done" to true,
                ))
            } catch (error: Throwable) {
                // A terminal progress event tells the Dart side it ended.
                emit(request.viewId, "downloadProgress", mapOf(
                    "downloadId" to request.requestId,
                    "receivedBytes" to 0L,
                    "totalBytes" to 0L,
                    "done" to true,
                ))
            } finally {
                connection?.disconnect()
            }
        }.start()
    }

    private fun parseBlockerRule(
        identifier: String,
        triggerJson: String,
        actionJson: String,
    ): BlockerRule {
        val trigger = try {
            JSONObject(triggerJson)
        } catch (error: JSONException) {
            JSONObject()
        }
        val action = try {
            JSONObject(actionJson)
        } catch (error: JSONException) {
            JSONObject()
        }
        val filter = trigger.optString("url-filter").takeIf { it.isNotEmpty() }
        val regex = filter?.let {
            try {
                Regex(it)
            } catch (error: Exception) {
                null
            }
        }
        val type = action.optString("type")
        return BlockerRule(
            identifier,
            if (type == "block") regex else null,
            if (type == "css-display-none") action.optString("selector") else null,
        )
    }

    /** Applies the css-display-none rules of one view to its live document. */
    private fun applyBlockerStyles(webView: WebView, id: String) {
        val rules = synchronized(contentBlockers) {
            contentBlockers[id]?.toList() ?: emptyList()
        }
        val css = rules.mapNotNull { rule ->
            rule.selector?.let { "$it { display: none !important; }" }
        }.joinToString("\n")
        val script =
            "var old = document.getElementById('zuraffa-blocker-style');" +
                "if (old) old.remove();" +
                "var style = document.createElement('style');" +
                "style.id = 'zuraffa-blocker-style';" +
                "style.textContent = ${JSONObject.quote(css)};" +
                "document.documentElement.appendChild(style);"
        webView.evaluateJavascript(script, null)
    }

    private fun drawWebView(webView: WebView, payload: Map<String, Any?>): Bitmap? {
        val x = (payload["x"] as? Number)?.toInt() ?: 0
        val y = (payload["y"] as? Number)?.toInt() ?: 0
        var width = (payload["width"] as? Number)?.toInt() ?: webView.width
        var height = (payload["height"] as? Number)?.toInt() ?: webView.height
        if (width <= 0 || height <= 0) {
            webView.measure(
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED),
            )
            if (width <= 0) width = webView.measuredWidth
            if (height <= 0) height = webView.measuredHeight
        }
        if (width <= 0 || height <= 0) return null
        return try {
            val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bitmap)
            canvas.translate(-x.toFloat(), -y.toFloat())
            webView.draw(canvas)
            bitmap
        } catch (error: Throwable) {
            null
        }
    }

    /** Applies [settings] (or clears the proxy when null) process-wide.
     *
     *  Returns false when this WebView build has no proxy override, so the
     *  caller can answer `unsupported` instead of claiming it applied.
     */
    private fun applyProxy(settings: Map<String, Any?>?): Boolean {
        if (!WebViewFeature.isFeatureSupported(WebViewFeature.PROXY_OVERRIDE)) {
            return false
        }
        val controller = ProxyController.getInstance()
        val executor = java.util.concurrent.Executor { it.run() }
        val host = settings?.get("host") as? String
        val port = (settings?.get("port") as? Number)?.toInt()
        if (host == null || port == null) {
            controller.clearProxyOverride(executor) {}
            return true
        }
        val builder = ProxyConfig.Builder().addProxyRule("$host:$port")
        (settings["bypassList"] as? List<*>)?.filterIsInstance<String>()
            ?.forEach { builder.addBypassRule(it) }
        controller.setProxyOverride(builder.build(), executor) {}
        return true
    }

    /** Lowers the file access raised to open an archive, once it is done. */
    private fun lowerArchiveFileAccess(view: WebView?, id: String) {
        if (archiveFileAccess.remove(id) != null) {
            view?.settings?.allowFileAccess = false
        }
    }

    /** The tracing settings as the host currently knows them. */
    private fun tracingSettings(): Map<String, Any?> = mapOf(
        "categories" to tracingCategories,
        "destination" to tracingDestination,
    )

    private fun credentialPreferences(): SharedPreferences? =
        context?.getSharedPreferences("zuraffa_webview_credentials", Context.MODE_PRIVATE)

    private fun ensureCredentialsLoaded() {
        if (credentialsLoaded) return
        credentialsLoaded = true
        val prefs = credentialPreferences() ?: return
        for (key in prefs.getStringSet("keys", emptySet()) ?: emptySet()) {
            val stored = prefs.getString("entry:$key", null) ?: continue
            val parts = stored.split(":", limit = 2)
            if (parts.size != 2) continue
            try {
                val iv = Base64.decode(parts[0], Base64.NO_WRAP)
                val cipher = credentialCipher(encrypt = false, iv = iv)
                val plain = cipher.doFinal(Base64.decode(parts[1], Base64.NO_WRAP))
                val entry = JSONObject(String(plain, Charsets.UTF_8)).toMap()
                credentialStore[key] = entry.mapValues { it.value.toString() }
            } catch (_: Throwable) {
                // A key the Keystore can no longer unwrap is dropped, not fatal.
                prefs.edit().remove("entry:$key").apply()
            }
        }
    }

    /** Stores one credential encrypted under an Android Keystore key. */
    private fun persistCredential(key: String, entry: Map<String, String>?) {
        val prefs = credentialPreferences() ?: return
        val keys = (prefs.getStringSet("keys", emptySet()) ?: emptySet()).toMutableSet()
        if (entry == null) {
            keys.remove(key)
            prefs.edit().remove("entry:$key").putStringSet("keys", keys).apply()
            return
        }
        try {
            val cipher = credentialCipher(encrypt = true)
            val json = JSONObject().apply {
                entry.forEach { (name, value) -> put(name, value) }
            }.toString()
            val encrypted = cipher.doFinal(json.toByteArray(Charsets.UTF_8))
            val stored = Base64.encodeToString(cipher.iv, Base64.NO_WRAP) + ":" +
                Base64.encodeToString(encrypted, Base64.NO_WRAP)
            keys.add(key)
            prefs.edit().putString("entry:$key", stored)
                .putStringSet("keys", keys).apply()
        } catch (_: Throwable) {
            // Storage is best effort: the in-memory entry still serves this run.
        }
    }

    private fun credentialCipher(encrypt: Boolean, iv: ByteArray? = null): Cipher {
        val keyStore = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
        val alias = "zuraffa_webview_credentials"
        if (!keyStore.containsAlias(alias)) {
            val generator = KeyGenerator.getInstance(
                KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore")
            generator.init(
                KeyGenParameterSpec.Builder(
                    alias,
                    KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT)
                    .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                    .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                    .build())
            generator.generateKey()
        }
        val key = keyStore.getKey(alias, null) as SecretKey
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        if (encrypt) {
            cipher.init(Cipher.ENCRYPT_MODE, key)
        } else {
            cipher.init(Cipher.DECRYPT_MODE, key, GCMParameterSpec(128, iv))
        }
        return cipher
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
            bridgeEnabled.clear()
            bridgeInterfaces.clear()
            bridgeNonces.clear()
            messageChannels.clear()
            findQueries.clear()
            findCounts.clear()
            findActive.clear()
            pendingFinds.clear()
            localhostServer?.stop()
            localhostServer = null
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

        /** Stops every live capture stream and reports what was stopped. */
        val stopMediaScript = """
(function () {
  var stopped = {camera: false, microphone: false};
  function stop(stream) {
    if (!stream || !stream.getTracks) return;
    stream.getTracks().forEach(function (track) {
      if (track.readyState === 'live') {
        if (track.kind === 'video') stopped.camera = true;
        if (track.kind === 'audio') stopped.microphone = true;
      }
      track.stop();
    });
  }
  ((window.__zuraffaMedia && window.__zuraffaMedia.streams) || []).forEach(stop);
  Array.prototype.forEach.call(document.querySelectorAll('video, audio'), function (element) {
    stop(element.srcObject);
  });
  if (window.__zuraffaMedia) window.__zuraffaMedia.streams = [];
  return stopped;
})();
"""

        /** A page-side pull-to-refresh: a downward wheel at the top reloads once. */
        val pullToRefreshShim = """
(function () {
  if (window.__zuraffaPullToRefresh) return;
  var enabled = false;
  var pulled = 0;
  window.__zuraffaPullToRefresh = {
    set: function (value) { enabled = value; pulled = 0; }
  };
  window.addEventListener('wheel', function (event) {
    if (!enabled || window.scrollY > 0) { pulled = 0; return; }
    if (event.deltaY > 0) { pulled = 0; return; }
    pulled += -event.deltaY;
    if (pulled < 80) return;
    pulled = 0;
    location.reload();
  }, { passive: true });
})();
"""

        /** The page shim: mirrors the macOS/iOS `window.zuraffaWebview`. */
        val bridgeShim = """
(function () {
  if (window.zuraffaWebview) return;
  var nonce = "__NONCE__";
  var pending = {};
  var listeners = {};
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
    },
    onMessage: function (channelId, listener) {
      (listeners[channelId] || (listeners[channelId] = [])).push(listener);
    },
    postMessage: function (channelId, data) {
      send({
        kind: 'channel',
        channelId: channelId,
        dataJson: JSON.stringify(data === undefined ? null : data)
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
  window.addEventListener('zuraffaWebview.channelMessage', function (event) {
    var detail = event.detail || {};
    var data = parse(detail.dataJson, detail.dataJson);
    (listeners[detail.channelId] || []).forEach(function (listener) {
      try { listener(data); } catch (_) {}
    });
  });
  window.addEventListener('zuraffaWebview.channelClosed', function (event) {
    delete listeners[(event.detail || {}).channelId];
  });
})();
"""

    }
}

/** A loopback static-file HTTP server, the Android peer of the macOS one. */
private class LocalhostServer(val root: File, port: Int) {
    private var serverSocket: ServerSocket? = null
    private var worker: Thread? = null
    var port: Int = port
        private set

    fun start() {
        val socket = ServerSocket()
        socket.reuseAddress = true
        socket.bind(
            java.net.InetSocketAddress(InetAddress.getByName("127.0.0.1"), port), 50)
        serverSocket = socket
        this.port = socket.localPort
        worker = Thread({
            while (true) {
                val connection = try {
                    socket.accept()
                } catch (_: Throwable) {
                    break
                }
                Thread { serve(connection) }.apply { isDaemon = true }.start()
            }
        }, "zuraffa-localhost-server").apply {
            isDaemon = true
            start()
        }
    }

    fun stop() {
        try {
            serverSocket?.close()
        } catch (_: Throwable) {
            // Closing an already-closed socket is the expected path.
        }
        serverSocket = null
        worker = null
    }

    private fun serve(connection: Socket) {
        connection.use { socket ->
            try {
                val requestLine = readLine(socket.getInputStream()) ?: return
                val target = requestLine.split(" ").getOrNull(1) ?: "/"
                val relative = Uri.decode(target.substringBefore("?").trimStart('/'))
                // Containment: both paths are canonical before the prefix
                // check, so neither `..` segments nor symlinks escape root.
                val base = root.canonicalFile
                val file = File(base, relative).canonicalFile
                val inside =
                    file == base || file.path.startsWith(base.path + File.separator)
                val status: Int
                val type: String
                val body: ByteArray
                when {
                    !inside -> {
                        status = 403
                        type = "text/plain"
                        body = "Forbidden".toByteArray()
                    }
                    file.isFile -> {
                        status = 200
                        type = contentType(file.extension)
                        body = file.readBytes()
                    }
                    else -> {
                        status = 404
                        type = "text/plain"
                        body = "Not Found".toByteArray()
                    }
                }
                val reason = when (status) {
                    200 -> "OK"
                    403 -> "Forbidden"
                    else -> "Not Found"
                }
                val header =
                    "HTTP/1.1 $status $reason\r\nContent-Type: $type\r\n" +
                        "Content-Length: ${body.size}\r\nConnection: close\r\n\r\n"
                val output = socket.getOutputStream()
                output.write(header.toByteArray())
                output.write(body)
                output.flush()
            } catch (_: Throwable) {
                // One broken connection never stops the listener.
            }
        }
    }

    private fun readLine(input: java.io.InputStream): String? {
        val line = StringBuilder()
        while (true) {
            val byte = input.read()
            if (byte == -1) return if (line.isEmpty()) null else line.toString()
            if (byte == '\n'.code) return line.toString().trimEnd('\r')
            line.append(byte.toChar())
        }
    }

    private fun contentType(extension: String): String =
        when (extension.lowercase()) {
            "html", "htm" -> "text/html"
            "css" -> "text/css"
            "js" -> "text/javascript"
            "json" -> "application/json"
            "png" -> "image/png"
            "jpg", "jpeg" -> "image/jpeg"
            "svg" -> "image/svg+xml"
            else -> "application/octet-stream"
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
