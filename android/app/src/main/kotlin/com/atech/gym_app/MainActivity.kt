package com.atech.gym_app

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.provider.DocumentsContract
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * FlutterFragmentActivity: the `health` plugin needs it for the Health
 * Connect permission screen. The "gym/platform" channel opens another app
 * (Fitbit, Renpho), lets the user pick a file (Renpho CSV) and a backup
 * folder, and writes the weekly backup into that folder (Storage Access
 * Framework, persisted permission), without extra packages.
 */
class MainActivity : FlutterFragmentActivity() {
    private var pendingPick: MethodChannel.Result? = null
    private var pendingFolder: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "gym/platform")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "openApp" -> {
                        val pkg = call.arguments as? String
                        val launch = pkg?.let { packageManager.getLaunchIntentForPackage(it) }
                        if (launch == null) {
                            result.success(false)
                        } else {
                            startActivity(launch)
                            result.success(true)
                        }
                    }
                    "pickTextFile" -> {
                        if (pendingPick != null) {
                            result.error("busy", "A file picker is already open", null)
                        } else {
                            pendingPick = result
                            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                                addCategory(Intent.CATEGORY_OPENABLE)
                                type = "*/*"
                            }
                            @Suppress("DEPRECATION")
                            startActivityForResult(intent, PICK_FILE)
                        }
                    }
                    "pickFolder" -> {
                        if (pendingFolder != null) {
                            result.error("busy", "A folder picker is already open", null)
                        } else {
                            pendingFolder = result
                            @Suppress("DEPRECATION")
                            startActivityForResult(Intent(Intent.ACTION_OPEN_DOCUMENT_TREE), PICK_FOLDER)
                        }
                    }
                    "folderWritable" -> {
                        val uri = (call.arguments as? String)?.let(Uri::parse)
                        result.success(
                            uri != null && contentResolver.persistedUriPermissions.any {
                                it.uri == uri && it.isWritePermission
                            }
                        )
                    }
                    "writeFile" -> {
                        val tree = Uri.parse(call.argument<String>("folder")!!)
                        val name = call.argument<String>("name")!!
                        val mime = call.argument<String>("mime")!!
                        val bytes = call.argument<ByteArray>("bytes")!!
                        // Off the UI thread; the zip is small, but storage can be slow.
                        Thread {
                            try {
                                val parent = DocumentsContract.buildDocumentUriUsingTree(
                                    tree, DocumentsContract.getTreeDocumentId(tree)
                                )
                                val doc = DocumentsContract.createDocument(
                                    contentResolver, parent, mime, name
                                ) ?: throw IllegalStateException("Could not create $name")
                                contentResolver.openOutputStream(doc)!!.use { it.write(bytes) }
                                runOnUiThread { result.success(true) }
                            } catch (e: Exception) {
                                runOnUiThread { result.error("write_failed", e.message, null) }
                            }
                        }.start()
                    }
                    else -> result.notImplemented()
                }
            }
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        @Suppress("DEPRECATION")
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == PICK_FOLDER) {
            onFolderPicked(resultCode, data)
            return
        }
        if (requestCode != PICK_FILE) return
        val result = pendingPick ?: return
        pendingPick = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return
        }
        try {
            val bytes = contentResolver.openInputStream(uri)?.use { it.readBytes() }
            result.success(bytes?.toString(Charsets.UTF_8))
        } catch (e: Exception) {
            result.error("read_failed", e.message, null)
        }
    }

    private fun onFolderPicked(resultCode: Int, data: Intent?) {
        val result = pendingFolder ?: return
        pendingFolder = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return
        }
        try {
            // Keep access across restarts, so the weekly backup can write.
            contentResolver.takePersistableUriPermission(
                uri,
                Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION
            )
            // "primary:Documents/Gym" → "Documents/Gym"
            val name = DocumentsContract.getTreeDocumentId(uri).substringAfter(':')
            result.success(mapOf("uri" to uri.toString(), "name" to name.ifEmpty { "Internal storage" }))
        } catch (e: Exception) {
            result.error("folder_failed", e.message, null)
        }
    }

    companion object {
        private const val PICK_FILE = 4711
        private const val PICK_FOLDER = 4712
    }
}
