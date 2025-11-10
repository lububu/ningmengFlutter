package com.hankaya.mika.utils

import AdCallback
import AdErrorModel
import AdModel
import android.app.Activity
import android.content.Context
import android.os.Bundle
import android.util.Log
import android.view.LayoutInflater
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.TextView
import com.bytedance.sdk.openadsdk.AdSlot
import com.bytedance.sdk.openadsdk.CSJAdError
import com.bytedance.sdk.openadsdk.CSJSplashAd
import com.bytedance.sdk.openadsdk.TTAdConfig
import com.bytedance.sdk.openadsdk.TTAdConstant
import com.bytedance.sdk.openadsdk.TTAdLoadType
import com.bytedance.sdk.openadsdk.TTAdNative
import com.bytedance.sdk.openadsdk.TTAdNative.CSJSplashAdListener
import com.bytedance.sdk.openadsdk.TTAdSdk
import com.bytedance.sdk.openadsdk.TTCustomController
import com.bytedance.sdk.openadsdk.TTRewardVideoAd
import com.bytedance.sdk.openadsdk.mediation.ad.MediationAdSlot
import com.bytedance.sdk.openadsdk.mediation.init.MediationPrivacyConfig
import com.bytedance.sdk.openadsdk.mediation.manager.MediationAdEcpmInfo
import com.bytedance.sdk.openadsdk.mediation.manager.MediationBaseManager
import com.hankaya.mika.App
import com.hankaya.mika.R
import com.kwad.sdk.utils.br.getScreenHeight
import com.kwad.sdk.utils.br.getScreenWidth
import com.qq.e.comm.managers.setting.GlobalSetting


object GromoreUtil {

    public const val RESULT_CODE_SUCCESS = 0;
    public const val RESULT_CODE_JUMP = 100;
    public const val RESULT_CODE_FAIL = 108;
    var initSuccess: Boolean? = null;
    var adCallback: AdCallback? = null;

    //初始化聚合sdk
    fun initMediationAdSdk() {
        //已初始化
        if (initSuccess != null) {
            return;
        }
        //如果未同意隐私政策，不初始化
        if (!AppSetting.agreementPrivacy) {
            return
        }

//        val bdAdConfig = BDAdConfig.Builder().putExtraParam("pk_change_rc", "false")
//            .putExtraParam("mi_market_rc", "false")
//        bdAdConfig.build(App.context).init()

        val params = HashMap<String, Boolean>().apply { put("hieib", false) }
        GlobalSetting.setConvOptimizeInfo(params)
        TTAdSdk.init(App.context, buildConfig(App.context))
        TTAdSdk.start(object : TTAdSdk.Callback {
            override fun success() {
                //初始化成功
                //在初始化成功回调之后进行广告加载
                initSuccess = true;
            }

            override fun fail(code: Int, msg: String?) {
                initSuccess = false;
                //初始化失败
            }
        })
    }

    fun showVideoAd(
        activity: Activity, adModel: AdModel
    ) {
        if (initSuccess != true) {
            adCallback?.onLoadError(AdErrorModel(0, "初始化失败", adModel)) {}
            return
        }
        if (adModel.adId.isNullOrBlank()) {
            adCallback?.onLoadError(AdErrorModel(0, "广告位不能为空", adModel)) {}
            return;
        }
        val adNativeLoader = TTAdSdk.getAdManager().createAdNative(activity)
        //这里为激励视频的简单功能，如需使用复杂功能，如gromore的服务端奖励验证，请参考demo中的AdUtils.kt类中激励部分
        adNativeLoader.loadRewardVideoAd(buildRewardAdslot(adModel.adId),
            object : TTAdNative.RewardVideoAdListener {
                override fun onError(errorCode: Int, errorMsg: String?) {
                    adCallback?.onLoadError(AdErrorModel(errorCode.toLong(), errorMsg, adModel)) {}
                }

                override fun onRewardVideoAdLoad(ttRewardVideoAd: TTRewardVideoAd?) {
                    adCallback?.onLoadSuccess(adModel) {}
                }

                override fun onRewardVideoCached() {
                    //广告缓存成功 此api已经废弃，请使用onRewardVideoCached(ttRewardVideoAd: TTRewardVideoAd?)
                }

                override fun onRewardVideoCached(ttRewardVideoAd: TTRewardVideoAd?) {
                    ttRewardVideoAd?.let {
                        showRewardAD(activity, ttRewardVideoAd, adModel)
                    } ?: run {
                        adCallback?.onLoadError(AdErrorModel(0, "广告加载失败", adModel)) {}
                    }
                }

            })
    }

