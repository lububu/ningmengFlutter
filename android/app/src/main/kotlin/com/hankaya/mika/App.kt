package com.hankaya.mika

import android.app.ActivityManager
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Process
import android.util.Log
import androidx.annotation.RequiresApi
import io.rong.push.PushEventListener
import io.rong.push.PushType
import io.rong.push.RongPushPlugin
import io.rong.push.notification.PushNotificationMessage
import com.baidu.mapapi.base.BmfMapApplication


/**
 * @author zc
 * @desc application
 * @time 6/21/21 8:00 PM
 **/
class App : BmfMapApplication() {
    companion object {
        lateinit var context: Context
    }

    @RequiresApi(Build.VERSION_CODES.CUPCAKE)
    fun getCurProcessName(context: Context): String? {
        val pid = Process.myPid()
        val activityManager =
            context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        for (appProcess in activityManager
            .runningAppProcesses) {
            if (appProcess.pid == pid) {
                return appProcess.processName
            }
        }
        return null
    }

    private val TAG = "App"
    override fun onCreate() {
        super.onCreate()
        Log.d(TAG, "onCreate: ${getCurProcessName(this)}")
        context = this;
        RongPushPlugin.init(this);
        io.rong.push.RongPushClient.setPushEventListener(object :
            PushEventListener {
            override fun preNotificationMessageArrived(
                context: Context?,
                pushType: PushType?,
                notificationMessage: PushNotificationMessage?
            ): Boolean {

                Log.d(TAG, "preNotificationMessageArrived: ")
                return true;
            }

            override fun afterNotificationMessageArrived(
                context: Context?,
                pushType: PushType?,
                notificationMessage: PushNotificationMessage?
            ) {
            }

            override fun onNotificationMessageClicked(
                context: Context,
                pushType: PushType?,
                notificationMessage: PushNotificationMessage?
            ): Boolean {

                Log.d(
                    TAG,
                    "onNotificationMessageClicked: ${pushType?.toString()}  ${notificationMessage?.toString()}"
                )

                val launch =
                    packageManager.getLaunchIntentForPackage(packageName)
                val intent = Intent(Intent.ACTION_MAIN)
                intent.addCategory(Intent.CATEGORY_LAUNCHER)
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                intent.putExtra("push_data", notificationMessage)
                intent.component = launch?.component
                context.startActivity(intent);
                return true;
            }

            override fun onThirdPartyPushState(
                pushType: PushType?,
                action: String?,
                resultCode: Long
            ) {
            }

            override fun onTokenReceived(pushType: PushType?, token: String?) {
            }

            override fun onTokenReportResult(
                reportType: PushType?,
                code: Int,
                finalType: PushType?,
                finalToken: String?
            ) {
            }

        })
    }

}