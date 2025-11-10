package com.hankaya.mika.utils

import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.provider.Settings
import android.text.TextUtils
import com.bytedance.hume.readapk.HumeSDK
import com.tencent.vasdolly.helper.ChannelReaderUtil

object ChannelUtil {

    private var channel: String? = null

    fun getChannel(ctx: Context): String {
        //channel为全局的变量
        if (channel != null) {
            return channel!!
        }
        //获取腾讯多渠道打包的渠道号，如果需要默认渠道号，可修改后边空字符串为默认渠道号
        var channelName = ChannelReaderUtil.getChannel(ctx)
        if (channelName.isNullOrBlank()) {
            channel = "huawei"
            return channel!!
        }
        //这个是头条分包需要的，如果不需要头条分包，这部分可删除
        if ("td".equals(channelName, true)) {
            val tdChannel = HumeSDK.getChannel(ctx)
            if (!tdChannel.isNullOrBlank()) {
                channel = tdChannel
                return tdChannel
            }
        }
        channel = channelName
        return channelName
    }

    /**
     * 获取AndroidID
     */
    fun getAndroidId(context: Context): String {
        val ret = try {
            val cr = context.contentResolver
            val aid = Settings.System.getString(
                cr,
                Settings.Secure.ANDROID_ID
            )
            if (TextUtils.isEmpty(aid)) {
                ""
            } else aid
        } catch (e: Exception) {
            ""
        }
        return ret
    }

    fun getAppVersionName(context: Context): String {
        return try {
            val packageInfo = context.packageManager.getPackageInfo(context.packageName, 0)
            packageInfo.versionName ?: ""
        } catch (e: PackageManager.NameNotFoundException) {
            "Unknown"
        }
    }

    fun getAppVersionCode(context: Context): Int {
        return try {
            val packageInfo = context.packageManager.getPackageInfo(context.packageName, 0)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                packageInfo.longVersionCode.toInt()
            } else {
                packageInfo.versionCode
            }
        } catch (e: PackageManager.NameNotFoundException) {
            -1
        }
    }
}