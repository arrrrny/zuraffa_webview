package dev.zuraffa.zuraffa_webview

import android.content.Context
import android.content.SharedPreferences
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import android.webkit.CookieManager
import android.webkit.WebSettings
import android.webkit.WebView
import androidx.webkit.ProxyConfig
import androidx.webkit.ProxyController
import androidx.webkit.TracingConfig
import androidx.webkit.TracingController
import androidx.webkit.WebSettingsCompat
import androidx.webkit.WebViewFeature
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec
import org.json.JSONException
import org.json.JSONObject

internal fun WebViewHost.handlePlatformOp(
    op: String,
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
): Boolean {
    when (op) {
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
                    applyAndroidSettings(webView, id, settings, merge = true)
                    result.success(ok(null))
                }
            }
        "readEffectiveSettings" ->
            withView(payload, result) { _, id ->
                result.success(ok(mapOf(
                    "settings" to (effectiveSettings[id] ?: emptyMap<String, Any?>()),
                    "report" to (settingsReports[id] ?: emptySettingsReport("android")))))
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
        else -> return false
    }
    return true
}

/**
 * Applies [settings] to [webView] and records what the host honored.
 *
 * A field the platform does not read stays out of `applied` so [recordSettings]
 * reports it as unsupported instead of claiming delivery it does not perform.
 */
internal fun WebViewHost.applyAndroidSettings(
    webView: WebView,
    id: String,
    settings: Map<String, Any?>,
    merge: Boolean,
) {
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
    (settings["useWideViewPort"] as? Boolean)?.let {
        web.useWideViewPort = it
        applied.add("useWideViewPort")
    }
    (settings["loadWithOverviewMode"] as? Boolean)?.let {
        web.loadWithOverviewMode = it
        applied.add("loadWithOverviewMode")
    }
    (settings["mediaPlaybackRequiresUserGesture"] as? Boolean)?.let {
        web.mediaPlaybackRequiresUserGesture = it
        applied.add("mediaPlaybackRequiresUserGesture")
    }
    (settings["mixedContentMode"] as? String)?.let { mode ->
        web.mixedContentMode = when (mode) {
            "alwaysAllow" -> WebSettings.MIXED_CONTENT_ALWAYS_ALLOW
            "compatibilityMode" -> WebSettings.MIXED_CONTENT_COMPATIBILITY_MODE
            else -> WebSettings.MIXED_CONTENT_NEVER_ALLOW
        }
        applied.add("mixedContentMode")
    }
    (settings["cacheMode"] as? String)?.let { mode ->
        web.cacheMode = when (mode) {
            "LOAD_NO_CACHE" -> WebSettings.LOAD_NO_CACHE
            "LOAD_CACHE_ELSE_NETWORK" -> WebSettings.LOAD_CACHE_ELSE_NETWORK
            "LOAD_CACHE_ONLY" -> WebSettings.LOAD_CACHE_ONLY
            else -> WebSettings.LOAD_DEFAULT
        }
        applied.add("cacheMode")
    }
    (settings["allowFileAccess"] as? Boolean)?.let {
        web.allowFileAccess = it
        applied.add("allowFileAccess")
    }
    (settings["allowContentAccess"] as? Boolean)?.let {
        web.allowContentAccess = it
        applied.add("allowContentAccess")
    }
    (settings["builtInZoomControls"] as? Boolean)?.let {
        web.builtInZoomControls = it
        applied.add("builtInZoomControls")
    }
    (settings["displayZoomControls"] as? Boolean)?.let {
        web.displayZoomControls = it
        applied.add("displayZoomControls")
    }
    (settings["minimumFontSize"] as? Number)?.let {
        web.minimumFontSize = it.toInt()
        applied.add("minimumFontSize")
    }
    (settings["thirdPartyCookiesEnabled"] as? Boolean)?.let {
        CookieManager.getInstance().setAcceptThirdPartyCookies(webView, it)
        applied.add("thirdPartyCookiesEnabled")
    }
    (settings["safeBrowsingEnabled"] as? Boolean)?.let {
        WebSettingsCompat.setSafeBrowsingEnabled(web, it)
        applied.add("safeBrowsingEnabled")
    }
    (settings["supportMultipleWindows"] as? Boolean)?.let {
        web.setSupportMultipleWindows(it)
        applied.add("supportMultipleWindows")
    }
    (settings["debuggingEnabled"] as? Boolean)?.let {
        WebView.setWebContentsDebuggingEnabled(it)
        applied.add("debuggingEnabled")
    }
    (settings["useShouldOverrideUrlLoading"] as? Boolean)?.let { enabled ->
        if (enabled) {
            navigationPolicyViews.add(id)
        } else {
            navigationPolicyViews.remove(id)
        }
        applied.add("useShouldOverrideUrlLoading")
    }
    (settings["bridgeEnabled"] as? Boolean)?.let { enabled ->
        if (enabled) {
            enableBridge(webView, id)
        } else {
            disableBridge(webView, id)
        }
        applied.add("bridgeEnabled")
    }
    if (settings["bridgeAllowedOrigins"] is List<*>) {
        applied.add("bridgeAllowedOrigins")
    }
    if (settings["captureEnabled"] is Boolean) {
        applied.add("captureEnabled")
    }
    recordSettings(id, settings, applied, merge = merge)
}

/** Applies [settings] (or clears the proxy when null) process-wide.
 *
 *  Returns false when this WebView build has no proxy override, so the
 *  caller can answer `unsupported` instead of claiming it applied.
 */
internal fun WebViewHost.applyProxy(settings: Map<String, Any?>?): Boolean {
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

internal fun WebViewHost.parseBlockerRule(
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
internal fun WebViewHost.applyBlockerStyles(webView: WebView, id: String) {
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

/** The tracing settings as the host currently knows them. */
internal fun WebViewHost.tracingSettings(): Map<String, Any?> = mapOf(
    "categories" to tracingCategories,
    "destination" to tracingDestination,
)

internal fun WebViewHost.credentialPreferences(): SharedPreferences? =
    context?.getSharedPreferences("zuraffa_webview_credentials", Context.MODE_PRIVATE)

internal fun WebViewHost.ensureCredentialsLoaded() {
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
internal fun WebViewHost.persistCredential(key: String, entry: Map<String, String>?) {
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

internal fun WebViewHost.credentialCipher(encrypt: Boolean, iv: ByteArray? = null): Cipher {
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

internal fun WebViewHost.emptySettingsReport(platform: String): Map<String, Any?> = mapOf(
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
internal fun WebViewHost.recordSettings(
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

internal data class BlockerRule(
    val identifier: String,
    val blockRegex: Regex?,
    val selector: String?,
)
