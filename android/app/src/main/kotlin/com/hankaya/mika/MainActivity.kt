package com.hankaya.mika

import AdCallback
import AdInterface
import DeviceInfoService
import android.content.ActivityNotFoundException
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.text.TextUtils
import android.util.Log
import android.widget.Toast
import com.getkeepsafe.relinker.BuildConfig
import com.hankaya.mika.platformInterface.AdHandle
import com.hankaya.mika.platformInterface.DeviceInfoServiceHandle
import com.hankaya.mika.utils.AppSetting
import com.hankaya.mika.utils.AppStore
import com.hankaya.mika.utils.ChannelUtil
import com.hankaya.mika.utils.Constants
import com.hankaya.mika.utils.GromoreUtil
import com.umeng.commonsdk.UMConfigure
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.rong.push.notification.PushNotificationMessage


class MainActivity : FlutterActivity() {

    private var isCallback = false;
    private val TAG = "MainActivity"
    private var pushNotificationMessage: PushNotificationMessage? = null
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        UMConfigure.setLogEnabled(BuildConfig.DEBUG)
        UMConfigure.preInit(this, Constants.UMENG_APP_KEY, ChannelUtil.getChannel(this))
        GromoreUtil.initMediationAdSdk()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            pushNotificationMessage =
                intent.getParcelableExtra("push_data", PushNotificationMessage::class.java)
        } else {
            pushNotificationMessage =
                intent.getParcelableExtra("push_data") as? PushNotificationMessage

        }
        io.rong.push.RongPushClient.clearAllPushNotifications(this)

    }


    override fun onSaveInstanceState(outState: Bundle) {
        super.onSaveInstanceState(outState)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        Log.d(TAG, "onCreate------ onNewIntent: ${intent.data}  ${intent.extras}")
    }

    fun initAfterAgreement() {
        UMConfigure.init(
            context,
            Constants.UMENG_APP_KEY,
            ChannelUtil.getChannel(this),
            UMConfigure.DEVICE_TYPE_PHONE,
            Constants.UMENG_APP_SECRET
        )
        UMConfigure.getOaid(this) {
            AppSetting.oaid = it;
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        android.util.Log.d(TAG, "configureFlutterEngine: ")
        flutterEngine?.dartExecutor?.binaryMessenger?.let {
            DeviceInfoService.setUp(
                it,
                DeviceInfoServiceHandle()
            )
            AdInterface.setUp(
                it,
                AdHandle(this)
            )
            GromoreUtil.adCallback = AdCallback(it);
        }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "plugins.flutter.mika/appinfo")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getAppInfo" -> {
                        isCallback = false
                        val map = HashMap<String, Any>()
                        map["_appid"] = packageName
                        try {
                            val info = packageManager.getPackageInfo(
                                packageName,
                                PackageManager.GET_GIDS
                            )
                            map["_version"] =
                                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                                    "${info.longVersionCode}"
                                } else {
                                    "${info.versionCode}"
                                }
                            map["_version_name"] = info.versionName ?: ""
                        } catch (e: Exception) {
                            map["_version"] = "1"
                            map["_version_name"] = "0.1.0"
                        }
                        map["_android_id"] = ChannelUtil.getAndroidId(this)
                        map["_channel"] = ChannelUtil.getChannel(this)
                        map["_model"] = Build.BRAND + "_" + Build.MODEL
                        val oaid = AppSetting.oaid;
                        if (!TextUtils.isEmpty(oaid)) {
                            map["_oaid"] = oaid
                        }
                        if (!isCallback) {
                            result.success(map)
                            isCallback = true
                        }
                    }

                    "getAppAction" -> {
                        if (pushNotificationMessage == null) {
                            result.success(null);
                            return@setMethodCallHandler
                        }
                        val map = HashMap<String, Any?>()

                        map["action"] = pushNotificationMessage?.conversationType.toString();
                        map["extra"] = HashMap<String, Any?>().apply {
                            put("targetId", pushNotificationMessage?.targetId)
                        }
                        pushNotificationMessage = null
                        result.success(map)
                    }

                    else -> {

                        result.notImplemented()
                    }
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "plugins.flutter.wuya/social")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "authorize" -> {
                        val plat = call.argument<String>("platform") ?: ""
                        Log.e("authorize", "start authorize $plat")
                    }

                    "scoreApp" -> {
                        scoreApp()
                    }

                    "permissionSettings" -> {
                        permissionSettings()
                    }

                    else -> {
                        result.notImplemented()
                    }
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "plugins.flutter.mika/ttad")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getTTADInfo" -> {
                        val codeId = call.argument<String>("codeId")


                    }
                    //同意隐私政策
                    "agreePrivacy" -> {
                        val agree = call.argument<Boolean>("agree") ?: true;
                        Log.d(TAG, "configureFlutterEngine: ${agree}")
                        AppSetting.agreementPrivacy = agree;
                        GromoreUtil.initMediationAdSdk()
                        initAfterAgreement()
                    }

                    //跳转应用市场
                    "launchAndroidAppStore" -> {
                        AppStore.jumpToStore(context)
                    }

                    else -> result.notImplemented()
                }
            }
    }

    private fun permissionSettings() {
        try {
            val intent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
            val uri: Uri = Uri.fromParts("package", packageName, null)
            intent.data = uri
            startActivity(intent)
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }


    private fun scoreApp() {
        try {
            val uri = Uri.parse("market://details?id=${packageName}")
            val intent = Intent(Intent.ACTION_VIEW, uri)
            startActivity(intent)
        } catch (e: ActivityNotFoundException) {
            Toast.makeText(applicationContext, "尚未安装应用市场，无法评分", Toast.LENGTH_SHORT)
                .show()
            e.printStackTrace()
        }
    }


}