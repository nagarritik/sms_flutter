package com.ritiknagar.sms_flutter

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.pm.PackageManager
import android.telephony.SmsManager
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import io.flutter.plugin.common.PluginRegistry

/** SmsFlutterPlugin */
class SmsFlutterPlugin : FlutterPlugin, MethodCallHandler, ActivityAware, PluginRegistry.RequestPermissionsResultListener {

    private lateinit var channel: MethodChannel
    private var context: Context? = null
    private var activity: Activity? = null
    private var permissionResultParam: Result? = null
    private val SMS_PERMISSION_CODE = 8675

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        context = flutterPluginBinding.applicationContext
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "sms_flutter")
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "hasPermission" -> {
                result.success(hasSmsPermission())
            }
            "requestPermission" -> {
                if (hasSmsPermission()) {
                    result.success(true)
                } else {
                    val act = activity
                    if (act != null) {
                        permissionResultParam = result
                        ActivityCompat.requestPermissions(act, arrayOf(Manifest.permission.SEND_SMS), SMS_PERMISSION_CODE)
                    } else {
                        result.error("NO_ACTIVITY", "Activity is not available", null)
                    }
                }
            }
            "sendSms" -> {
                if (!hasSmsPermission()) {
                    result.error("NO_PERMISSION", "SMS permission is not granted", null)
                    return
                }
                val address = call.argument<String>("address")
                val message = call.argument<String>("message")
                
                if (address == null || message == null) {
                    result.error("INVALID_ARGUMENTS", "Address and message are required", null)
                    return
                }
                
                try {
                    val smsManager: SmsManager = if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.S) {
                        context?.getSystemService(SmsManager::class.java) ?: SmsManager.getDefault()
                    } else {
                        SmsManager.getDefault()
                    }

                    // Handle long messages
                    val parts = smsManager.divideMessage(message)
                    if (parts.size > 1) {
                        smsManager.sendMultipartTextMessage(address, null, parts, null, null)
                    } else {
                        smsManager.sendTextMessage(address, null, message, null, null)
                    }
                    result.success(true)
                } catch (e: Exception) {
                    result.error("SEND_ERROR", "Failed to send SMS: ${e.message}", null)
                }
            }
            else -> {
                result.notImplemented()
            }
        }
    }

    private fun hasSmsPermission(): Boolean {
        return context?.let {
            ContextCompat.checkSelfPermission(it, Manifest.permission.SEND_SMS) == PackageManager.PERMISSION_GRANTED
        } ?: false
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray): Boolean {
        if (requestCode == SMS_PERMISSION_CODE) {
            val granted = grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED
            if (permissionResultParam != null) {
                permissionResultParam?.success(granted)
                permissionResultParam = null
            }
            return true
        }
        return false
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        context = null
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding.activity
        binding.addRequestPermissionsResultListener(this)
    }

    override fun onDetachedFromActivityForConfigChanges() {
        activity = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        activity = binding.activity
        binding.addRequestPermissionsResultListener(this)
    }

    override fun onDetachedFromActivity() {
        activity = null
    }
}
