package dev.zuraffa.zuraffa_webview

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.pdf.PdfDocument
import android.print.PrintAttributes
import android.print.PrintManager
import android.util.Base64
import android.view.View
import android.webkit.WebView
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.io.File
import org.json.JSONException
import org.json.JSONObject

internal fun WebViewHost.handlePrintOp(
    op: String,
    payload: Map<String, Any?>,
    result: MethodChannel.Result,
): Boolean {
    when (op) {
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
        else -> return false
    }
    return true
}

/** Gives a headless WebView the size the print adapter renders at. */
internal fun WebViewHost.layoutForPrint(webView: WebView) {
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
internal fun WebViewHost.renderPdf(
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
internal fun WebViewHost.awaitFind(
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

internal fun WebViewHost.settleFind(id: String, pending: PendingFind?) {
    if (pending == null) return
    val count = findCounts[id] ?: 0
    val active = findActive[id] ?: 0
    pending.result.success(ok(mapOf(
        "query" to (pending.query ?: findQueries[id] ?: ""),
        "matchCount" to count,
        "activeIndex" to if (count == 0) -1 else minOf(active, count - 1))))
}

internal fun WebViewHost.drawWebView(webView: WebView, payload: Map<String, Any?>): Bitmap? {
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

/** One find call held until `onFindResultReceived` reports the final count. */
internal data class PendingFind(
        val token: Int,
        val query: String?,
        val result: MethodChannel.Result,
    )
