package com.hankaya.mika.platformInterface

import DeviceInfoModel
import DeviceInfoService
import android.os.Build
import com.hankaya.mika.App
import com.hankaya.mika.utils.AppSetting
import com.hankaya.mika.utils.ChannelUtil

class DeviceInfoServiceHandle : DeviceInfoService {
    override fun getDeviceInfo(): DeviceInfoModel {

        val osVersion: String? = Build.DEVICE
        val model: String? = Build.BRAND
        val androidId: String? = ChannelUtil.getAndroidId(App.context)
        val oaid: String? = AppSetting.oaid
        val idfa: String? = null
        val idfv: String? = null
        val appid: String? = App.context.packageName
        val channel: String? = ChannelUtil.getChannel(App.context)
        val versionName: String? = ChannelUtil.getAppVersionName(App.context)
        val versionCode: String? = ChannelUtil.getAppVersionCode(App.context).toString()
        val model1 = DeviceInfoModel(
            osVersion,
            model,
            androidId,
            oaid,
            idfa,
            idfv,
            appid,
            channel,
            versionName,
            versionCode
        );
        return model1;
    }

}