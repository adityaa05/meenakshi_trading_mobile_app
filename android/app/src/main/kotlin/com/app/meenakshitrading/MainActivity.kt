package com.app.meenakshitrading


import android.content.ContentValues
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.OutputStream

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.meenakshitrading/native_methods"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            if (call.method == "getSdkInt") {
                result.success(Build.VERSION.SDK_INT) // ✅ returns actual Android SDK int
            }
            else if (call.method == "saveFile") {
                    val name = call.argument<String>("name")
                    val bytes = call.argument<ByteArray>("bytes")

                    if (name == null || bytes == null) {
                        result.error("INVALID_ARGS", "Missing name or bytes", null)
                        return@setMethodCallHandler
                    }

                    try {
                        val resolver = contentResolver
                        val contentValues = ContentValues().apply {
                            put(MediaStore.Downloads.DISPLAY_NAME, name)
                            put(MediaStore.Downloads.MIME_TYPE, "application/pdf")
                            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                                put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS)
                            }
                        }

                        val uri = resolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, contentValues)
                        if (uri != null) {
                            val out: OutputStream? = resolver.openOutputStream(uri)
                            out?.use { it.write(bytes) }
                            result.success(true)
                        } else {
                            result.error("FAILED", "Could not create file", null)
                        }
                    } catch (e: Exception) {
                        result.error("ERROR", e.message, null)
                    }
                }            
             else {
                result.notImplemented()
            }
        }
    }
}

