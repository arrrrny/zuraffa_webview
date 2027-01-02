package dev.zuraffa.zuraffa_webview

import android.content.Context
import android.graphics.Bitmap
import android.net.Uri
import android.net.http.SslError
import android.util.Base64
import android.view.ActionMode
import android.view.Menu
import android.view.MenuItem
import android.view.View
import android.webkit.ClientCertRequest
import android.webkit.ConsoleMessage
import android.webkit.HttpAuthHandler
import android.webkit.JsPromptResult
import android.webkit.JsResult
import android.webkit.PermissionRequest
import android.webkit.RenderProcessGoneDetail
import android.webkit.SafeBrowsingResponse
import android.webkit.SslErrorHandler
import android.webkit.ValueCallback
import android.webkit.WebChromeClient
import android.webkit.WebResourceError
import android.webkit.WebResourceRequest
import android.webkit.WebResourceResponse
import android.webkit.WebView
import android.webkit.WebViewClient
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayInputStream
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.security.KeyFactory
import java.security.Principal
import java.security.PrivateKey
import java.security.cert.CertificateFactory
import java.security.cert.X509Certificate
import java.security.spec.PKCS8EncodedKeySpec
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject

internal fun WebViewHost.handleClientOp(
    op: String,
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
): Boolean {
    when (op) {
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
            } else if (payload["allow"] as? Boolean == true) {
                // An allowed popup keeps its own WebView: the child document
                // stays alive, preserving window.opener and postMessage for
                // OAuth popups, and becomes a hostable view under its own id.
                val childId = "android-${nextId++}"
                views[childId] = pending.temp
                configureWebViewClients(pending.temp, childId)
                ensureEvaluationInterface(pending.temp, childId)
                pending.url?.let { pending.temp.loadUrl(it) }
                result.success(ok(childId))
            } else {
                pending.temp.destroy()
                result.success(ok(null))
            }
        }
        "respondToNavigation" -> {
            val requestId = payload["requestId"] as? String
            val pending = requestId?.let { takePending(pendingNavigations, it) }
            if (pending == null) {
                reject(result, "invalidRequest", "Unknown navigation")
            } else {
                val allow = payload["allow"] as? Boolean ?: false
                val download = payload["download"] as? Boolean ?: false
                if (download) {
                    requestDownload(pending.viewId, pending.url)
                } else if (allow) {
                    views[pending.viewId]?.let { view ->
                        // The resumed loadUrl re-enters shouldOverrideUrlLoading:
                        // release this exact URL once without a new decision.
                        allowedNavigations[pending.viewId] = pending.url
                        view.loadUrl(pending.url)
                    }
                }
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
        "respondToAuthChallenge" ->
            respondToAuthChallengeOp(payload, result)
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
        else -> return false
    }
    return true
}

