package com.hankaya.mika.platformInterface

import AdInterface
import AdModel
import android.app.Activity
import android.view.ViewGroup
import android.widget.FrameLayout
import com.hankaya.mika.utils.GromoreUtil

class AdHandle(var activity: Activity) : AdInterface {
    override fun showAd(adModel: AdModel) {
        if (adModel.adId?.isNotEmpty() == true) {

            if (adModel.adType?.toInt() == 1) {
                GromoreUtil.showSplashAd(activity,  adModel)
                return;
            }

            GromoreUtil.showVideoAd(
                activity,
                adModel
            )
        }
    }
}