    fun printShowInfo(csjSplashAd: TTRewardVideoAd) {
        val mediationManager: MediationBaseManager = csjSplashAd.getMediationManager()
        if (mediationManager != null) {
            val aaa = mediationManager.adLoadInfo
            aaa.forEach {

                Log.d(
                    TAG,
                    "printShowInfo: ${it.adnName}  ${it.adType} ${it.errMsg} ${it.mediationRit}"
                )
            }
            val showEcpm = mediationManager.showEcpm
            if (showEcpm != null) {
                logEcpmInfo(showEcpm)
            }
        }
    }

    fun logEcpmInfo(item: MediationAdEcpmInfo) {
        Log.d(
            TAG, """
     EcpmInfo: 
     SdkName: ${item.sdkName},
     CustomSdkName: ${item.customSdkName},
     SlotId: ${item.slotId},
     Ecpm: ${item.ecpm},
     ReqBiddingType: ${item.reqBiddingType},
     ErrorMsg: ${item.errorMsg},
     RequestId: ${item.requestId},
     RitType: ${item.ritType},
     AbTestId: ${item.abTestId},
     ScenarioId: ${item.scenarioId},
     SegmentId: ${item.segmentId},
     Channel: ${item.channel},
     SubChannel: ${item.subChannel},
     customData: ${item.customData}
     """.trimIndent()
        )
    }

    fun showRewardAD(
        act: Activity, ttRewardVideoAd: TTRewardVideoAd, adModel: AdModel
    ) {
        if (!ttRewardVideoAd.mediationManager.isReady) {
            adCallback?.onShowError(AdErrorModel(0, "广告未准备好", adModel)) {}
            return
        }
        var isReward = false;
        var isJump = false;
        ttRewardVideoAd.setRewardAdInteractionListener(object :
            TTRewardVideoAd.RewardAdInteractionListener {
            override fun onAdShow() {
                ttRewardVideoAd.mediationManager?.showEcpm?.let {
                    adModel.extra?.let { map ->
                        val hm = map as HashMap
                        hm["advertising_requestid"] = it.slotId;
                        hm["advertising_sdkName"] = it.sdkName;
                        hm["advertising_ecpm"] = it.ecpm;
                    }

                }
                printShowInfo(ttRewardVideoAd)
                adCallback?.onShowSuccess(adModel) {}

            }

            override fun onAdVideoBarClick() {
                //广告点击
                adCallback?.onClick(adModel) {}
            }

            override fun onAdClose() {
                //广告关闭
                Log.d(TAG, "onAdClose: ")
                if (isReward) {
                    adCallback?.onClose(isReward, adModel) { result: Result<Unit> ->
                        Log.d(TAG, "onAdClose:${result.isSuccess} ")
                    }
                } else if (isJump) {
                    adCallback?.onSkip(adModel) {}
                } else {
                    adCallback?.onClose(isReward, adModel) { result: Result<Unit> ->
                        Log.d(TAG, "onAdClose:${result.isSuccess} ")
                    }
                }



                ttRewardVideoAd.mediationManager?.destroy()
            }

            override fun onVideoComplete() {
                //广告视频播放完成
                Log.d(TAG, "onVideoComplete: ")

            }

            override fun onVideoError() {
                adCallback?.onShowError(
                    AdErrorModel(
                        -1,
                        ttRewardVideoAd.mediationManager?.showEcpm?.errorMsg ?: "视频播放失败",
                        adModel
                    )
                ) {}
            }

            override fun onRewardVerify(
                rewardVerify: Boolean,
                rewardAmount: Int,
                rewardName: String?,
                errorCode: Int,
                errorMsg: String?
            ) {
                //奖励发放 已废弃 请使用 onRewardArrived 替代
            }

            override fun onRewardArrived(
                isRewardValid: Boolean, rewardType: Int, extraInfo: Bundle?
            ) {
                Log.d(TAG, "onRewardArrived: ")
                isReward = isRewardValid;
                adCallback?.onReward(adModel) {}
            }

            override fun onSkippedVideo() {
                Log.d(TAG, "onSkippedVideo: ")
                isJump = true;
            }
        })
        ttRewardVideoAd.showRewardVideoAd(act) //展示插全屏广告
    }

