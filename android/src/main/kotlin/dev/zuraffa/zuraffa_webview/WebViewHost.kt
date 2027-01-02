package dev.zuraffa.zuraffa_webview

import android.content.BroadcastReceiver
import android.content.Context
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.webkit.HttpAuthHandler
import android.webkit.PermissionRequest
import android.webkit.ValueCallback
import android.webkit.WebView
import androidx.webkit.ScriptHandler
import io.flutter.plugin.common.MethodChannel
import java.io.File
import org.json.JSONException
import org.json.JSONObject

/** Owns the live headless [WebView] instances of the Android adapter. */
internal class WebViewHost {
    var channel: MethodChannel? = null
    var context: Context? = null

    internal val main = Handler(Looper.getMainLooper())
    internal val views = mutableMapOf<String, WebView>()
    /** What each view has in effect and the report of its last apply. */
    internal val effectiveSettings = mutableMapOf<String, Map<String, Any?>>()
    internal val settingsReports = mutableMapOf<String, Map<String, Any?>>()
    /** The app-defined context-menu entries of each view. */
    internal val contextMenuEntries = mutableMapOf<String, List<Pair<String, String>>>()
    internal val progressById = mutableMapOf<String, Double>()
    internal val userScripts = mutableMapOf<String, MutableMap<String, Pair<String, String>>>()
    /** Document-start script handlers returned by WebViewCompat, per view. */
    internal val documentStartHandlers =
        mutableMapOf<String, MutableMap<String, ScriptHandler>>()
    internal val bridgeEnabled = mutableSetOf<String>()
    /** Views whose main-frame navigations are held for the app. */
    internal val navigationPolicyViews = mutableSetOf<String>()
    /** The URL the app allowed per view, released once without asking again. */
    internal val allowedNavigations = mutableMapOf<String, String>()
    internal val bridgeInterfaces = mutableSetOf<String>()
    internal val bridgeNonces = mutableMapOf<String, String>()
    /** Views carrying the evaluation result endpoint. */
    internal val evaluationInterfaces = mutableSetOf<String>()
    /** Evaluations waiting for the page promise: id -> owner and result. */
    internal val pendingEvaluations = mutableMapOf<String, PendingEvaluation>()
    internal var nextId = 0
    internal var nextRequestId = 0
    /** Views carrying the passkey/notification page shim. */
    internal val passkeyViews = mutableSetOf<String>()
    /** The passkey shim nonce of each view. */
    internal val passkeyNonces = mutableMapOf<String, String>()
    /** Passkey ceremonies waiting for the app's answer: request id -> view. */
    internal val pendingPasskeys = mutableMapOf<String, String>()
    /** Notification permission requests waiting for the app: id -> view. */
    internal val pendingNotificationPermissions = mutableMapOf<String, String>()
    /** The session permission decision of a view. */
    internal val notificationPermissions = mutableMapOf<String, String>()
    /** Displayed notifications by identifier, for the click payload. */
    internal val notificationPayloads = mutableMapOf<String, Map<String, String>>()
    /** The stable, unique PendingIntent request code of each notification. */
    internal val notificationRequestCodes = mutableMapOf<String, Int>()
    internal var nextNotificationRequestCode = 1
    /** Files dropped on each view, drained by `takeDroppedFiles`. */
    internal val droppedFiles = mutableMapOf<String, MutableList<Pair<String, String>>>()
    /** Receives notification clicks while the engine is attached. */
    internal var notificationReceiver: BroadcastReceiver? = null

    /** The proxy configuration last applied through the process-wide API. */
    internal var proxySettings: Map<String, Any?> = emptyMap()
    /** Stored auth credentials keyed `realm@host`. */
    internal val credentialStore = mutableMapOf<String, Map<String, String>>()
    /** Whether the persisted credentials were loaded into [credentialStore]. */
    internal var credentialsLoaded = false
    /** The localhost static-file server, while one is running. */
    internal var localhostServer: LocalhostServer? = null
    /** The categories the tracing controller filters on. */
    internal var tracingCategories: List<String> = emptyList()
    /** Where tracing writes, or null for the app cache. */
    internal var tracingDestination: String? = null
    internal var tracingActive = false
    /** Views whose file access was raised to open a web archive. */
    internal val archiveFileAccess = mutableSetOf<String>()
    /** The temporary archive file of each view, deleted when its load ends. */
    internal val archiveFiles = mutableMapOf<String, File>()


