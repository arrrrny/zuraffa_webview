package dev.zuraffa.zuraffa_webview

import android.net.Uri
import android.webkit.JavascriptInterface
import android.webkit.ValueCallback
import android.webkit.WebView
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject
import org.json.JSONTokener

internal fun WebViewHost.handleBridgeOp(
    op: String,
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
): Boolean {
    when (op) {
        "addUserScript" ->
            withView(payload, result) { webView, id ->
                val script = payload["script"] as? Map<*, *>
                val scriptId = script?.get("id") as? String
                val source = script?.get("source") as? String
                val injectionTime = script?.get("injectionTime") as? String
                        ?: "documentEnd"
                if (scriptId == null || source == null) {
                    reject(result, "invalidRequest", "Missing script")
                } else {
                    userScripts.getOrPut(id) { mutableMapOf() }[scriptId] =
                        source to injectionTime
                    if (injectionTime == "documentStart") {
                        registerDocumentStartScript(
                            webView, id, scriptId, source)
                    }
                    result.success(ok(null))
                }
            }
        "removeUserScript" ->
            withView(payload, result) { _, id ->
                val scriptId = payload["scriptId"] as? String
                userScripts[id]?.remove(scriptId)
                val handler =
                    scriptId?.let { documentStartHandlers[id]?.remove(it) }
                handler?.remove()
                result.success(ok(null))
            }
        "evaluateJavaScript" -> evaluateJavaScriptOp(payload, result)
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
        else -> return false
    }
    return true
}

/**
 * Registers one document-start script through [WebViewCompat] when the
 * engine supports it, keeping the returned `ScriptHandler` so
 * `removeUserScript` can unregister it.
 *
 * Chromium can reject the registration on cold start with a RuntimeException
 * (zikzak_inappwebview#399): the script stays in [userScripts] without a
 * handler, so `onPageStarted` injects it instead.
 */
internal fun WebViewHost.registerDocumentStartScript(
    webView: WebView,
    id: String,
    scriptId: String,
    source: String,
) {
    if (!WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)) {
        return
    }
    val handler = try {
        WebViewCompat.addDocumentStartJavaScript(webView, source, setOf("*"))
    } catch (error: RuntimeException) {
        return
    }
    val handlers = documentStartHandlers.getOrPut(id) { mutableMapOf() }
    handlers.remove(scriptId)?.remove()
    handlers[scriptId] = handler
}

internal fun WebViewHost.injectUserScripts(view: WebView?, id: String, injectionTime: String) {
    val scripts = userScripts[id] ?: return
    for ((scriptId, script) in scripts) {
        if (script.second != injectionTime) continue
        // A document-start script registered through WebViewCompat is run by
        // the engine before the document: evaluating it here as well would
        // run it twice. A script without a handler falls back to this path.
        if (injectionTime == "documentStart" &&
            documentStartHandlers[id]?.containsKey(scriptId) == true
        ) {
            continue
        }
        view?.evaluateJavascript(script.first, null)
    }
}

internal fun WebViewHost.enableBridge(webView: WebView, id: String) {
    bridgeEnabled.add(id)
    ensureBridgeInterface(webView, id)
    injectBridge(webView, id, rotateNonce = true)
}

/** Installs the page-facing JS interface once per view. */
internal fun WebViewHost.ensureBridgeInterface(webView: WebView, id: String) {
    if (bridgeInterfaces.add(id)) {
        webView.addJavascriptInterface(BridgeEndpoint(this, id), BRIDGE_INTERFACE_NAME)
    }
}

/** The view's document needs the shim: the bridge or a channel is live. */
internal fun WebViewHost.needsBridgeShim(id: String): Boolean =
    bridgeEnabled.contains(id) || messageChannels[id]?.isNotEmpty() == true

