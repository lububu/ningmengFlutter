package com.hankaya.mika.utils;

import android.app.Activity;
import android.content.Context;
import android.util.Log;
import androidx.annotation.Nullable;
import com.kwad.sdk.api.KsAdSDK;
import com.kwad.sdk.api.KsInitCallback;
import com.kwad.sdk.api.KsLoadManager;
import com.kwad.sdk.api.KsRewardVideoAd;
import com.kwad.sdk.api.KsScene;
import com.kwad.sdk.api.SdkConfig;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 快手
 */
public class KSUtil {

    private static KsRewardVideoAd mRewardVideoAd;

    // 初始化
    public static void initKSSDK(Context context) {
        KsAdSDK.init(context, new SdkConfig.Builder()
                .appId("2565800001")
                .debug(true)
                .setInitCallback(new KsInitCallback() {
                    @Override
                    public void onSuccess() {
                        KsAdSDK.start();
                        Log.d(TAG, "onSuccess: ");
                    }

                    @Override
                    public void onFail(int code, String msg) {
                        Log.d(TAG, "onFail: ");
                    }
                }).setStartCallback(new KsInitCallback() {
                    @Override
                    public void onSuccess() {
                        Log.d(TAG, "start onSuccess: ");
                       }

                    @Override
                    public void onFail(int code, String msg) {
                        Log.d(TAG, "start onFail: ");
                    }
                })
                .build());
        KsAdSDK.start();
    }

    private static final String TAG = "KSUtil";
    // 请求激励视频广告，获取广告对象，KsRewardVideoAd
    public static void requestRewardAd(Activity activity, long posID, SubstituteADCallback substituteADCallback) {
        try {
            KsScene scene = new KsScene.Builder(posID).build();
            KsAdSDK.getLoadManager().loadRewardVideoAd(scene, new KsLoadManager.RewardVideoAdListener() {
                @Override
                public void onError(int code, String msg) {
                    substituteADCallback.fail();
                    Log.d(TAG, "onError: ");
                }

                @Override
                public void onRewardVideoResult(@Nullable List<KsRewardVideoAd> adList) {
                    Log.d(TAG, "onRewardVideoResult: ");
                }

                @Override
                public void onRewardVideoAdLoad(@Nullable List<KsRewardVideoAd> adList) {
                    Log.d(TAG, "onRewardVideoAdLoad: ");
                    if (adList != null && adList.size() > 0) {
                        mRewardVideoAd = adList.get(0);
                        showRewardVideoAd(activity, substituteADCallback);
                    }
                }
            });
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    // 展示激励视频广告
    private static void showRewardVideoAd(Activity activity, SubstituteADCallback substituteADCallback) {

        mRewardVideoAd.setRewardAdInteractionListener(new KsRewardVideoAd.RewardAdInteractionListener() {
            boolean isReward = false;
            boolean isJump = false;
            @Override
            public void onAdClicked() {
                // 激励视频广告点击
            }

            @Override
            public void onPageDismiss() {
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
            public void onVideoPlayError(int code, int extra) {
                synchronized (this) {
                    substituteADCallback.fail();
                }
                Log.v("print", "快手激励视频广告播放出错" + code + "---" + extra);
            }

            @Override
            public void onVideoPlayEnd() {
                // 播放完成
            }

            @Override
            public void onVideoSkipToEnd(long l) {
                // 跳过
                isJump = true;
            }

            @Override
            public void onVideoPlayStart() {
                // 播放开始
            }

            @Override
            public void onRewardVerify() {
                // 获取激励
                isReward =true;
            }

            @Override
            public void onRewardVerify(Map<String, Object> map) {
                // 奖励验证
            }

            @Override
            public void onRewardStepVerify(int taskType, int currentTaskStatus) {
                // 分阶段获取激励
            }

            @Override
            public void onExtraRewardVerify(int i) {
                // 额外奖励验证
            }
        });
        if(mRewardVideoAd.isAdEnable()){
            mRewardVideoAd.showRewardVideoAd(activity,null);
        }else {
            substituteADCallback.fail();
        }
    }
}