    // 构造TTAdConfig
    private fun buildConfig(context: Context): TTAdConfig {
        return TTAdConfig.Builder().appId("5671104") //APP ID
            .appName("mika") //APP Name
            .useMediation(true)  //开启聚合功能
            .debug(true)  //关闭debug开关
            .themeStatus(0)  //正常模式  0是正常模式；1是夜间模式；
            /**
             * 多进程增加注释说明：V>=5.1.6.0支持多进程，如需开启可在初始化时设置.supportMultiProcess(true) ，默认false；
             * 注意：开启多进程开关时需要将ADN的多进程也开启，否则广告展示异常，影响收益。
             * CSJ、gdt无需额外设置，KS、baidu、Sigmob、Mintegral需要在清单文件中配置各家ADN激励全屏xxxActivity属性android:multiprocess="true"
             */
            .supportMultiProcess(false)  //不支持
            .customController(getTTCustomController())  //设置隐私权
            .build()
    }

    //设置隐私合规
    private fun getTTCustomController(): TTCustomController {
        return object : TTCustomController() {
            override fun isCanUseLocation(): Boolean {  //是否授权位置权限
                return false
            }

            override fun isCanUsePhoneState(): Boolean {  //是否授权手机信息权限
                return false
            }

            override fun isCanUseWifiState(): Boolean {  //是否授权wifi state权限
                return true
            }

            override fun alist(): Boolean {
                return false;
            }

            override fun isCanUseWriteExternal(): Boolean {  //是否授权写外部存储权限
                return false
            }

            override fun isCanUseAndroidId(): Boolean {  //是否授权Android Id权限
                return true
            }

            override fun getMediationPrivacyConfig(): MediationPrivacyConfig {
                return object : MediationPrivacyConfig() {
                    override fun isLimitPersonalAds(): Boolean {  //是否限制个性化广告
                        return false
                    }

                    override fun isProgrammaticRecommend(): Boolean {  //是否开启程序化广告推荐
                        return true
                    }
                }
            }
        }
    }

    //构造激励视频广告的Adlsot
    fun buildRewardAdslot(codeId: String?): AdSlot {
        return AdSlot.Builder().setCodeId(codeId)  //广告位ID
            .setOrientation(TTAdConstant.VERTICAL)  //激励视频方向
            .setMediationAdSlot(
                MediationAdSlot.Builder().setMuted(false).build()
            ).build()
    }

    /**
     * dp转px
     */
    fun dp2px(context: Context, dp: Float): Int {
        val density = context.resources.displayMetrics.density
        return (dp * density + 0.5f).toInt()
    }

