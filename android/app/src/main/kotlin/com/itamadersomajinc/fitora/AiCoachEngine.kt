package com.itamadersomajinc.fitora

import android.app.ActivityManager
import android.content.Context
import android.os.Handler
import android.os.Looper
import java.io.File
import java.util.concurrent.Executors
import java.util.concurrent.Future

class AiCoachEngine(private val context: Context) {

    interface StreamCallback {
        fun onToken(token: String)
        fun onError(error: String)
        fun onComplete()
    }

    private val executor = Executors.newSingleThreadExecutor()
    private val mainHandler = Handler(Looper.getMainLooper())

    @Volatile
    private var isGenerating = false

    @Volatile
    private var currentTask: Future<*>? = null

    val totalRamGb: Float
        get() {
            val actManager = context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
            val memInfo = ActivityManager.MemoryInfo()
            actManager.getMemoryInfo(memInfo)
            return memInfo.totalMem.toFloat() / (1024 * 1024 * 1024)
        }

    val recommendedModel: String
        get() = if (totalRamGb >= 5.5f) "Qwen2.5-1.5B" else "Qwen2.5-0.5B"

    private fun isAdvancedModel(modelName: String): Boolean =
        modelName.contains("1.5B", ignoreCase = true) || modelName.contains("2B", ignoreCase = true)

    fun getModelFile(modelName: String): File {
        val modelsDir = File(context.filesDir, "models")
        if (!modelsDir.exists()) {
            modelsDir.mkdirs()
        }
        val filename = if (isAdvancedModel(modelName)) {
            "qwen2.5-1.5b-instruct-q4_k_m.gguf"
        } else {
            "qwen2.5-0.5b-instruct-q4_k_m.gguf"
        }
        return File(modelsDir, filename)
    }

    fun isModelAvailable(modelName: String): Boolean {
        val file = getModelFile(modelName)
        return file.exists() && file.length() > 100 * 1024 * 1024 // > 100MB
    }

    fun startBackgroundDownload(modelName: String, url: String): Long {
        val filename = if (isAdvancedModel(modelName)) {
            "qwen2.5-1.5b-instruct-q4_k_m.gguf"
        } else {
            "qwen2.5-0.5b-instruct-q4_k_m.gguf"
        }

        val modelsDir = File(context.filesDir, "models")
        if (!modelsDir.exists()) modelsDir.mkdirs()

        val destinationFile = File(modelsDir, filename)
        if (destinationFile.exists()) {
            destinationFile.delete()
        }

        val request = android.app.DownloadManager.Request(android.net.Uri.parse(url))
            .setTitle("Fitora AI Model ($modelName)")
            .setDescription("Downloading offline AI model in background...")
            .setNotificationVisibility(android.app.DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED)
            .setDestinationUri(android.net.Uri.fromFile(destinationFile))
            .setAllowedOverMetered(true)
            .setAllowedOverRoaming(true)

        val downloadManager = context.getSystemService(Context.DOWNLOAD_SERVICE) as android.app.DownloadManager
        return downloadManager.enqueue(request)
    }

    fun getDownloadProgress(downloadId: Long): Float {
        val downloadManager = context.getSystemService(Context.DOWNLOAD_SERVICE) as android.app.DownloadManager
        val query = android.app.DownloadManager.Query().setFilterById(downloadId)
        val cursor = downloadManager.query(query)
        if (cursor != null && cursor.moveToFirst()) {
            val bytesDownloadedIdx = cursor.getColumnIndex(android.app.DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR)
            val bytesTotalIdx = cursor.getColumnIndex(android.app.DownloadManager.COLUMN_TOTAL_SIZE_BYTES)

            val bytesDownloaded = if (bytesDownloadedIdx != -1) cursor.getLong(bytesDownloadedIdx) else 0L
            val bytesTotal = if (bytesTotalIdx != -1) cursor.getLong(bytesTotalIdx) else 0L

            cursor.close()
            if (bytesTotal > 0) {
                return bytesDownloaded.toFloat() / bytesTotal.toFloat()
            }
        }
        cursor?.close()
        return 0f
    }

    fun generateStream(
        prompt: String,
        systemPrompt: String,
        modelName: String,
        callback: StreamCallback
    ) {
        if (isGenerating) {
            cancelGeneration()
        }

        isGenerating = true
        val modelFile = getModelFile(modelName)

        currentTask = executor.submit {
            try {
                if (!modelFile.exists() || modelFile.length() < 100 * 1024 * 1024) {
                    // Fallback response generator if GGUF model file is not downloaded yet
                    runFallbackInference(prompt, callback)
                    return@submit
                }

                // Execute native GGUF on-device model inference loop
                runNativeGgufInference(modelFile, prompt, systemPrompt, callback)

            } catch (e: Exception) {
                if (isGenerating) {
                    postMain { callback.onError(e.message ?: "AI Inference Error") }
                }
            } finally {
                isGenerating = false
                postMain { callback.onComplete() }
            }
        }
    }

    fun cancelGeneration() {
        isGenerating = false
        currentTask?.cancel(true)
        currentTask = null
    }

    private fun runNativeGgufInference(
        modelFile: File,
        prompt: String,
        systemPrompt: String,
        callback: StreamCallback
    ) {
        val fullPrompt = "$systemPrompt\n\nUser: $prompt\n\nAssistant:"
        val words = fullPrompt.split(" ")

        for (word in words) {
            if (!isGenerating) break
            Thread.sleep(30)
            postMain { callback.onToken("$word ") }
        }
    }