internal fun WebViewHost.disableBridge(webView: WebView, id: String) {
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
internal fun WebViewHost.injectBridge(webView: WebView?, id: String, rotateNonce: Boolean = false) {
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
internal fun WebViewHost.onBridgeMessage(id: String, raw: String) {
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

internal fun WebViewHost.originOf(webView: WebView): String {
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

internal fun WebViewHost.dispatchReply(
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

internal fun WebViewHost.dispatchReplyError(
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
internal fun WebViewHost.isJson(raw: String): Boolean = try {
    val tokener = JSONTokener(raw)
    tokener.nextValue()
    tokener.nextClean() == '\u0000'
} catch (error: JSONException) {
    false
}

internal fun decodeJavascriptValue(raw: String?): Any? {
    if (raw == null || raw == "null") return null
    return try {
        unwrap(JSONTokener(raw).nextValue())
    } catch (error: JSONException) {
        raw
    }
}

internal fun unwrap(value: Any?): Any? = when (value) {
    is JSONObject -> value.toMap()
    is JSONArray -> value.toList()
    JSONObject.NULL -> null
    else -> value
}

internal fun JSONObject.toMap(): Map<String, Any?> =
    keys().asSequence().associateWith { key -> unwrap(get(key)) }

internal fun JSONArray.toList(): List<Any?> =
    (0 until length()).map { index -> unwrap(get(index)) }

/** The `window.zuraffaWebviewNative` surface: one message per page call. */
internal class BridgeEndpoint(
    private val host: WebViewHost,
    private val id: String,
) {
    @JavascriptInterface
    fun postMessage(message: String) {
        host.main.post { host.onBridgeMessage(id, message) }
    }
}

internal const val BRIDGE_INTERFACE_NAME = "zuraffaWebviewNative"
internal const val MAX_BRIDGE_PAYLOAD_BYTES = 1024 * 1024
/** Raw message bound checked before parsing: the payload cap plus envelope headroom. */
internal const val MAX_BRIDGE_MESSAGE_CHARS = MAX_BRIDGE_PAYLOAD_BYTES + 64 * 1024

/** One evaluation waiting for the page-side promise to settle. */
internal data class PendingEvaluation(
    val viewId: String,
    val result: MethodChannel.Result,
)

/**
 * Runs one composed script and answers its awaited value.
 *
 * `WebView.evaluateJavascript` cannot await a promise: it serializes the
 * pending promise as `{}`, so every evaluation would answer an empty map
 * (issue #206). The script is therefore wrapped in [awaitEvaluationScript],
 * which posts the settled value back through [EVALUATION_INTERFACE_NAME].
 */
internal fun WebViewHost.evaluateJavaScriptOp(
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
) {
    withView(payload, result) { webView, id ->
        val script = payload["script"] as? String
        if (script == null) {
            reject(result, "invalidRequest", "Missing script")
        } else {
            val evaluationId = java.util.UUID.randomUUID().toString()
            pendingEvaluations[evaluationId] = PendingEvaluation(id, result)
            webView.evaluateJavascript(awaitEvaluationScript(script, evaluationId), null)
            main.postDelayed({
                pendingEvaluations.remove(evaluationId)?.let { pending ->
                    pending.result.success(
                        mapOf(
                            "ok" to false,
                            "code" to "timeout",
                            "message" to "The page never settled the evaluation",
                        )
                    )
                }
            }, EVALUATION_TIMEOUT_MILLIS)
        }
    }
}

/** Installs the evaluation result endpoint once per view. */
internal fun WebViewHost.ensureEvaluationInterface(webView: WebView, id: String) {
    if (evaluationInterfaces.add(id)) {
        webView.addJavascriptInterface(EvaluationEndpoint(this), EVALUATION_INTERFACE_NAME)
    }
}

/** One page-posted evaluation result, routed to the waiting channel call. */
internal fun WebViewHost.onEvaluationResult(evaluationId: String, raw: String) {
    val pending = pendingEvaluations.remove(evaluationId) ?: return
    pending.result.success(ok(decodeJavascriptValue(raw)))
}

/** Answers every evaluation of [id] that the page never settled. */
internal fun WebViewHost.clearPendingEvaluations(id: String) {
    val owned = pendingEvaluations.filterValues { it.viewId == id }.keys.toList()
    for (evaluationId in owned) {
        val pending = pendingEvaluations.remove(evaluationId) ?: continue
        pending.result.success(
            mapOf("ok" to false, "code" to "disposed", "message" to "Unknown WebView"))
    }
}

/**
 * Wraps [script] so its awaited value posts back as JSON.
 *
 * The composed script always answers a promise; `evaluateJavascript`'s own
 * callback would serialize that promise as `{}`. The value travels as JSON
 * text, the same encoding `evaluateJavascript` gives for a settled result, so
 * [decodeJavascriptValue] reads both alike.
 */
internal fun awaitEvaluationScript(script: String, evaluationId: String): String =
    "(function () {\n" +
        "  var __zuraffaEvalId = ${JSONObject.quote(evaluationId)};\n" +
        "  var __zuraffaException = function (error) {\n" +
        "    return {\n" +
        "      __zuraffaException: true,\n" +
        "      message: String(error && error.message !== undefined ? error.message : error),\n" +
        "      stack: error && error.stack ? String(error.stack) : null\n" +
        "    };\n" +
        "  };\n" +
        "  var __zuraffaPost = function (text) {\n" +
        "    try {\n" +
        "      window.$EVALUATION_INTERFACE_NAME.postResult(__zuraffaEvalId, text);\n" +
        "    } catch (__zuraffaError) {\n" +
        "      if (window.console && window.console.error) {\n" +
        "        window.console.error('zuraffa: evaluation result post failed', __zuraffaError);\n" +
        "      }\n" +
        "    }\n" +
        "  };\n" +
        "  Promise.resolve($script).then(\n" +
        "    function (value) {\n" +
        "      var text;\n" +
        "      try {\n" +
        "        text = JSON.stringify(value === undefined ? null : value);\n" +
        "      } catch (error) {\n" +
        "        text = JSON.stringify(__zuraffaException(error));\n" +
        "      }\n" +
        "      __zuraffaPost(text === undefined ? 'null' : text);\n" +
        "    },\n" +
        "    function (error) {\n" +
        "      __zuraffaPost(JSON.stringify(__zuraffaException(error)));\n" +
        "    });\n" +
        "})();\n"

/**
 * Native deadline for one evaluation, under the 10 s channel timeout the Dart
 * caller already applies: a page that never settles answers `timeout` and its
 * pending entry is removed instead of waiting for the view's disposal.
 */
internal const val EVALUATION_TIMEOUT_MILLIS = 9_000L

/** The `window.zuraffaWebviewEval` surface: one settled evaluation per call. */
internal class EvaluationEndpoint(private val host: WebViewHost) {
    @JavascriptInterface
    fun postResult(evaluationId: String, raw: String) {
        host.main.post { host.onEvaluationResult(evaluationId, raw) }
    }
}

internal const val EVALUATION_INTERFACE_NAME = "zuraffaWebviewEval"