    /** JavaScript dialogs waiting for the app, by request id. */
    internal val pendingDialogs = mutableMapOf<String, PendingDialog>()
    /** Media-capture permission requests waiting for the app. */
    internal val pendingPermissions = mutableMapOf<String, PermissionRequest>()
    /** New-window requests waiting for the app. */
    internal val pendingWindows = mutableMapOf<String, PendingWindow>()
    /** File choosers waiting for the app. */
    internal val pendingFileChoosers = mutableMapOf<String, ValueCallback<Array<Uri>>>()
    /** HTTP authentication handlers waiting for the app. */
    internal val pendingAuth = mutableMapOf<String, HttpAuthHandler>()
    /** Main-frame navigation decisions waiting for the app. */
    internal val pendingNavigations = mutableMapOf<String, PendingNavigation>()
    /** SSL errors waiting for the app's answer. */
    internal val pendingSslErrors = mutableMapOf<String, PendingSslError>()
    /** Client-certificate requests waiting for the app. */
    internal val pendingClientCerts = mutableMapOf<String, PendingClientCert>()
    /** Safe Browsing hits waiting for the app. */
    internal val pendingSafeBrowsing = mutableMapOf<String, PendingSafeBrowsing>()
    /** Downloads waiting for the app's allow/destination answer. */
    internal val pendingDownloads = mutableMapOf<String, DownloadRequest>()
    /** Views whose JS pull-to-refresh shim is enabled. */
    internal val pullToRefresh = mutableSetOf<String>()
    /** Content blocker rules installed per view. */
    internal val contentBlockers = mutableMapOf<String, MutableList<BlockerRule>>()
    /** The view each pending request belongs to, so dispose can clear them. */
    internal val pendingOwners = mutableMapOf<String, String>()
    /** The latest origin reload generation per view. */
    internal val reloadGenerations = mutableMapOf<String, Int>()
    /** The cache mode to restore after an origin reload, per view. */
    internal val reloadCacheModes =
        mutableMapOf<String, Int>()
    /** Live web-message channels by view. */
    internal val messageChannels = mutableMapOf<String, MutableSet<String>>()
    internal var nextChannelId = 0
    /** The find query of each view, and the last counts the listener reported. */
    internal val findQueries = mutableMapOf<String, String>()
    internal val findCounts = mutableMapOf<String, Int>()
    internal val findActive = mutableMapOf<String, Int>()
    /** The find call waiting for the WebView find listener, by view. */
    internal val pendingFinds = mutableMapOf<String, PendingFind>()
    internal var findToken = 0

    fun handle(op: String, payload: Map<String, Any?>, result: MethodChannel.Result) {
        if (handleHostOp(op, payload, result)) return
        if (handleNavigationOp(op, payload, result)) return
        if (handleClientOp(op, payload, result)) return
        if (handleStorageOp(op, payload, result)) return
        if (handleBridgeOp(op, payload, result)) return
        if (handlePasskeyOp(op, payload, result)) return
        if (handlePrintOp(op, payload, result)) return
        if (handlePlatformOp(op, payload, result)) return
        reject(result, "unsupported", "The Android host does not support $op")
    }

    /** Registers a pending request and the view that has to answer it. */
    internal fun <T> putPending(
        requests: MutableMap<String, T>,
        requestId: String,
        viewId: String,
        request: T,
    ) {
        requests[requestId] = request
        pendingOwners[requestId] = viewId
    }

    /** Takes a pending request back, dropping its view ownership too. */
    internal fun <T> takePending(
        requests: MutableMap<String, T>,
        requestId: String,
    ): T? {
        pendingOwners.remove(requestId)
        return requests.remove(requestId)
    }

    /** Drops every pending request that belongs to [id]. */
    internal fun clearPendingRequests(id: String) {
        val owned = pendingOwners.filterValues { it == id }.keys.toList()
        for (requestId in owned) {
            pendingOwners.remove(requestId)
            pendingDialogs.remove(requestId)?.jsResult?.cancel()
            pendingPermissions.remove(requestId)?.deny()
            pendingWindows.remove(requestId)?.temp?.destroy()
            pendingFileChoosers.remove(requestId)?.onReceiveValue(null)
            pendingAuth.remove(requestId)?.cancel()
            pendingDownloads.remove(requestId)
            pendingNavigations.remove(requestId)
            pendingSslErrors.remove(requestId)?.handler?.cancel()
            pendingClientCerts.remove(requestId)?.request?.cancel()
            pendingSafeBrowsing.remove(requestId)?.callback?.backToSafety(true)
        }
        allowedNavigations.remove(id)
    }

