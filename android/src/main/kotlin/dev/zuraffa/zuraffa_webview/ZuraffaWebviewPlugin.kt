package dev.zuraffa.zuraffa_webview

import android.content.Context
import android.content.Intent
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.IntentFilter
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.pdf.PdfDocument
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.print.PrintAttributes
import android.print.PrintManager
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import android.view.ActionMode
import android.view.DragEvent
import android.view.Menu
import android.view.MenuItem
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
import java.util.concurrent.ArrayBlockingQueue
import java.util.concurrent.ExecutorService
import java.util.concurrent.RejectedExecutionHandler
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit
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

/** Owns the live headless [WebView] instances of the Android adapter. */
private class WebViewHost {
    var channel: MethodChannel? = null
    var context: Context? = null

    private val main = Handler(Looper.getMainLooper())
    private val views = mutableMapOf<String, WebView>()
    /** What each view has in effect and the report of its last apply. */
    private val effectiveSettings = mutableMapOf<String, Map<String, Any?>>()
    private val settingsReports = mutableMapOf<String, Map<String, Any?>>()
    /** The app-defined context-menu entries of each view. */
    private val contextMenuEntries = mutableMapOf<String, List<Pair<String, String>>>()
    private val progressById = mutableMapOf<String, Double>()
    private val userScripts = mutableMapOf<String, MutableMap<String, Pair<String, String>>>()
    private val bridgeEnabled = mutableSetOf<String>()
    private val bridgeInterfaces = mutableSetOf<String>()
    private val bridgeNonces = mutableMapOf<String, String>()
    private var nextId = 0
    private var nextRequestId = 0
    /** Views carrying the passkey/notification page shim. */
    private val passkeyViews = mutableSetOf<String>()
    /** The passkey shim nonce of each view. */
    private val passkeyNonces = mutableMapOf<String, String>()
    /** Passkey ceremonies waiting for the app's answer: request id -> view. */
    private val pendingPasskeys = mutableMapOf<String, String>()
    /** Notification permission requests waiting for the app: id -> view. */
    private val pendingNotificationPermissions = mutableMapOf<String, String>()
    /** The session permission decision of a view. */
    private val notificationPermissions = mutableMapOf<String, String>()
    /** Displayed notifications by identifier, for the click payload. */
    private val notificationPayloads = mutableMapOf<String, Map<String, String>>()
    /** The stable, unique PendingIntent request code of each notification. */
    private val notificationRequestCodes = mutableMapOf<String, Int>()
    private var nextNotificationRequestCode = 1
    /** Files dropped on each view, drained by `takeDroppedFiles`. */
    private val droppedFiles = mutableMapOf<String, MutableList<Pair<String, String>>>()
    /** Receives notification clicks while the engine is attached. */
    private var notificationReceiver: BroadcastReceiver? = null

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
    /** The temporary archive file of each view, deleted when its load ends. */
    private val archiveFiles = mutableMapOf<String, File>()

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
                        return@withView
                    }
                    val method = ((payload["method"] as? String) ?: "GET").uppercase()
                    val headers = parseHeaders(payload["headersJson"] as? String)
                    if (headers == null) {
                        reject(
                            result, "invalidRequest",
                            "headersJson is not a JSON object of string values"
                        )
                        return@withView
                    }
                    val body = payload["body"] as? String
                    when {
                        method == "GET" && body.isNullOrEmpty() -> {
                            if (headers.isEmpty()) webView.loadUrl(uri)
                            else webView.loadUrl(uri, headers)
                            result.success(ok(null))
                        }
                        method == "POST" && headers.isEmpty() && !body.isNullOrEmpty() -> {
                            webView.postUrl(uri, (body ?: "").toByteArray(Charsets.UTF_8))
                            result.success(ok(null))
                        }
                        else ->
                            reject(
                                result, "unsupported",
                                "The Android host cannot honor $method with headers or a body"
                            )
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
                            "$area.setItem(${JSONObject.quote(entry.key)}, " +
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
                        val applied = mutableListOf<String>()
                        (settings["javaScriptEnabled"] as? Boolean)?.let {
                            web.javaScriptEnabled = it
                            applied.add("javaScriptEnabled")
                        }
                        (settings["domStorageEnabled"] as? Boolean)?.let {
                            web.domStorageEnabled = it
                            applied.add("domStorageEnabled")
                        }
                        (settings["userAgent"] as? String)?.let {
                            web.userAgentString = it
                            applied.add("userAgent")
                        }
                        (settings["supportZoom"] as? Boolean)?.let {
                            web.setSupportZoom(it)
                            applied.add("supportZoom")
                        }
                        (settings["debuggingEnabled"] as? Boolean)?.let {
                            WebView.setWebContentsDebuggingEnabled(it)
                            applied.add("debuggingEnabled")
                        }
                        (settings["bridgeEnabled"] as? Boolean)?.let { enabled ->
                            if (enabled) {
                                enableBridge(webView, id)
                            } else {
                                disableBridge(webView, id)
                            }
                            applied.add("bridgeEnabled")
                        }
                        recordSettings(id, settings, applied, merge = true)
                        result.success(ok(null))
                    }
                }
            "readEffectiveSettings" ->
                withView(payload, result) { _, id ->
                    result.success(ok(mapOf(
                        "settings" to (effectiveSettings[id] ?: emptyMap<String, Any?>()),
                        "report" to (settingsReports[id] ?: emptySettingsReport("android")))))
                }
            "setContextMenuEntries" ->
                withView(payload, result) { webView, id ->
                    val entries = (payload["entries"] as? List<*>)?.mapNotNull { raw ->
                        val entry = raw as? Map<*, *> ?: return@mapNotNull null
                        val entryId = entry["id"] as? String ?: return@mapNotNull null
                        val label = entry["label"] as? String ?: return@mapNotNull null
                        entryId to label
                    } ?: emptyList()
                    val target = webView as? ZuraffaWebView
                    if (target == null) {
                        reject(result, "unsupported", "This view does not carry a context menu")
                    } else {
                        contextMenuEntries[id] = entries
                        target.contextMenuEntries = entries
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
                    finishArchive(webView, id)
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
            "reportViewSize" ->
                withView(payload, result) { webView, _ ->
                    val width = (payload["width"] as? Number)?.toInt() ?: 0
                    val height = (payload["height"] as? Number)?.toInt() ?: 0
                    val ratio =
                        (payload["devicePixelRatio"] as? Number)?.toDouble() ?: 1.0
                    webView.evaluateJavascript(
                        "window.__zuraffaViewSize = {width: $width, height: $height, " +
                            "devicePixelRatio: $ratio};" +
                            "window.dispatchEvent(new Event('resize'));",
                        null,
                    )
                    result.success(ok(null))
                }
            "insertText" ->
                withView(payload, result) { webView, _ ->
                    val text = payload["text"] as? String
                    if (text == null) {
                        reject(result, "invalidRequest", "Missing text")
                    } else {
                        webView.evaluateJavascript(
                            "document.execCommand('insertText', false, " +
                                "${JSONObject.quote(text)});",
                            null,
                        )
                        result.success(ok(null))
                    }
                }
            "takeDroppedFiles" -> {
                val id = payload["webViewId"] as? String
                if (id == null) {
                    reject(result, "invalidRequest", "Missing webViewId")
                } else {
                    val files = droppedFiles.remove(id) ?: mutableListOf()
                    result.success(ok(files.map { (path, mime) ->
                        mapOf("path" to path, "mimeType" to mime)
                    }))
                }
            }
            "respondToPasskey" -> {
                val webViewId = payload["webViewId"] as? String
                val requestId = payload["requestId"] as? String
                val encoded = payload["result"] as? Map<*, *>
                val webView = webViewId?.let { views[it] }
                if (webViewId == null || requestId == null ||
                    encoded == null || webView == null
                ) {
                    reject(result, "invalidRequest", "Missing passkey answer")
                } else if (pendingPasskeys[requestId] != webViewId) {
                    reject(result, "invalidRequest", "Unknown passkey request")
                } else {
                    val status = encoded["status"] as? String ?: "failed"
                    val script = if (status == "credential") {
                        val credentialJson =
                            encoded["credentialJson"] as? String ?: "{}"
                        "window.__zuraffaPasskeyResolve(${JSONObject.quote(requestId)}, " +
                            "${JSONObject.quote(credentialJson)});"
                    } else {
                        val code = if (status == "cancelled") "cancelled"
                            else encoded["code"] as? String ?: "failed"
                        val message = encoded["message"] as? String
                            ?: if (status == "cancelled") "The user cancelled"
                            else "The passkey ceremony failed"
                        "window.__zuraffaPasskeyReject(${JSONObject.quote(requestId)}, " +
                            "${JSONObject.quote(code)}, ${JSONObject.quote(message)});"
                    }
                    webView.evaluateJavascript(script) { value ->
                        if (value == null) {
                            // The script threw: the page is still waiting, so
                            // the request stays answerable.
                            main.post {
                                reject(
                                    result, "unknown",
                                    "The page script failed",
                                )
                            }
                        } else {
                            pendingPasskeys.remove(requestId)
                            main.post { result.success(ok(null)) }
                        }
                    }
                }
            }
            "respondToNotificationPermission" -> {
                val webViewId = payload["webViewId"] as? String
                val requestId = payload["requestId"] as? String
                val permission = payload["permission"] as? String
                val webView = webViewId?.let { views[it] }
                if (webViewId == null || requestId == null ||
                    permission == null || webView == null
                ) {
                    reject(result, "invalidRequest", "Missing notification answer")
                } else if (pendingNotificationPermissions[requestId] != webViewId) {
                    reject(result, "invalidRequest", "Unknown notification request")
                } else {
                    webView.evaluateJavascript(
                        "window.__zuraffaNotificationPermission(" +
                            "${JSONObject.quote(requestId)}, " +
                            "${JSONObject.quote(permission)});",
                    ) { value ->
                        if (value == null) {
                            // The script threw: the request stays answerable
                            // and the decision is not recorded.
                            main.post {
                                reject(
                                    result, "unknown",
                                    "The page script failed",
                                )
                            }
                        } else {
                            pendingNotificationPermissions.remove(requestId)
                            notificationPermissions[webViewId] = permission
                            main.post { result.success(ok(null)) }
                        }
                    }
                }
            }
            "showNotification" -> {
                val webViewId = payload["webViewId"] as? String
                val notification =
                    payload["notification"] as? Map<*, *> ?: emptyMap<Any, Any>()
                val identifier = notification["id"] as? String
                val webView = webViewId?.let { views[it] }
                if (webViewId == null || identifier == null || webView == null) {
                    reject(result, "invalidRequest", "Missing notification")
                } else if (notificationPermissions[webViewId] != "granted") {
                    reject(
                        result, "notificationDenied",
                        "Notification permission is not granted",
                    )
                } else {
                    displayNotification(
                        webViewId,
                        identifier,
                        notification["title"] as? String ?: "",
                        notification["body"] as? String ?: "",
                        notification["dataJson"] as? String ?: "{}",
                    ) { error ->
                        if (error != null) {
                            reject(result, "unknown", error)
                        } else {
                            result.success(ok(null))
                        }
                    }
                }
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
                        reject(result, "invalidRequest", failure)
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
                    val file = synchronized(liveArchiveFiles) {
                        File.createTempFile("zuraffa-archive-", ".mht", directory)
                            .also { liveArchiveFiles.add(it.absolutePath) }
                    }
                    webView.saveWebArchive(file.absolutePath, false) { saved ->
                        main.post {
                            val bytes = saved
                                ?.let { runCatching { File(it).readBytes() }.getOrNull() }
                            synchronized(liveArchiveFiles) {
                                liveArchiveFiles.remove(file.absolutePath)
                                runCatching { file.delete() }
                            }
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
                        val file = synchronized(liveArchiveFiles) {
                            File.createTempFile(
                                "zuraffa-archive-", ".mht", context?.cacheDir ?: File("."))
                                .also { liveArchiveFiles.add(it.absolutePath) }
                        }
                        file.writeBytes(data)
                        // A second archive replaces the first: its file and
                        // file access must not outlive it.
                        finishArchive(webView, id)
                        archiveFiles[id] = file
                        // A file URL needs file access on API 30+; the view is
                        // the caller's own, and the archive is a private cache
                        // file it just asked to open. Every terminal path
                        // (loaded, failed, stopped, disposed) lowers it.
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
            val webView = ZuraffaWebView(ctx).apply {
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
                        if (passkeyViews.contains(id)) injectPasskeyShim(view, id)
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
                        if (passkeyViews.contains(id)) injectPasskeyShim(view, id)
                        // The injected stylesheet lives in the document, so
                        // it is gone after every navigation: re-apply it.
                        view?.let { applyBlockerStyles(it, id) }
                        // File access was raised only to open an archive:
                        // lower it and delete the archive once that document
                        // has loaded. A late callback for a replaced archive
                        // does not finish the newer one (url identity).
                        finishArchive(view, id, url)
                        emit(id, "loadStopped", mapOf("url" to url, "title" to view?.title))
                    }

                    override fun onReceivedError(
                        view: WebView?,
                        request: WebResourceRequest?,
                        error: WebResourceError?,
                    ) {
                        // A failed archive load never reaches onPageFinished.
                        if (request?.isForMainFrame == true) {
                            finishArchive(view, id, request?.url?.toString())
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
            webView.onContextMenuEntrySelected = { entryId ->
                emit(id, "contextMenuEntrySelected", mapOf("entryId" to entryId))
            }
            val creationApplied = buildList {
                if (settingsMap["javaScriptEnabled"] == true) add("javaScriptEnabled")
                if (settingsMap["domStorageEnabled"] == true) add("domStorageEnabled")
                if (settingsMap["bridgeEnabled"] == true) add("bridgeEnabled")
            }
            recordSettings(id, settingsMap, creationApplied, merge = false)
            if (settingsMap["bridgeEnabled"] == true) enableBridge(webView, id)
            installPasskeyShim(webView, id)
            webView.setOnDragListener { _, event -> handleDrop(id, event) }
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
                effectiveSettings.remove(id)
                settingsReports.remove(id)
                contextMenuEntries.remove(id)
                bridgeEnabled.remove(id)
                bridgeInterfaces.remove(id)
                bridgeNonces.remove(id)
                pullToRefresh.remove(id)
                finishArchive(webView, id)
                synchronized(contentBlockers) { contentBlockers.remove(id) }
                clearPendingRequests(id)
                reloadGenerations.remove(id)
                reloadCacheModes.remove(id)
                messageChannels.remove(id)
                findQueries.remove(id)
                findCounts.remove(id)
                findActive.remove(id)
                passkeyViews.remove(id)
                passkeyNonces.remove(id)
                notificationPermissions.remove(id)
                notificationPayloads.entries.removeAll { it.value["webViewId"] == id }
                pendingPasskeys.entries.removeAll { it.value == id }
                pendingNotificationPermissions.entries.removeAll { it.value == id }
                droppedFiles.remove(id)?.forEach { (path, _) ->
                    deleteDropCopy(path)
                }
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

    /**
     * Ends the archive load [url] belongs to: deletes its temporary file and
     * lowers the file access raised to open it. A terminal callback that
     * belongs to an archive a newer one already replaced does not finish the
     * newer one.
     */
    private fun finishArchive(view: WebView?, id: String, url: String? = null) {
        val file = archiveFiles[id]
        if (file != null && url != null && !isArchiveUrl(url, file)) return
        archiveFiles.remove(id)?.let { archived ->
            synchronized(liveArchiveFiles) {
                liveArchiveFiles.remove(archived.absolutePath)
                runCatching { archived.delete() }
            }
        }
        if (archiveFileAccess.remove(id)) {
            view?.settings?.allowFileAccess = false
        }
    }

    /** Whether [url] is the file URL [file] was opened under. */
    private fun isArchiveUrl(url: String, file: File): Boolean {
        val path = runCatching { Uri.parse(url).path }.getOrNull()
        return path != null && File(path).absolutePath == file.absolutePath
    }

    /**
     * Deletes archive files an earlier run left behind in the cache. The cache
     * directory is shared by every FlutterEngine in the process, so only files
     * no live host owns are swept.
     */
    fun sweepArchiveFiles() {
        val directory = context?.cacheDir ?: return
        val candidates = directory.listFiles { file ->
            file.name.startsWith("zuraffa-archive-") && file.name.endsWith(".mht")
        } ?: return
        synchronized(liveArchiveFiles) {
            for (file in candidates) {
                if (!liveArchiveFiles.contains(file.absolutePath)) {
                    runCatching { file.delete() }
                }
            }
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
            passkeyViews.clear()
            passkeyNonces.clear()
            pendingPasskeys.clear()
            pendingNotificationPermissions.clear()
            notificationPermissions.clear()
            notificationPayloads.clear()
            notificationRequestCodes.clear()
            droppedFiles.values.flatten().forEach { (path, _) ->
                deleteDropCopy(path)
            }
            droppedFiles.clear()
            notificationReceiver?.let { receiver ->
                try {
                    context?.unregisterReceiver(receiver)
                } catch (error: IllegalArgumentException) {
                    // Already unregistered: nothing to release.
                }
            }
            notificationReceiver = null
            localhostServer?.stop()
            localhostServer = null
            for (id in archiveFiles.keys.toList()) finishArchive(null, id)
            archiveFileAccess.clear()
            sweepArchiveFiles()
        }
    }

    // ---------------------------------------------------------------------
    // Passkeys, web notifications and dropped files (specs 011/012)
    // ---------------------------------------------------------------------

    /** One page-to-host message from the passkey/notification shim. */
    private inner class PasskeyEndpoint(private val id: String) {
        @JavascriptInterface
        fun postMessage(message: String) {
            main.post { onPasskeyMessage(id, message) }
        }
    }

    /** Installs the passkey/notification shim and its JS interface once. */
    private fun installPasskeyShim(webView: WebView, id: String) {
        if (!passkeyViews.add(id)) return
        webView.addJavascriptInterface(
            PasskeyEndpoint(id), PASSKEY_INTERFACE_NAME)
        passkeyNonces[id] = java.util.UUID.randomUUID().toString()
        injectPasskeyShim(webView, id)
    }

    /** (Re-)injects the shim into the current document. */
    private fun injectPasskeyShim(webView: WebView?, id: String) {
        val nonce = passkeyNonces[id] ?: return
        webView?.evaluateJavascript(
            "window.__zuraffaPasskeyNonce = ${JSONObject.quote(nonce)};\n" +
                passkeyShim.replace("__NONCE__", nonce),
            null,
        )
    }

    /** Dispatches one shim message: a ceremony, a permission ask or a show. */
    private fun onPasskeyMessage(id: String, raw: String) {
        val webView = views[id] ?: return
        if (raw.length > MAX_BRIDGE_MESSAGE_CHARS) return
        val body = try {
            JSONObject(raw)
        } catch (error: JSONException) {
            return
        }
        if (body.optString("nonce") != passkeyNonces[id]) return
        val requestId = body.optString("requestId")
        when (body.optString("kind")) {
            "passkey" -> {
                fun reject(reason: String) {
                    if (requestId.isEmpty()) return
                    webView.evaluateJavascript(
                        "window.__zuraffaPasskeyReject(" +
                            "${JSONObject.quote(requestId)}, 'invalidRequest', " +
                            "${JSONObject.quote(reason)});",
                        null,
                    )
                }
                val ceremony = body.optString("ceremony")
                val relyingParty = body.optString("relyingParty")
                val challenge = body.optString("challenge")
                val optionsJson = body.optString("optionsJson")
                val options = try {
                    JSONTokener(optionsJson).nextValue()
                } catch (error: JSONException) {
                    null
                }
                if (requestId.isEmpty() ||
                    (ceremony != "create" && ceremony != "get") ||
                    relyingParty.isEmpty() || challenge.isEmpty() ||
                    options !is JSONObject
                ) {
                    reject("The passkey request is malformed")
                    return
                }
                pendingPasskeys[requestId] = id
                emit(id, "passkeyRequested", mapOf(
                    "requestId" to requestId,
                    "kind" to ceremony,
                    "relyingParty" to relyingParty,
                    "challenge" to challenge,
                    "userJson" to body.opt("userJson"),
                    "optionsJson" to optionsJson,
                ))
            }
            "permission" -> {
                // A decision already made this session is answered without
                // the app (SC-003).
                val decided = notificationPermissions[id]
                if (decided != null) {
                    webView.evaluateJavascript(
                        "window.__zuraffaNotificationPermission(" +
                            "${JSONObject.quote(requestId)}, " +
                            "${JSONObject.quote(decided)});",
                        null,
                    )
                } else {
                    pendingNotificationPermissions[requestId] = id
                    emit(id, "notificationPermissionRequested", mapOf(
                        "requestId" to requestId))
                }
            }
            "show" -> {
                if (notificationPermissions[id] != "granted") {
                    webView.evaluateJavascript(
                        "window.__zuraffaNotificationRejected(" +
                            "${JSONObject.quote(requestId)}, 'Permission denied');",
                        null,
                    )
                } else {
                    displayNotification(
                        id, requestId,
                        body.optString("title"),
                        body.optString("body"),
                        body.optString("dataJson", "null"),
                    ) { error ->
                        val script = if (error != null) {
                            "window.__zuraffaNotificationRejected(" +
                                "${JSONObject.quote(requestId)}, " +
                                "${JSONObject.quote(error)});"
                        } else {
                            "window.__zuraffaNotificationShown(" +
                                "${JSONObject.quote(requestId)});"
                        }
                        webView.evaluateJavascript(script, null)
                    }
                }
            }
        }
    }

    /** Shows one notification, reporting the failure, if any, on the main thread. */
    private fun displayNotification(
        viewId: String,
        identifier: String,
        title: String,
        body: String,
        dataJson: String,
        completion: (String?) -> Unit,
    ) {
        val ctx = context
        if (ctx == null) {
            completion("No Android context")
            return
        }
        val manager = ctx.getSystemService(
            Context.NOTIFICATION_SERVICE) as? NotificationManager
        if (manager == null) {
            completion("No notification manager")
            return
        }
        if (!manager.areNotificationsEnabled()) {
            completion("Notifications are not authorized")
            return
        }
        val channelId = NOTIFICATION_CHANNEL_ID
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            manager.createNotificationChannel(
                NotificationChannel(
                    channelId, "Web notifications",
                    NotificationManager.IMPORTANCE_DEFAULT,
                ))
        }
        ensureNotificationReceiver()
        val click = Intent(NOTIFICATION_CLICK_ACTION)
            .setPackage(ctx.packageName)
            .putExtra("notificationId", identifier)
            .putExtra("webViewId", viewId)
            .putExtra("title", title)
            .putExtra("body", body)
            .putExtra("dataJson", dataJson)
        // `hashCode()` can collide, and FLAG_UPDATE_CURRENT would then let two
        // notifications rewrite each other's PendingIntent: give every
        // identifier its own stable code instead. The click is delivered
        // in-process only — the receiver is registered while the engine is
        // attached, so a tap after process death starts the app with no
        // payload; the extras are what a manifest-declared receiver would read.
        val requestCode = notificationRequestCodes.getOrPut(identifier) {
            nextNotificationRequestCode++
        }
        val pending = PendingIntent.getBroadcast(
            ctx, requestCode, click,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        @Suppress("DEPRECATION")
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(ctx, channelId)
        } else {
            Notification.Builder(ctx)
        }
        builder
            .setContentTitle(title)
            .setContentText(body)
            .setSmallIcon(android.R.drawable.ic_dialog_info)
            .setContentIntent(pending)
            .setAutoCancel(true)
        try {
            manager.notify(requestCode, builder.build())
            notificationPayloads[identifier] = mapOf(
                "webViewId" to viewId,
                "title" to title,
                "body" to body,
                "dataJson" to dataJson,
            )
            completion(null)
        } catch (error: Exception) {
            completion(error.message ?: "The notification could not be shown")
        }
    }

    /** Registers the click receiver once while the engine is attached. */
    private fun ensureNotificationReceiver() {
        if (notificationReceiver != null) return
        val ctx = context ?: return
        val receiver = object : BroadcastReceiver() {
            override fun onReceive(receiverContext: Context?, intent: Intent?) {
                val data = intent ?: return
                val identifier =
                    data.getStringExtra("notificationId") ?: return
                notificationRequestCodes.remove(identifier)
                // The extras outlive this plugin instance; the payload map is
                // the fast path while the same instance still holds it.
                val payload = notificationPayloads.remove(identifier)
                    ?: run {
                        val viewId =
                            data.getStringExtra("webViewId") ?: return
                        mapOf(
                            "webViewId" to viewId,
                            "title" to (data.getStringExtra("title") ?: ""),
                            "body" to (data.getStringExtra("body") ?: ""),
                            "dataJson" to
                                (data.getStringExtra("dataJson") ?: "null"),
                        )
                    }
                val viewId = payload["webViewId"] ?: return
                emit(viewId, "notificationClicked", mapOf(
                    "notificationId" to identifier,
                    "title" to payload["title"],
                    "body" to payload["body"],
                    "dataJson" to payload["dataJson"],
                ))
                views[viewId]?.evaluateJavascript(
                    "window.__zuraffaNotificationClick && " +
                        "window.__zuraffaNotificationClick(" +
                        "${JSONObject.quote(identifier)});",
                    null,
                )
            }
        }
        val filter = IntentFilter(NOTIFICATION_CLICK_ACTION)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ctx.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED)
        } else {
            ctx.registerReceiver(receiver, filter)
        }
        notificationReceiver = receiver
    }

    /** Buffers files dropped on a view for `takeDroppedFiles`. */
    private fun handleDrop(id: String, event: DragEvent): Boolean {
        when (event.action) {
            // The framework only keeps delivering a drag gesture to a view
            // that consumed its start: a declined start means no ACTION_DROP
            // ever arrives.
            DragEvent.ACTION_DRAG_STARTED,
            DragEvent.ACTION_DRAG_ENTERED ->
                return event.clipData?.let { it.itemCount > 0 } == true
            DragEvent.ACTION_DROP -> Unit
            else -> return false
        }
        val clip = event.clipData ?: return false
        val ctx = context ?: return false
        var accepted = false
        for (index in 0 until clip.itemCount) {
            val item = clip.getItemAt(index) ?: continue
            val uri = item.uri ?: continue
            val mime = ctx.contentResolver.getType(uri) ?: ""
            val path = when (uri.scheme) {
                "file" -> uri.path
                else -> {
                    // A content URI is not a path: keep a private copy so the
                    // app receives a real file it can read after the drop.
                    val target = File(
                        File(ctx.cacheDir, "zuraffa_drops"),
                        "${java.util.UUID.randomUUID()}-" +
                            (item.text ?: "dropped"),
                    )
                    target.parentFile?.mkdirs()
                    try {
                        ctx.contentResolver.openInputStream(uri)?.use { input ->
                            target.outputStream().use { output ->
                                input.copyTo(output)
                            }
                        }
                    } catch (error: Exception) {
                        // The path below reports the failed copy as missing.
                    }
                    target.takeIf { it.exists() }?.absolutePath
                }
            }
            if (path != null) {
                droppedFiles.getOrPut(id) { mutableListOf() }.add(path to mime)
                accepted = true
            }
        }
        return accepted
    }

    /** Deletes a private dropped-file copy; an original path is never touched. */
    private fun deleteDropCopy(path: String) {
        val root = context?.let { File(it.cacheDir, "zuraffa_drops") } ?: return
        val file = File(path)
        if (file.parentFile?.absolutePath == root.absolutePath) file.delete()
    }

    private fun ok(value: Any?): Map<String, Any?> = mapOf("ok" to true, "value" to value)

    private fun emptySettingsReport(platform: String): Map<String, Any?> = mapOf(
        "platform" to platform,
        "applied" to emptyList<String>(),
        "unsupported" to emptyList<String>(),
        "ignored" to emptyList<String>(),
        "conflicts" to emptyList<String>(),
        "effectiveJson" to "{}",
    )

    /**
     * Records the settings a view has in effect and the report of this apply.
     *
     * [applied] is what the host actually honored: a requested field the
     * platform cannot honor is reported instead of silently pretending.
     */
    private fun recordSettings(
        id: String,
        requested: Map<String, Any?>,
        applied: List<String>,
        ignored: List<String> = emptyList(),
        merge: Boolean,
    ) {
        val effective = if (merge) {
            effectiveSettings[id].orEmpty().toMutableMap()
        } else {
            mutableMapOf()
        }
        applied.forEach { key -> requested[key]?.let { effective[key] = it } }
        effectiveSettings[id] = effective
        settingsReports[id] = mapOf(
            "platform" to "android",
            "applied" to applied.toSortedSet().toList(),
            "unsupported" to requested.keys.sorted()
                .filter { it !in applied && it !in ignored },
            "ignored" to ignored.sorted(),
            "conflicts" to emptyList<String>(),
            "effectiveJson" to JSONObject(effective).toString(),
        )
    }

    private fun reject(result: MethodChannel.Result, code: String, message: String) {
        result.success(mapOf("ok" to false, "code" to code, "message" to message))
    }

    /**
     * Decodes a headers JSON object, or null when it is not a string map.
     *
     * An absent or empty value means no headers.
     */
    private fun parseHeaders(raw: String?): Map<String, String>? {
        if (raw.isNullOrBlank()) return emptyMap()
        val decoded = try {
            JSONObject(raw)
        } catch (error: JSONException) {
            return null
        }
        val headers = mutableMapOf<String, String>()
        val keys = decoded.keys()
        while (keys.hasNext()) {
            val name = keys.next()
            val value = decoded.opt(name)
            if (value !is String) return null
            headers[name] = value
        }
        return headers
    }

    private companion object {
        const val BRIDGE_INTERFACE_NAME = "zuraffaWebviewNative"
        const val MAX_BRIDGE_PAYLOAD_BYTES = 1024 * 1024

        /**
         * Absolute paths of archive temp files a live host in this process
         * owns. The app cache directory is shared by every FlutterEngine, so
         * a sweep may only delete files no engine owns. Guarded by
         * `synchronized(liveArchiveFiles)`.
         */
        val liveArchiveFiles = mutableSetOf<String>()

        /** Raw message bound checked before parsing: the payload cap plus envelope headroom. */
        const val MAX_BRIDGE_MESSAGE_CHARS = MAX_BRIDGE_PAYLOAD_BYTES + 64 * 1024

        const val PASSKEY_INTERFACE_NAME = "zuraffaPasskeyNative"
        const val NOTIFICATION_CHANNEL_ID = "zuraffa_webview"
        const val NOTIFICATION_CLICK_ACTION = "dev.zuraffa.webview.NOTIFICATION_CLICKED"

        /** The passkey and notification page shim (specs 011/012). */
        val passkeyShim = """
  (function () {
    if (window.__zuraffaPasskeyBridge) return;
    window.__zuraffaPasskeyBridge = true;

    var passkeys = {};
    var permissionRequests = {};
    var shownNotifications = {};
    var notificationObjects = {};
    var sessionPermission = 'default';

    function newId(prefix) {
      return prefix + '-' + Math.random().toString(36).slice(2) + '-' + Date.now();
    }

    function toBase64(buffer) {
      var bytes = new Uint8Array(buffer);
      var binary = '';
      for (var i = 0; i < bytes.length; i++) {
        binary += String.fromCharCode(bytes[i]);
      }
      return btoa(binary).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+${'$'}/, '');
    }

    function fromBase64(value) {
      var padded = String(value || '').replace(/-/g, '+').replace(/_/g, '/');
      while (padded.length % 4) padded += '=';
      var binary = atob(padded);
      var bytes = new Uint8Array(binary.length);
      for (var i = 0; i < binary.length; i++) {
        bytes[i] = binary.charCodeAt(i);
      }
      return bytes.buffer;
    }

    function encode(value) {
      if (value === null || value === undefined) return value;
      if (value instanceof ArrayBuffer) return { __buffer: toBase64(value) };
      if (ArrayBuffer.isView(value)) {
        return {
          __buffer: toBase64(
            value.buffer.slice(value.byteOffset, value.byteOffset + value.byteLength))
        };
      }
      if (Array.isArray(value)) return value.map(encode);
      if (typeof value === 'object') {
        var out = {};
        Object.keys(value).forEach(function (key) { out[key] = encode(value[key]); });
        return out;
      }
      return value;
    }

    function send(message) {
      message.nonce = window.__zuraffaPasskeyNonce || '__NONCE__';
      window.zuraffaPasskeyNative.postMessage(JSON.stringify(message));
    }

    function post(message) {
      send(message);
    }

    function postNotification(message) {
      send(message);
    }

    function ceremony(kind) {
      return function (options) {
        return new Promise(function (resolve, reject) {
          var publicKey = options && options.publicKey;
          try {
            if (!publicKey || typeof publicKey !== 'object') {
              throw new TypeError('The options are malformed');
            }
            if (!publicKey.challenge) throw new TypeError('The challenge is missing');
            if (kind === 'create' && (!publicKey.rp || !publicKey.user)) {
              throw new TypeError('The relying party or user is missing');
            }
          } catch (error) {
            reject(error);
            return;
          }
          var requestId = newId('pk');
          passkeys[requestId] = { resolve: resolve, reject: reject };
          var relyingParty =
            (publicKey.rp && publicKey.rp.id) || publicKey.rpId ||
            window.location.hostname;
          var user = kind === 'create' ? publicKey.user : null;
          post({
            kind: 'passkey',
            ceremony: kind,
            requestId: requestId,
            relyingParty: relyingParty,
            challenge: toBase64(publicKey.challenge),
            userJson: user ? JSON.stringify(encode(user)) : null,
            optionsJson: JSON.stringify(encode(publicKey))
          });
        });
      };
    }

    if (navigator.credentials) {
      var originalCreate = navigator.credentials.create
        ? navigator.credentials.create.bind(navigator.credentials) : null;
      var originalGet = navigator.credentials.get
        ? navigator.credentials.get.bind(navigator.credentials) : null;
      var createCeremony = ceremony('create');
      var getCeremony = ceremony('get');
      navigator.credentials.create = function (options) {
        if (options && options.publicKey) return createCeremony(options);
        return originalCreate
          ? originalCreate(options)
          : Promise.reject(new TypeError('Unsupported credential type'));
      };
      navigator.credentials.get = function (options) {
        if (options && options.publicKey) return getCeremony(options);
        return originalGet
          ? originalGet(options)
          : Promise.reject(new TypeError('Unsupported credential type'));
      };
    }

    window.__zuraffaPasskeyResolve = function (requestId, credentialJson) {
      var entry = passkeys[requestId];
      if (!entry) return;
      delete passkeys[requestId];
      try {
        var raw =
          typeof credentialJson === 'string'
            ? JSON.parse(credentialJson) : credentialJson;
        var response = raw.response || {};
        var credential = {
          id: raw.id || '',
          rawId: fromBase64(raw.rawId || raw.id || ''),
          type: raw.type || 'public-key',
          authenticatorAttachment: raw.authenticatorAttachment || 'platform',
          getClientExtensionResults: function () { return {}; }
        };
        if (response.attestationObject) {
          credential.response = {
            clientDataJSON: fromBase64(response.clientDataJSON || ''),
            attestationObject: fromBase64(response.attestationObject || ''),
            transports: response.transports || [],
            getTransports: function () { return response.transports || []; },
            getPublicKey: function () { return null; },
            getPublicKeyAlgorithm: function () {
              return response.publicKeyAlgorithm || -7;
            },
            getAuthenticatorData: function () {
              return fromBase64(response.authenticatorData || '');
            }
          };
        } else {
          credential.response = {
            clientDataJSON: fromBase64(response.clientDataJSON || ''),
            authenticatorData: fromBase64(response.authenticatorData || ''),
            signature: fromBase64(response.signature || ''),
            userHandle: response.userHandle
              ? fromBase64(response.userHandle) : null
          };
        }
        entry.resolve(credential);
      } catch (error) {
        entry.reject(error);
      }
    };

    window.__zuraffaPasskeyReject = function (requestId, code, message) {
      var entry = passkeys[requestId];
      if (!entry) return;
      delete passkeys[requestId];
      var name = code === 'cancelled' ? 'AbortError' : 'NotAllowedError';
      entry.reject(
        new DOMException(message || code || 'The passkey ceremony failed', name));
    };

    window.__zuraffaSeedNotificationPermission = function (status) {
      sessionPermission = status || 'default';
      if (window.Notification) window.Notification.permission = sessionPermission;
    };

    window.__zuraffaNotificationPermission = function (requestId, status) {
      var entry = permissionRequests[requestId];
      if (!entry) return;
      delete permissionRequests[requestId];
      sessionPermission = status;
      if (window.Notification) window.Notification.permission = status;
      if (typeof entry.callback === 'function') {
        try { entry.callback(status); } catch (error) {}
      }
      entry.resolve(status);
    };

    window.__zuraffaNotificationShown = function (requestId) {
      var entry = shownNotifications[requestId];
      if (!entry) return;
      delete shownNotifications[requestId];
      entry.resolve();
    };

    window.__zuraffaNotificationRejected = function (requestId, message) {
      var entry = shownNotifications[requestId];
      if (!entry) return;
      delete shownNotifications[requestId];
      delete notificationObjects[requestId];
      entry.reject(new TypeError(message || 'Permission denied'));
    };

    window.__zuraffaNotificationClick = function (notificationId) {
      var target = notificationObjects[notificationId];
      delete notificationObjects[notificationId];
      if (target) target.dispatchEvent('click');
    };

    if (window.Notification) {
      function ZuraffaNotification(title, options) {
        options = options || {};
        var self = this;
        var requestId = newId('nt');
        self.__id = requestId;
        self.__listeners = {};
        self.title = String(title);
        self.body = options.body || '';
        self.data = options.data;
        self.tag = options.tag || '';
        self.onclick = null;
        self.onclose = null;
        self.onerror = null;
        self.onshow = null;
        notificationObjects[requestId] = self;
        shownNotifications[requestId] = {
          resolve: function () { self.dispatchEvent('show'); },
          reject: function (error) { self.dispatchEvent('error'); }
        };
        postNotification({
          kind: 'show',
          requestId: requestId,
          title: self.title,
          body: self.body,
          dataJson: JSON.stringify(options.data === undefined ? null : options.data)
        });
      }
      ZuraffaNotification.prototype.close = function () {
        delete notificationObjects[this.__id];
        delete shownNotifications[this.__id];
      };
      ZuraffaNotification.prototype.addEventListener = function (type, listener) {
        (this.__listeners[type] || (this.__listeners[type] = [])).push(listener);
      };
      ZuraffaNotification.prototype.removeEventListener = function (type, listener) {
        this.__listeners[type] = (this.__listeners[type] || []).filter(
          function (item) { return item !== listener; });
      };
      ZuraffaNotification.prototype.dispatchEvent = function (type) {
        var event = { type: type, target: this };
        this.__listeners = this.__listeners || {};
        (this.__listeners[type] || []).forEach(function (listener) {
          try { listener.call(this, event); } catch (error) {}
        }, this);
        var handler = this['on' + type];
        if (typeof handler === 'function') {
          try { handler.call(this, event); } catch (error) {}
        }
        return true;
      };
      ZuraffaNotification.requestPermission = function (callback) {
        return new Promise(function (resolve, reject) {
          var requestId = newId('perm');
          permissionRequests[requestId] = {
            resolve: resolve, reject: reject, callback: callback
          };
          postNotification({ kind: 'permission', requestId: requestId });
        });
      };
      ZuraffaNotification.permission = sessionPermission;
      if (window.Notification.maxActions) {
        ZuraffaNotification.maxActions = window.Notification.maxActions;
      }
      window.Notification = ZuraffaNotification;
    }
  })();
"""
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
    private var executor: ExecutorService? = null
    var port: Int = port
        private set

    fun start() {
        val socket = ServerSocket()
        socket.reuseAddress = true
        socket.bind(
            java.net.InetSocketAddress(InetAddress.getByName("127.0.0.1"), port), 50)
        serverSocket = socket
        this.port = socket.localPort
        // A bounded pool: the queue is capped and a rejected connection is
        // closed at once, so a peer flood cannot grow the process, and
        // stop() closes every queued socket it discards.
        val pool = ThreadPoolExecutor(
            WORKER_THREADS, WORKER_THREADS, 0L, TimeUnit.MILLISECONDS,
            ArrayBlockingQueue<Runnable>(QUEUE_CAPACITY),
            { runnable -> Thread(runnable, "zuraffa-localhost-worker").apply { isDaemon = true } },
            RejectedExecutionHandler { runnable, _ -> closeConnection(runnable) })
        executor = pool
        worker = Thread({
            while (true) {
                val connection = try {
                    socket.accept()
                } catch (_: Throwable) {
                    break
                }
                try {
                    pool.execute(ServeConnection(connection, ::serve))
                } catch (_: Throwable) {
                    try {
                        connection.close()
                    } catch (_: Throwable) {
                        // The pool is shutting down; the socket is already gone.
                    }
                    break
                }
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
        val queued = executor?.shutdownNow()
        // shutdownNow() discards queued runnables without running them, so
        // their connection.use block never closes the sockets: close them here.
        queued?.forEach { closeConnection(it) }
        executor = null
    }

    /** Closes the socket of a task the pool refused or discarded. */
    private fun closeConnection(runnable: Runnable) {
        val connection = (runnable as? ServeConnection)?.connection ?: return
        try {
            connection.close()
        } catch (_: Throwable) {
            // Already closed by the worker that owned it.
        }
    }

    private fun serve(connection: Socket) {
        connection.use { socket ->
            try {
                // A silent peer is dropped instead of holding its worker.
                socket.soTimeout = SOCKET_TIMEOUT_MS
                val requestLine = readLine(socket.getInputStream()) ?: return
                val parts = requestLine.split(" ")
                val method = parts.getOrNull(0) ?: ""
                if (method != "GET" && method != "HEAD") {
                    respond(
                        socket, "HTTP/1.1 405 Method Not Allowed", "text/plain",
                        "Method Not Allowed".toByteArray(),
                        extra = "Allow: GET, HEAD\r\n")
                    return
                }
                val headOnly = method == "HEAD"
                val target = parts.getOrNull(1) ?: "/"
                val rawTarget = target.substringBefore("?").trimStart('/')
                if (Regex("%(?![0-9a-fA-F]{2})").containsMatchIn(rawTarget)) {
                    respond(
                        socket, "HTTP/1.1 400 Bad Request", "text/plain",
                        "Bad Request".toByteArray(), headOnly = headOnly)
                    return
                }
                val relative = Uri.decode(rawTarget)
                // Containment: both paths are canonical before the prefix
                // check, so neither `..` segments nor symlinks escape root.
                val base = root.canonicalFile
                val file = File(base, relative).canonicalFile
                val inside =
                    file == base || file.path.startsWith(base.path + File.separator)
                when {
                    !inside -> respond(
                        socket, "HTTP/1.1 403 Forbidden", "text/plain",
                        "Forbidden".toByteArray(), headOnly = headOnly)
                    file.isFile -> respondFile(socket, file, headOnly)
                    else -> respond(
                        socket, "HTTP/1.1 404 Not Found", "text/plain",
                        "Not Found".toByteArray(), headOnly = headOnly)
                }
            } catch (_: Throwable) {
                // One broken connection never stops the listener.
            }
        }
    }

    private fun respondFile(socket: Socket, file: File, headOnly: Boolean) {
        val output = socket.getOutputStream()
        val header =
            "HTTP/1.1 200 OK\r\nContent-Type: ${contentType(file.extension)}\r\n" +
                "Content-Length: ${file.length()}\r\nConnection: close\r\n\r\n"
        output.write(header.toByteArray())
        if (!headOnly) {
            // Streamed, never read whole: a huge file is not a heap bomb.
            file.inputStream().use { input -> input.copyTo(output) }
        }
        output.flush()
    }

    private fun respond(
        socket: Socket,
        status: String,
        type: String,
        body: ByteArray,
        extra: String = "",
        headOnly: Boolean = false
    ) {
        val output = socket.getOutputStream()
        val header =
            "$status\r\nContent-Type: $type\r\n$extra" +
                "Content-Length: ${body.size}\r\nConnection: close\r\n\r\n"
        output.write(header.toByteArray())
        if (!headOnly) output.write(body)
        output.flush()
    }

    private fun readLine(input: java.io.InputStream): String? {
        val line = StringBuilder()
        while (true) {
            val byte = input.read()
            if (byte == -1) return if (line.isEmpty()) null else line.toString()
            if (byte == '\n'.code) return line.toString().trimEnd('\r')
            line.append(byte.toChar())
            if (line.length > MAX_REQUEST_LINE) {
                throw java.io.IOException(
                    "request line exceeds $MAX_REQUEST_LINE bytes")
            }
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

    /** One accepted connection as a pool task, so a rejection or a
     *  shutdown can still find and close its socket. */
    private class ServeConnection(
        val connection: Socket,
        private val handler: (Socket) -> Unit,
    ) : Runnable {
        override fun run() = handler(connection)
    }

    companion object {
        private const val MAX_REQUEST_LINE = 16 * 1024
        private const val SOCKET_TIMEOUT_MS = 10_000
        private const val WORKER_THREADS = 4
        private const val QUEUE_CAPACITY = 32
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

/**
 * A [WebView] whose context menu carries the app-defined entries: they are
 * appended to the system action mode and their selection is reported back.
 */
private class ZuraffaWebView(context: Context) : WebView(context) {
    var contextMenuEntries: List<Pair<String, String>> = emptyList()
    var onContextMenuEntrySelected: ((String) -> Unit)? = null

    private val customEntryIds = mutableMapOf<Int, String>()

    override fun startActionMode(
        callback: ActionMode.Callback?,
        type: Int,
    ): ActionMode? {
        if (callback == null) return super.startActionMode(null, type)
        val wrapped = object : ActionMode.Callback {
            override fun onCreateActionMode(mode: ActionMode, menu: Menu): Boolean {
                val created = callback.onCreateActionMode(mode, menu)
                customEntryIds.clear()
                contextMenuEntries.forEachIndexed { index, entry ->
                    val itemId = 100_000 + index
                    customEntryIds[itemId] = entry.first
                    menu.add(Menu.NONE, itemId, Menu.CATEGORY_SECONDARY, entry.second)
                }
                return created
            }

            override fun onPrepareActionMode(mode: ActionMode, menu: Menu): Boolean =
                callback.onPrepareActionMode(mode, menu)

            override fun onActionItemClicked(mode: ActionMode, item: MenuItem): Boolean {
                val entryId = customEntryIds[item.itemId]
                if (entryId != null) {
                    onContextMenuEntrySelected?.invoke(entryId)
                    mode.finish()
                    return true
                }
                return callback.onActionItemClicked(mode, item)
            }

            override fun onDestroyActionMode(mode: ActionMode) {
                customEntryIds.clear()
                callback.onDestroyActionMode(mode)
            }
        }
        return super.startActionMode(wrapped, type)
    }
}