internal fun WebViewHost.configureWebViewClients(webView: ZuraffaWebView, id: String) {
    webView.webViewClient = object : WebViewClient() {
        override fun onPageStarted(view: WebView?, url: String?, favicon: Bitmap?) {
            progressById[id] = 0.0
            // A resumed navigation has started: its one-shot allowance is spent.
            allowedNavigations.remove(id)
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

        override fun shouldOverrideUrlLoading(
            view: WebView?,
            request: WebResourceRequest?,
        ): Boolean {
            // Only an opted-in view's main frame is held: a subframe keeps
            // the engine's decision. The frame is the only filter, so a
            // custom scheme (myapp://callback) reaches the app like http(s)
            // does (zikzak_inappwebview#519).
            if (!navigationPolicyViews.contains(id) ||
                request?.isForMainFrame != true
            ) {
                return false
            }
            val url = request.url?.toString() ?: return false
            // The app allowed this exact navigation: resume it without asking
            // a second time.
            if (allowedNavigations[id] == url) {
                allowedNavigations.remove(id)
                return false
            }
            nextRequestId += 1
            val requestId = "navigation-$nextRequestId"
            putPending(
                pendingNavigations, requestId, id,
                PendingNavigation(viewId = id, url = url))
            emit(id, "navigationRequested", mapOf(
                "requestId" to requestId,
                "url" to url,
                "isMainFrame" to true,
                "navigationType" to "other",
                "isResponse" to false,
                "mimeType" to "",
                "canShowMIMEType" to false,
                "shouldPerformDownload" to false,
            ))
            // Android's callback is synchronous: cancel now and resume with
            // loadUrl when the app allows, never blocking the UI thread.
            return true
        }

        override fun onReceivedSslError(
            view: WebView?,
            handler: SslErrorHandler?,
            error: SslError?,
        ) {
            if (handler == null) return
            nextRequestId += 1
            val challengeId = "ssl-$nextRequestId"
            putPending(pendingSslErrors, challengeId, id, PendingSslError(handler))
            emit(id, "sslErrorOccurred", mapOf(
                "challengeId" to challengeId,
                "url" to (error?.url ?: view?.url ?: ""),
                "certificateJson" to sslCertificateJson(error),
            ))
        }

        override fun onReceivedClientCertRequest(
            view: WebView?,
            request: ClientCertRequest?,
        ) {
            if (request == null) return
            nextRequestId += 1
            val challengeId = "clientCert-$nextRequestId"
            putPending(
                pendingClientCerts, challengeId, id,
                PendingClientCert(request))
            emit(id, "clientCertRequested", mapOf(
                "challengeId" to challengeId,
                "protectedSpace" to
                    "https://${request.host ?: ""}:${request.port}",
                "certificateAuthoritiesJson" to
                    principalsJson(request.principals),
            ))
        }

        override fun onSafeBrowsingHit(
            view: WebView?,
            request: WebResourceRequest?,
            threatType: Int,
            callback: SafeBrowsingResponse?,
        ) {
            if (callback == null) return
            nextRequestId += 1
            val challengeId = "safeBrowsing-$nextRequestId"
            putPending(
                pendingSafeBrowsing, challengeId, id,
                PendingSafeBrowsing(callback))
            emit(id, "safeBrowsingHitOccurred", mapOf(
                "challengeId" to challengeId,
                "threatenedUrl" to
                    (request?.url?.toString() ?: view?.url ?: ""),
                "threatType" to safeBrowsingThreatName(threatType),
            ))
        }

        override fun onReceivedError(
            view: WebView?,
            request: WebResourceRequest?,
            error: WebResourceError?,
        ) {
            // A failed archive load never reaches onPageFinished.
            if (request?.isForMainFrame == true) {
                finishArchive(view, id, request.url.toString())
            }
            emit(id, "loadFailed", mapOf(
                "code" to error?.errorCode?.toString(),
                "message" to error?.description?.toString(),
                "isMainFrame" to (request?.isForMainFrame == true),
            ))
        }

        override fun onReceivedHttpError(
            view: WebView?,
            request: WebResourceRequest?,
            errorResponse: WebResourceResponse?,
        ) {
            val url = request?.url?.toString() ?: view?.url ?: return
            val statusCode = errorResponse?.statusCode ?: return
            emit(id, "httpError", mapOf(
                "url" to url,
                "statusCode" to statusCode,
            ))
        }

        override fun doUpdateVisitedHistory(
            view: WebView?,
            url: String?,
            isReload: Boolean,
        ) {
            if (url != null) {
                emit(id, "pageUrlChanged", mapOf("url" to url))
            }
            emit(id, "historyChanged", mapOf(
                "canGoBack" to (view?.canGoBack() == true),
                "canGoForward" to (view?.canGoForward() == true),
            ))
        }

        override fun onRenderProcessGone(
            view: WebView?,
            detail: RenderProcessGoneDetail?,
        ): Boolean {
            emit(id, "processTerminated", mapOf(
                "reason" to if (detail?.didCrash() == true) "crash" else "terminated",
            ))
            return true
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
    webView.webChromeClient = object : WebChromeClient() {
        override fun onProgressChanged(view: WebView?, newProgress: Int) {
            val value = newProgress / 100.0
            progressById[id] = value
            emit(id, "progressChanged", mapOf("progress" to value))
        }

        override fun onReceivedTitle(view: WebView?, title: String?) {
            emit(id, "pageTitleChanged", mapOf("title" to (title ?: "")))
        }

        override fun onConsoleMessage(consoleMessage: ConsoleMessage?): Boolean {
            if (consoleMessage == null) return false
            emit(id, "consoleMessage", mapOf(
                "level" to consoleLevel(consoleMessage.messageLevel()),
                "text" to (consoleMessage.message() ?: ""),
                "source" to (consoleMessage.sourceId() ?: ""),
            ))
            return true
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

        override fun onShowCustomView(
            view: View?,
            callback: WebChromeClient.CustomViewCallback?,
        ) {
            emit(id, "fullscreenChanged", mapOf("isFullscreen" to true))
        }

        override fun onHideCustomView() {
            emit(id, "fullscreenChanged", mapOf("isFullscreen" to false))
        }

        override fun onCreateWindow(
            view: WebView?,
            isDialog: Boolean,
            isUserGesture: Boolean,
            resultMsg: android.os.Message?,
        ): Boolean = openWindow(id, resultMsg)
    }
    webView.setDownloadListener {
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
    webView.setFindListener {
            activeMatchOrdinal, numberOfMatches, isDoneCounting ->
        if (!isDoneCounting) return@setFindListener
        findCounts[id] = numberOfMatches
        findActive[id] = activeMatchOrdinal
        settleFind(id, pendingFinds.remove(id))
    }
}

/**
 * Answers one held challenge: HTTP auth, an SSL error, a client-certificate
 * request or a Safe Browsing hit. An unknown or already answered challenge
 * settles with the stale-challenge refusal.
 */
internal fun WebViewHost.respondToAuthChallengeOp(
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
) {
    val challengeId = payload["challengeId"] as? String
    @Suppress("UNCHECKED_CAST")
    val response = payload["response"] as? Map<String, Any?>
    val status = response?.get("status") as? String

    val handler = challengeId?.let { takePending(pendingAuth, it) }
    if (handler != null) {
        if (status == "provided") {
            handler.proceed(
                response?.get("username") as? String,
                response?.get("password") as? String)
        } else {
            handler.cancel()
        }
        result.success(ok(null))
        return
    }
    val sslError = challengeId?.let { takePending(pendingSslErrors, it) }
    if (sslError != null) {
        if (status == "proceeded") {
            sslError.handler.proceed()
        } else {
            sslError.handler.cancel()
        }
        result.success(ok(null))
        return
    }
    val clientCert = challengeId?.let { takePending(pendingClientCerts, it) }
    if (clientCert != null) {
        val key = if (status == "provided") clientCertKey(response) else null
        val chain =
            if (status == "provided") clientCertChain(response) else null
        if (key != null && chain != null) {
            clientCert.request.proceed(key, chain)
        } else {
            clientCert.request.cancel()
        }
        result.success(ok(null))
        return
    }
    val safeBrowsing = challengeId?.let { takePending(pendingSafeBrowsing, it) }
    if (safeBrowsing != null) {
        if (status == "allowed") {
            safeBrowsing.callback.proceed(true)
        } else {
            safeBrowsing.callback.backToSafety(true)
        }
        result.success(ok(null))
        return
    }
    result.success(mapOf(
        "ok" to false, "code" to "staleChallenge",
        "message" to "The challenge is stale or already answered"))
}

/** Hands one held navigation URL to the app's download flow. */
internal fun WebViewHost.requestDownload(viewId: String, url: String) {
    nextRequestId += 1
    val requestId = "download-$nextRequestId"
    val filename = downloadFilename(url, null)
    putPending(
        pendingDownloads, requestId, viewId,
        DownloadRequest(requestId, viewId, url, "", filename, null))
    emit(viewId, "downloadRequested", mapOf(
        "requestId" to requestId,
        "url" to url,
        "mimeType" to "",
        "filename" to filename,
        "disposition" to "attachment",
    ))
}

/** The redacted certificate details an SSL error carries, as JSON. */
internal fun sslCertificateJson(error: SslError?): String {
    if (error == null) return "{}"
    return try {
        val certificate = error.certificate
        JSONObject()
            .put("primaryError", error.primaryError)
            .put("issuedTo", certificate?.issuedTo?.cName ?: "")
            .put("issuedBy", certificate?.issuedBy?.cName ?: "")
            .put("validNotBefore", certificate?.validNotBefore ?: "")
            .put("validNotAfter", certificate?.validNotAfter ?: "")
            .toString()
    } catch (failure: RuntimeException) {
        "{}"
    }
}

/** The wire name of an Android Safe Browsing threat type. */
internal fun safeBrowsingThreatName(threatType: Int): String =
    when (threatType) {
        WebViewClient.SAFE_BROWSING_THREAT_MALWARE -> "malware"
        WebViewClient.SAFE_BROWSING_THREAT_PHISHING -> "phishing"
        WebViewClient.SAFE_BROWSING_THREAT_UNWANTED_SOFTWARE ->
            "unwantedSoftware"
        WebViewClient.SAFE_BROWSING_THREAT_BILLING -> "billing"
        else -> "unknown"
    }

/** The certificate-authority names a client-certificate request accepts. */
internal fun principalsJson(principals: Array<Principal>?): String {
    val names = JSONArray()
    principals?.forEach { names.put(it.name ?: "") }
    return names.toString()
}

/**
 * The private key a client-certificate response names: an unencrypted PKCS#8
 * PEM key. Null when the response carries no usable key.
 */
internal fun clientCertKey(response: Map<String, Any?>?): PrivateKey? {
    val raw = response?.get("keyJson") as? String ?: return null
    val pem = try {
        JSONObject(raw).optString("pem").takeIf { it.isNotEmpty() }
    } catch (error: JSONException) {
        null
    } ?: return null
    val der = pemDer(pem, "PRIVATE KEY") ?: return null
    val spec = try {
        PKCS8EncodedKeySpec(der)
    } catch (error: RuntimeException) {
        return null
    }
    for (algorithm in listOf("RSA", "EC", "DSA")) {
        try {
            return KeyFactory.getInstance(algorithm).generatePrivate(spec)
        } catch (error: Exception) {
            // Not this algorithm: try the next one.
        }
    }
    return null
}

/**
 * The certificate chain a client-certificate response names: a JSON array of
 * PEM certificates. Null when any entry is missing or not a certificate.
 */
internal fun clientCertChain(
    response: Map<String, Any?>?,
): Array<X509Certificate>? {
    val raw = response?.get("certificateChainJson") as? String ?: return null
    val items = try {
        val array = JSONArray(raw)
        (0 until array.length()).map { array.getString(it) }
    } catch (error: JSONException) {
        return null
    }
    if (items.isEmpty()) return null
    return try {
        val factory = CertificateFactory.getInstance("X.509")
        items.map { pem ->
            factory.generateCertificate(
                ByteArrayInputStream(pem.toByteArray(Charsets.UTF_8))
            ) as X509Certificate
        }.toTypedArray()
    } catch (error: Exception) {
        null
    }
}

/** The DER bytes of the first PEM block labelled [label]. */
internal fun pemDer(pem: String, label: String): ByteArray? {
    val begin = "-----BEGIN $label-----"
    val end = "-----END $label-----"
    val from = pem.indexOf(begin)
    if (from < 0) return null
    val to = pem.indexOf(end, from + begin.length)
    if (to < 0) return null
    val body = pem.substring(from + begin.length, to)
        .replace(Regex("\\s+"), "")
    return try {
        Base64.decode(body, Base64.DEFAULT)
    } catch (error: IllegalArgumentException) {
        null
    }
}

/** The lowercase wire name of an Android console message level. */
internal fun consoleLevel(level: ConsoleMessage.MessageLevel?): String =
    when (level) {
        ConsoleMessage.MessageLevel.TIP -> "tip"
        ConsoleMessage.MessageLevel.LOG -> "log"
        ConsoleMessage.MessageLevel.WARNING -> "warning"
        ConsoleMessage.MessageLevel.ERROR -> "error"
        ConsoleMessage.MessageLevel.DEBUG -> "debug"
        else -> "log"
    }

/** Registers one JavaScript dialog and tells the app. */
internal fun WebViewHost.enqueueDialog(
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
internal fun WebViewHost.openWindow(id: String, resultMsg: android.os.Message?): Boolean {
    val ctx = context ?: return false
    val message = resultMsg ?: return false
    val transport =
        message.obj as? WebView.WebViewTransport ?: return false
    nextRequestId += 1
    val requestId = "window-$nextRequestId"
    val temp = ZuraffaWebView(ctx)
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

internal fun WebViewHost.permissionResource(resources: Array<String>): String {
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

internal fun WebViewHost.downloadFilename(url: String, disposition: String?): String {
    disposition?.split(";")?.map { it.trim() }?.firstOrNull {
        it.startsWith("filename=", ignoreCase = true)
    }?.let { pair ->
        val raw = pair.substringAfter('=').trim().trim('"')
        if (raw.isNotEmpty()) return raw
    }
    val path = runCatching { Uri.parse(url).lastPathSegment }.getOrNull()
    return if (path.isNullOrEmpty()) "download" else path
}

internal fun WebViewHost.defaultDownloadPath(filename: String): String {
    val ctx = context
    val dir = ctx?.getExternalFilesDir(
        android.os.Environment.DIRECTORY_DOWNLOADS) ?: ctx?.filesDir
    return if (dir == null) filename else File(dir, filename).absolutePath
}

/** Streams one allowed download, emitting progress the Dart side follows. */
internal fun WebViewHost.startDownload(request: DownloadRequest, destination: File) {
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

/**
 * A [WebView] whose context menu carries the app-defined entries: they are
 * appended to the system action mode and their selection is reported back.
 */
internal class ZuraffaWebView(context: Context) : WebView(context) {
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

internal data class PendingDialog(val jsResult: JsResult, val kind: String)
internal data class PendingWindow(
    val viewId: String,
    val temp: ZuraffaWebView,
    var url: String? = null,
)
/** One held main-frame navigation, resumed by `respondToNavigation`. */
internal data class PendingNavigation(val viewId: String, val url: String)
/** One held SSL error, answered through `respondToAuthChallenge`. */
internal class PendingSslError(val handler: SslErrorHandler)
/** One held client-certificate request, answered through auth. */
internal class PendingClientCert(val request: ClientCertRequest)
/** One held Safe Browsing hit, answered through auth. */
internal class PendingSafeBrowsing(val callback: SafeBrowsingResponse)
internal data class DownloadRequest(
    val requestId: String,
    val viewId: String,
    val url: String,
    val mimeType: String,
    val filename: String,
    val contentLength: Long?,
)
