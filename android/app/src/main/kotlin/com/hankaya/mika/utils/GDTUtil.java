package com.hankaya.mika.utils;

import android.content.Context;
import android.util.Log;
import com.qq.e.ads.rewardvideo.RewardVideoAD;
import com.qq.e.ads.rewardvideo.RewardVideoADListener;
import com.qq.e.comm.managers.GDTAdSdk;
import com.qq.e.comm.util.AdError;

import java.util.HashMap;
import java.util.Map;

/**
 * 优量汇
 */
public class GDTUtil {

    private static RewardVideoAD mRewardVideoAD;

    // 初始化
    static void initMediationAdSdk(Context context){

        //4.560.1430之前版本
        //GDTAdSdk.init(context, "1210843723");

        //4.560.1430及以后版本
        GDTAdSdk.initWithoutStart(context, "1210843723"); // 该接口不会采集用户信息

        // 调用initWithoutStart后请尽快调用start，否则可能影响广告填充，造成收入下降
        GDTAdSdk.start(new GDTAdSdk.OnStartListener() {
            @Override
            public void onStartSuccess() {
                // 推荐开发者在onStartSuccess回调后开始拉广告
            }

            @Override
            public void onStartFailed(Exception e) {
                Log.v("print", "优量汇广告初始化广告失败：" + e.toString());
            }
        });
    }

    private static final String TAG = "GDTUtil";

    // 创建加载广告
    static void createToloadAd(Context context, String posID, SubstituteADCallback substituteADCallback) {
        final boolean[] isResultCalled = {false};
        Log.v("print", "创建加载优量汇广告");
        Map myMap = new HashMap();
        mRewardVideoAD = new RewardVideoAD(context, posID, new RewardVideoADListener() {
            boolean isReward = false;
            boolean isJump = false;
            @Override
            public void onADLoad() {
                // 广告加载成功，可在此回调后进行广告展示，展示前请使用isValid()判断广告是否有效，若无效则广告将无法展示
                if(mRewardVideoAD.isValid()){
                    mRewardVideoAD.showAD();
                }else {
                    substituteADCallback.fail();
                }
            }

            @Override
            public void onVideoCached() {
                // 视频素材缓存成功，可在此回调后进行广告展示
            }

            @Override
            public void onADShow() {
                // 激励视频广告页面展示，此后RewardVideoAD.hasShown()返回true
            }

            @Override
            public void onADExpose() {
                // 激励视频广告曝光
            }

            @Override
            public void onReward(Map<String, Object> map) {
                isReward = true;

            }

            @Override
            public void onADClick() {
                // 激励视频广告被点击
                Log.d(TAG, "onADClick: ");
            }

            @Override
            public void onVideoComplete() {
                // 广告视频素材播放完毕
                // substituteADCallback.callback(map);
            }

            @Override
            public void onADClose() {
                // 激励视频广告关闭
                synchronized (this) {
                    if (isReward) {
                        substituteADCallback.success(GromoreUtil.RESULT_CODE_SUCCESS, "");
                    } else if (isJump) {
                        substituteADCallback.success(GromoreUtil.RESULT_CODE_JUMP, "");
                    }else {
                        substituteADCallback.success(GromoreUtil.RESULT_CODE_FAIL, "");
                    }
                }
            }

            @Override
            public void onError(AdError adError) {
                substituteADCallback.fail();
            }
        }, true);
        mRewardVideoAD.loadAD();
    }
}
