package dev.zuraffa.zuraffa_webview

import android.net.Uri
import java.io.File
import java.net.InetAddress
import java.net.ServerSocket
import java.net.Socket
import java.util.concurrent.ArrayBlockingQueue
import java.util.concurrent.ExecutorService
import java.util.concurrent.RejectedExecutionHandler
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit

/** A loopback static-file HTTP server, the Android peer of the macOS one. */
internal class LocalhostServer(val root: File, port: Int) {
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