    //    展示开屏广告
    fun showSplashAd(
        activity: Activity, adModel: AdModel
    ) {
        if (initSuccess != true) {
            adCallback?.onLoadError(AdErrorModel(0, "初始化失败", adModel)) {}
            return
        }
        if (adModel.adId.isNullOrBlank()) {
            adCallback?.onLoadError(AdErrorModel(0, "广告位不能为空", adModel)) {}
            return;
        }
        Log.d(
            TAG,
            "showSplashAd 请求宽高: ${getScreenWidth(activity)}  ${
                (getScreenHeight(activity) - dp2px(
                    activity,
                    100f
                ))
            }"
        )
        val adNativeLoader = TTAdSdk.getAdManager().createAdNative(activity)
        //这里为激励视频的简单功能，如需使用复杂功能，如gromore的服务端奖励验证，请参考demo中的AdUtils.kt类中激励部分
        adNativeLoader.loadSplashAd(
            AdSlot.Builder().setCodeId(adModel.adId)  //广告位ID
                .setImageAcceptedSize(
                    getScreenWidth(activity),
                    (getScreenHeight(activity) * 0.9f).toInt()
                ).setAdLoadType(TTAdLoadType.PRELOAD).setOrientation(TTAdConstant.VERTICAL).build(),
            object : CSJSplashAdListener {
                override fun onSplashLoadSuccess(p0: CSJSplashAd?) {
                    if (p0 != null) {
                        showSplashAd(activity, adModel, p0)
                        adCallback?.onLoadSuccess(adModel) {}
                    }
                }

                override fun onSplashLoadFail(p0: CSJAdError?) {
                    Log.d(TAG, "onSplashLoadFail: ${p0?.msg}")
                    adCallback?.onLoadError(
                        AdErrorModel(
                            (p0?.code ?: -1).toLong(), p0?.msg, adModel
                        )
                    ) {}
                }

                override fun onSplashRenderSuccess(p0: CSJSplashAd?) {
                    Log.d(TAG, "onSplashRenderSuccess: ")
                }

                override fun onSplashRenderFail(p0: CSJSplashAd?, p1: CSJAdError?) {
                    Log.d(TAG, "onSplashRenderFail: ${p1?.msg}")
                    adCallback?.onLoadError(
                        AdErrorModel(
                            (p1?.code ?: -1).toLong(), p1?.msg, adModel
                        )
                    ) {}
                }
            },
            3500
        )
    }

    fun showSplashAd(
        activity: Activity,
        adModel: AdModel,
        csjSplashAd: CSJSplashAd
    ) {
        val decorView = (activity.window.decorView as ViewGroup)
        val mSplashView =
            LayoutInflater.from(activity).inflate(R.layout.splash_ad, decorView, false) as ViewGroup
        val adContainer = mSplashView.findViewById<FrameLayout>(R.id.adContainer)
        val timeView = mSplashView.findViewById<TextView>(R.id.timeView)
        Timer(5000, 1000) {
            onTick { v ->
                Log.d(TAG, "showSplashAd: ${v}")
                timeView.text = "${(v / 1000).toInt()}s"
            }
            onFinish {
                closeSplash(adModel, adContainer, decorView, mSplashView, csjSplashAd)
            }
        }.start()
        decorView.addView(
            mSplashView,
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.MATCH_PARENT
        )
        csjSplashAd.setSplashAdListener(object : CSJSplashAd.SplashAdListener {
            override fun onSplashAdShow(csjSplashAd: CSJSplashAd) {
                Log.d(TAG, "onSplashAdShow: ")

                adCallback?.onShowSuccess(adModel) {}
            }

            override fun onSplashAdClick(csjSplashAd: CSJSplashAd) {
                Log.d(TAG, "onSplashAdClick: ")
                adCallback?.onClick(adModel) {}
            }

            override fun onSplashAdClose(csjSplashAd: CSJSplashAd, i: Int) {

                // 广告关闭后，销毁广告页面
                Log.d(TAG, "onSplashAdClose: ")
                closeSplash(adModel, adContainer, decorView, mSplashView, csjSplashAd)
            }
        })
        val splashView = csjSplashAd.splashView
        adContainer.removeAllViews()
        adContainer.post {
            adContainer.addView(
                splashView,
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
            )
        }
    }

    private fun closeSplash(
        adModel: AdModel,
        adContainer: FrameLayout,
        decorView: ViewGroup,
        mSplashView: ViewGroup,
        csjSplashAd: CSJSplashAd
    ) {
        if (adContainer.childCount <= 0) {
            return
        }
        adCallback?.onClose(true, adModel) {}
        adContainer.removeAllViews();
        decorView.removeView(mSplashView)
        if (csjSplashAd.mediationManager != null) {
            csjSplashAd.mediationManager.destroy();
        }
    }

    private const val TAG = "GromoreUtil"

}


interface SubstituteADCallback {
    fun fail()
    fun success(code: Int, msg: String)
}