    internal fun createView(payload: Map<String, Any?>, result: MethodChannel.Result) {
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
            val webView = ZuraffaWebView(ctx)
            webView.settings.javaScriptEnabled = true
            webView.settings.domStorageEnabled = true
            configureWebViewClients(webView, id)
            views[id] = webView
            // Installed with the view, before any load: a JS interface added to
            // a live WebView is not visible to the already-created document, so
            // a lazy install can never settle an evaluation (#221).
            ensureEvaluationInterface(webView, id)
            webView.onContextMenuEntrySelected = { entryId ->
                emit(id, "contextMenuEntrySelected", mapOf("entryId" to entryId))
            }
            applyAndroidSettings(webView, id, settingsMap, merge = false)
            // Hold main-frame navigations for respondToNavigation only when
            // the view opted in; it must be active before the initial load.
            if (settingsMap["useShouldOverrideUrlLoading"] == true) {
                navigationPolicyViews.add(id)
            }
            installPasskeyShim(webView, id)
            webView.setOnDragListener { _, event -> handleDrop(id, event) }
            (payload["initialUrl"] as? String)?.let { webView.loadUrl(it) }
            emit(id, "created", emptyMap<String, Any?>())
            result.success(ok(id))
        }
    }

    internal fun disposeView(payload: Map<String, Any?>, result: MethodChannel.Result) {
        val id = payload["webViewId"] as? String
        main.post {
            val webView = id?.let { views.remove(it) }
            progressById.remove(id)
            userScripts.remove(id)
            documentStartHandlers.remove(id)?.values?.forEach { it.remove() }
            if (id != null) {
                effectiveSettings.remove(id)
                settingsReports.remove(id)
                contextMenuEntries.remove(id)
                bridgeEnabled.remove(id)
                navigationPolicyViews.remove(id)
                allowedNavigations.remove(id)
                bridgeInterfaces.remove(id)
                bridgeNonces.remove(id)
                evaluationInterfaces.remove(id)
                clearPendingEvaluations(id)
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

    internal fun withView(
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

    internal fun emit(id: String, type: String, payload: Map<String, Any?>) {
        main.post {
            channel?.invokeMethod(
                "event",
                mapOf("webViewId" to id, "type" to type, "payload" to payload),
            )
        }
    }

    internal fun ok(value: Any?): Map<String, Any?> = mapOf("ok" to true, "value" to value)

    internal fun reject(result: MethodChannel.Result, code: String, message: String) {
        result.success(mapOf("ok" to false, "code" to code, "message" to message))
    }

    /**
     * Decodes a headers JSON object, or null when it is not a string map.
     *
     * An absent or empty value means no headers.
     */
    internal fun parseHeaders(raw: String?): Map<String, String>? {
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

    /**
     * Ends the archive load [url] belongs to: deletes its temporary file and
     * lowers the file access raised to open it. A terminal callback that
     * belongs to an archive a newer one already replaced does not finish the
     * newer one.
     */
    internal fun finishArchive(view: WebView?, id: String, url: String? = null) {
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

}

/**
 * Absolute paths of archive temp files a live host in this process owns. The
 * app cache directory is shared by every FlutterEngine, so a sweep may only
 * delete files no engine owns. Guarded by `synchronized(liveArchiveFiles)`.
 */
internal val liveArchiveFiles = mutableSetOf<String>()

internal fun WebViewHost.handleHostOp(
    op: String,
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
): Boolean {
    when (op) {
        "createView" -> createView(payload, result)
        "disposeView" -> disposeView(payload, result)
        else -> return false
    }
    return true
}

internal fun WebViewHost.handleNavigationOp(
    op: String,
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
): Boolean {
    when (op) {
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
                        webView.postUrl(uri, body.toByteArray(Charsets.UTF_8))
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
        else -> return false
    }
    return true
}

internal fun WebViewHost.historyOf(webView: WebView): Map<String, Any?> {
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

internal fun WebViewHost.disposeAll() {
    main.post {
        views.values.forEach {
            it.stopLoading()
            it.destroy()
        }
        views.clear()
        bridgeEnabled.clear()
        navigationPolicyViews.clear()
        allowedNavigations.clear()
        pendingDialogs.values.forEach { it.jsResult.cancel() }
        pendingDialogs.clear()
        pendingPermissions.values.forEach { it.deny() }
        pendingPermissions.clear()
        pendingWindows.values.forEach { it.temp.destroy() }
        pendingWindows.clear()
        pendingFileChoosers.values.forEach { it.onReceiveValue(null) }
        pendingFileChoosers.clear()
        pendingAuth.values.forEach { it.cancel() }
        pendingAuth.clear()
        pendingDownloads.clear()
        pendingNavigations.clear()
        pendingSslErrors.values.forEach { it.handler.cancel() }
        pendingSslErrors.clear()
        pendingClientCerts.values.forEach { it.request.cancel() }
        pendingClientCerts.clear()
        pendingSafeBrowsing.values.forEach { it.callback.backToSafety(true) }
        pendingSafeBrowsing.clear()
        pendingOwners.clear()
        documentStartHandlers.values.forEach { handlers ->
            handlers.values.forEach { it.remove() }
        }
        documentStartHandlers.clear()
        bridgeInterfaces.clear()
        bridgeNonces.clear()
        evaluationInterfaces.clear()
        pendingEvaluations.clear()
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
