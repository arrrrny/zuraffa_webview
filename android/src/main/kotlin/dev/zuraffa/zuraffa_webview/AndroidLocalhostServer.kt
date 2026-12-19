package dev.zuraffa.zuraffa_webview

import android.net.Uri
import java.io.File
import java.net.InetAddress
import java.net.ServerSocket
import java.net.Socket

/** A loopback static-file HTTP server, the Android peer of the macOS one. */
internal class LocalhostServer(val root: File, port: Int) {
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
