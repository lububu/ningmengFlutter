//package com.hankaya.mika
//
//import AdModel
//import android.app.Activity
//import android.os.Bundle
//import android.widget.FrameLayout
//import com.hankaya.mika.utils.GromoreUtil
//
//class SplashActivity : Activity() {
//    companion object {
//        var adModel: AdModel? = null
//    }
//
//    lateinit var mAdContainer: FrameLayout;
//    override fun onCreate(savedInstanceState: Bundle?) {
//        super.onCreate(savedInstanceState)
//        setContentView(R.layout.splash_ad)
//        mAdContainer = findViewById<FrameLayout>(R.id.adContainer);
//        showAplashAd();
//    }
//
//    private fun showAplashAd() {
//        GromoreUtil.showSplashAd(this, mAdContainer, adModel!!)
//    }
//
//    override fun finish() {
//        super.finish()
//        adModel = null;
//    }
//}