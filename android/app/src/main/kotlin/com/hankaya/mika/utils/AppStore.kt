package com.hankaya.mika.utils

import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.widget.Toast
import java.util.Locale

/**
 * 跳转华为、小米、oppo、vivo的应用市场详情
 */
object AppStore {

    fun jumpToStore(context: Context) {
        val packageName = context.packageName
        val manufacturer = Build.MANUFACTURER.lowercase(Locale.getDefault())
        var intent:Intent? = null
        when(manufacturer){
            "huawei"-> {
                intent = Intent("com.huawei.appmarket.intent.action.AppDetail")
                intent.setPackage("com.huawei.appmarket")
                intent.putExtra("APP_PACKAGENAME", packageName)
            }
            "xiaomi" -> {
                val uri = Uri.parse("https://app.mi.com/details?id=$packageName")
                intent = Intent(Intent.ACTION_VIEW, uri)
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            "oppo" -> {
                /*val uri = Uri.parse("market://details?id=$packageName")
                intent = Intent(Intent.ACTION_VIEW, uri)
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                intent.setPackage("com.oppo.market")*/
                val oppoPackages = arrayOf("com.oppo.market", "com.heytap.market")

                for (pkg in oppoPackages) {
                    intent = context.packageManager.getLaunchIntentForPackage(pkg)
                }

            }
            "vivo" -> {
                /*val uri = Uri.parse("market://details?id=$packageName")
                intent = Intent(Intent.ACTION_VIEW, uri)
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                intent.setPackage("com.bbk.appstore")*/
                intent = context.packageManager.getLaunchIntentForPackage("com.bbk.appstore")
            }
        }
        try {
            context.startActivity(intent)
        } catch (e: ActivityNotFoundException) {
            Toast.makeText(context, "无法打开应用市场", Toast.LENGTH_SHORT).show()
        }
    }

}