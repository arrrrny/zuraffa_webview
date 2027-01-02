package dev.zuraffa.zuraffa_webview

import android.net.Uri
import android.webkit.CookieManager
import android.webkit.WebStorage
import android.webkit.WebView
import android.webkit.WebViewClient
import io.flutter.plugin.common.MethodChannel
import org.json.JSONException
import org.json.JSONObject

internal fun WebViewHost.handleStorageOp(
    op: String,
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
): Boolean {
    when (op) {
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
                    val scheme = if (cookie["secure"] == true) "https" else "http"
                    val builder = StringBuilder("$name=$value; Path=$path; Domain=$domain")
                    if (cookie["secure"] == true) builder.append("; Secure")
                    if (cookie["httpOnly"] == true) builder.append("; HttpOnly")
                    if (expires != null) builder.append("; Expires=$expires")
                    when ((cookie["sameSite"] as? String)?.lowercase()) {
                        "lax" -> builder.append("; SameSite=Lax")
                        "strict" -> builder.append("; SameSite=Strict")
                        "none" -> builder.append("; SameSite=None")
                    }
                    CookieManager.getInstance()
                        .setCookie("$scheme://$domain$path", builder.toString())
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
                    val scheme = if (payload["secure"] == true) "https" else "http"
                    CookieManager.getInstance().setCookie(
                        "$scheme://$domain$path",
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
                val decoded: Map<String, Any?>? =
                    (payload["entries"] as? Map<*, *>)?.entries?.associate {
                        it.key.toString() to it.value
                    } ?: (payload["entriesJson"] as? String)?.let {
                        try {
                            JSONObject(it).toMap()
                        } catch (error: JSONException) {
                            null
                        }
                    }
                if (decoded == null) {
                    reject(result, "invalidRequest", "entries is not a JSON object")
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
        else -> return false
    }
    return true
}

internal fun WebViewHost.storageArea(payload: Map<String, Any?>): String =
    if (payload["area"] == "session") "sessionStorage" else "localStorage"

internal fun WebViewHost.storageObject(area: String): String =
    if (area == "session") "sessionStorage" else "localStorage"

internal fun WebViewHost.rfc1123(iso: String?): String? {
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

internal fun WebViewHost.originOfUrl(url: String?): String? {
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

/**
 * Reads [area] of [origin]. The live view answers when it is already on
 * the origin; otherwise a temporary view loads the origin (the app-wide
 * WebView data directory is shared, so it sees the same local storage).
 */
internal fun WebViewHost.readOriginStorage(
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