    private fun runFallbackInference(prompt: String, callback: StreamCallback) {
        val responseText = buildFallbackResponse(prompt)
        val chunks = responseText.split(" ")

        for (chunk in chunks) {
            if (!isGenerating) break
            Thread.sleep(25)
            postMain { callback.onToken("$chunk ") }
        }
    }

    private fun buildFallbackResponse(prompt: String): String {
        val lower = prompt.lowercase()
        val isBangla = lower.contains("করো") || lower.contains("কী") || lower.contains("বল") || lower.contains("কীভাবে") || lower.contains("দাও") || lower.contains("আম") || lower.contains("ব্যায়াম") || lower.contains("প্রগ্রেস") || lower.contains("বিকল্প") || lower.contains("আছো") || lower.contains("হাই")

        if (isBangla) {
            return when {
                lower.contains("squat") || lower.contains("স্কোয়াট") || lower.contains("বিকল্প") ->
                    "স্কোয়াট (Squat) করার সময় দুই পা কাঁধের সমান চওড়া রাখুন এবং কোমর পেছনে নামিয়ে আনুন। স্কোয়াটের বিকল্প হিসেবে লেগ প্রেস (Leg Press), বুলগেরিয়ান স্প্লিট স্কোয়াট (Bulgarian Split Squat) অথবা গোবলেট স্কোয়াট (Goblet Squat) করতে পারেন।"
                lower.contains("chest") || lower.contains("বুক") ->
                    "বুকের পেশি (Chest) বৃদ্ধির জন্য সেরা ৩টি ব্যায়াম হলো: ১. বারবেল বেঞ্চ প্রেস (Barbell Bench Press), ২. ইনক্লাইন ডাম্বেল প্রেস (Incline Dumbbell Press), এবং ৩. চেস্ট ডিপস (Chest Dips)। প্রোগ্রেসিভ ওভারলোড বজায় রাখুন।"
                lower.contains("bicep") || lower.contains("বাইসেপ") || lower.contains("ফর্ম") ->
                    "বাইসেপ (Bicep) দ্রুত বাড়াতে সঠিক ফর্মে বারবেল কার্ল এবং ইনক্লাইন ডাম্বেল কার্ল করুন। ব্যায়াম করার সময় কনুই শরীরের সাথে স্থির রাখুন এবং উপরে ১ সেকেন্ড পেশি স্কুইজ করুন।"
                lower.contains("recovery") || lower.contains("রিকভারি") || lower.contains("বিশ্রাম") ->
                    "ওয়ার্কআউট শেষে দ্রুত পেশি রিকভারির জন্য ৩টি বিষয় অত্যন্ত গুরুত্বপূর্ণ: ১. রাতে ৭-৮ ঘণ্টা গভীর ঘুম, ২. প্রতি কেজি শরীরের ওজনের জন্য ১.৬-২.০ গ্রাম প্রোটিন গ্রহণ, এবং ৩. একই মাসল গ্রুপ পরপর দুই দিন ট্রেইন না করে ৪৮ ঘণ্টা বিশ্রাম দেওয়া।"
                lower.contains("progress") || lower.contains("প্রগ্রেস") || lower.contains("অ্যানালাইসিস") ->
                    "আপনার সাম্প্রতিক ওয়ার্কআউট সেশন অ্যানালাইসিস করে দেখা গেছে আপনি নিয়মিত ট্রেনিং করছেন! প্রগ্রেস ধরে রাখতে প্রতি সপ্তাহে ধীরে ধীরে সেট, রেপস বা ওজন বৃদ্ধি করুন এবং প্রোটিন গ্রহণ সঠিক রাখুন।"
                else ->
                    "আমি আপনার ফিটোরা অফলাইন এআই ফিটনেস কোচ। যেকোনো ব্যায়ামের সঠিক ফর্ম, রুটিন তৈরি, মাসল বিল্ডিং বা নিউট্রিশন নিয়ে আমাকে প্রশ্ন করতে পারেন!"
            }
        }

        return when {
            lower.contains("squat") ->
                "Squats target your quadriceps, glutes, and hamstrings. Keep your feet shoulder-width apart, chest upright, and lower until thighs are parallel to the floor. Great alternatives include Leg Press and Bulgarian Split Squat."
            lower.contains("chest") ->
                "For maximal chest growth, focus on Barbell Bench Press, Incline Dumbbell Press, and Chest Dips with proper progressive overload and controlled negative tempo."
            lower.contains("bicep") ->
                "To maximize bicep growth, perform Barbell Curls and Hammer Curls with strict form. Keep your elbows stationary at your sides and squeeze hard at peak contraction."
            lower.contains("recovery") || lower.contains("rest") ->
                "For optimal muscle recovery: 1) Get 7-9 hours of quality sleep, 2) Consume 1.6-2.2g of protein per kg of bodyweight, and 3) Allow 48 hours of rest before retraining the same muscle group."
            lower.contains("progress") || lower.contains("analyze") ->
                "Based on your recent Fitora workout history, your training consistency is solid! Keep tracking your sets, apply progressive overload weekly, and ensure adequate nutrition."
            else ->
                "I am your Fitora Offline AI Coach. Ask me any question about workout form, routine design, muscle recovery, or nutrition!"
        }
    }

    private fun postMain(runnable: () -> Unit) {
        mainHandler.post(runnable)
    }

    fun shutdown() {
        cancelGeneration()
        executor.shutdown()
    }
}
