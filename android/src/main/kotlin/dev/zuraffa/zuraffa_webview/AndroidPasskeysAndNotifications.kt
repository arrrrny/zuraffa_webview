package dev.zuraffa.zuraffa_webview

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.net.Uri
import android.os.Build
import android.view.DragEvent
import android.webkit.JavascriptInterface
import android.webkit.WebView
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.net.URL
import org.json.JSONException
import org.json.JSONObject
import org.json.JSONTokener

internal fun WebViewHost.handlePasskeyOp(
    op: String,
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
): Boolean {
    when (op) {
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
        else -> return false
    }
    return true
}

/** Installs the passkey/notification shim and its JS interface once. */
internal fun WebViewHost.installPasskeyShim(webView: WebView, id: String) {
    if (!passkeyViews.add(id)) return
    webView.addJavascriptInterface(
        PasskeyEndpoint(this, id), PASSKEY_INTERFACE_NAME)
    passkeyNonces[id] = java.util.UUID.randomUUID().toString()
    injectPasskeyShim(webView, id)
}

/** (Re-)injects the shim into the current document. */
internal fun WebViewHost.injectPasskeyShim(webView: WebView?, id: String) {
    val nonce = passkeyNonces[id] ?: return
    webView?.evaluateJavascript(
        "window.__zuraffaPasskeyNonce = ${JSONObject.quote(nonce)};\n" +
            passkeyShim.replace("__NONCE__", nonce),
        null,
    )
}

/** Dispatches one shim message: a ceremony, a permission ask or a show. */
internal fun WebViewHost.onPasskeyMessage(id: String, raw: String) {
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
internal fun WebViewHost.displayNotification(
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
internal fun WebViewHost.ensureNotificationReceiver() {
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
internal fun WebViewHost.handleDrop(id: String, event: DragEvent): Boolean {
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
internal fun WebViewHost.deleteDropCopy(path: String) {
    val root = context?.let { File(it.cacheDir, "zuraffa_drops") } ?: return
    val file = File(path)
    if (file.parentFile?.absolutePath == root.absolutePath) file.delete()
}

/** One page-to-host message from the passkey/notification shim. */
internal class PasskeyEndpoint(
    private val host: WebViewHost,
    private val id: String,
) {
    @JavascriptInterface
    fun postMessage(message: String) {
        host.main.post { host.onPasskeyMessage(id, message) }
    }
}

internal const val PASSKEY_INTERFACE_NAME = "zuraffaPasskeyNative"
internal const val NOTIFICATION_CHANNEL_ID = "zuraffa_webview"
internal const val NOTIFICATION_CLICK_ACTION = "dev.zuraffa.webview.NOTIFICATION_CLICKED"
