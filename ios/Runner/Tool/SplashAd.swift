//
//  SplashAd.swift
//  Fasting
//
//  Created by xy on 2024/5/27.
//

import UIKit
import BUAdSDK

class SplashAd: NSObject {
    // 穿山甲ID
    static let BUAdAPPID: String = "5550131"
    
    static let shared = SplashAd()
    
    public static let RESULT_CODE_SUCCESS = 0; //成功
    public static let RESULT_CODE_JUMP = 100;//跳过
    public static let RESULT_CODE_FAIL = 108;//失败
    
    var adCallBack:AdCallback = AdCallback()
    var adModel:AdModel = AdModel()
    
    // 穿山甲广告
    var splashAd: BUSplashAd?
    
    
    var resultBlock:((_ map:[String:Any]?)->Void)?
    
    ///看了广告后的 map   code-错误码   msg-说明
    private var map:[String:Any] = [:]
    
    private var isReward:Bool = false // 是否领取奖励
    private var isJump:Bool = false //是否跳过了
    private var errorCode:String = ""//广告报错码
    private var errorText:String = ""//广告错误描述
    private var adIdIm:String = "" //最后一次 展示的id 或者失败的id

}

//// MARK: - 初始化
//extension SplashAd {
//    func start(_ complete: (()->())? = nil) {
//        let configuration = BUAdSDKConfiguration.configuration()
//        configuration.appID = Self.BUAdAPPID
//        configuration.useMediation = true
//        configuration.debugLog = true
//        configuration.sdkdebug = true
//        BUAdSDKManager.start(syncCompletionHandler: { [weak self] success, error in
//            guard let self else { return }
//            guard success else {
//                return }
//            complete?()
//        })
//    }
//}

// MARK: - 加载广告
extension SplashAd {
    
    // 加载开屏广告
    func showSplashAd(slotid:String,adModel:AdModel) {
        self.adModel = adModel
        
        let slotid = slotid
        splashAd = BUSplashAd(slotID: slotid, adSize: UIScreen.main.bounds.size)
        splashAd?.delegate = self
        splashAd?.tolerateTimeout = 5.0
        splashAd?.loadData()
    }
    
    
    
    //判断执行回调
    func resutCallBack(){
        if isReward {
            map = ["code":GroMoreAd.RESULT_CODE_SUCCESS,
                   "msg":""]
            resultBlock?(map)
        } else if isJump {
            map = ["code":GroMoreAd.RESULT_CODE_JUMP,
                   "msg":""]
            resultBlock?(map)
        } else {
            map = ["code":GroMoreAd.RESULT_CODE_FAIL,
                   "msg":""]
            resultBlock?(map)
        }
    }
    
}

// MARK: - 开屏广告 BUSplashAdDelegate
extension SplashAd: BUSplashAdDelegate {
    
    func splashAdLoadSuccess(_ splashAd: BUSplashAd) {
        print("广告展示成功=== \(splashAd.slotID)")
        
        
        let info = splashAd.mediation?.getShowEcpmInfo()
        
        if var dic = adModel.extra as? [String: Any] {
            dic["advertising_requestid"] = info?.slotID
            dic["advertising_sdkName"] = info?.adnName
            dic["advertising_ecpm"] = info?.ecpm
        }
        //广告加载成功
        adCallBack.onLoadSuccessAdModel(adModel){ error in
            print("flutter error")
        }
        
        
        guard let window = UIApplication.shared.delegate?.window,
              let rootControl = window?.rootViewController
        else { return }
//        AppState.splaAdDate = Date()
        splashAd.showSplashView(inRootViewController: rootControl)
        
        
        
        
    }
    
    func splashAdLoadFail(_ splashAd: BUSplashAd, error: BUAdError?) {
        
        print("广告展示失败=== id = \(splashAd.slotID) 原因  \(String(describing: error))")
        
        if let nsError = error as NSError? {
            print("广告错误码：\(nsError.code)")
            print("广告错误描述：\(nsError.localizedDescription)")
            errorCode = "\(nsError.code)"
            errorText = nsError.localizedDescription
        }
        
        let info = splashAd.mediation?.getShowEcpmInfo()
        
        if var dic = adModel.extra as? [String: Any] {
            dic["advertising_requestid"] = info?.slotID
            dic["advertising_sdkName"] = info?.adnName
            dic["advertising_ecpm"] = info?.ecpm
        }
        
        let errorModel = AdErrorModel()
        errorModel.adModel = adModel
        errorModel.errorCode = (Int(errorCode) ?? 0) as NSNumber
        errorModel.errorMessage = errorText
        
        adCallBack.onLoadErrorError(errorModel){ error in
            print("flutter error")
        }
        
    }
    
    
    func splashAdRenderSuccess(_ splashAd: BUSplashAd) {
        print("广告== \(#function)")
    }
    
    func splashAdRenderFail(_ splashAd: BUSplashAd, error: BUAdError?) {
        
        print("广告== \(#function)")
        
        
        print("广告展示失败")
        if let nsError = error as NSError? {
            print("广告错误码：\(nsError.code)")
            print("广告错误描述：\(nsError.localizedDescription)")
            errorCode = "\(nsError.code)"
            errorText = nsError.localizedDescription
        }
        
        let info = splashAd.mediation?.getShowEcpmInfo()
        
        if var dic = adModel.extra as? [String: Any] {
            dic["advertising_requestid"] = info?.slotID
            dic["advertising_sdkName"] = info?.adnName
            dic["advertising_ecpm"] = info?.ecpm
        }
        
        let errorModel = AdErrorModel()
        errorModel.adModel = adModel
        errorModel.errorCode = (Int(errorCode) ?? 0) as NSNumber
        errorModel.errorMessage = errorText
        
        adCallBack.onShowErrorError(errorModel) { error in
            print("flutter error")
        }
        
    }
    
    func splashAdWillShow(_ splashAd: BUSplashAd) {
        
        print("广告== \(#function)")
    }
    
    func splashAdDidShow(_ splashAd: BUSplashAd) {
        print("广告== \(#function)")
        
        //  (注意: getShowEcpmInfo 需要在当前广告展示之后调用, 展示之前调用该方法会返回 nil)
        let info = splashAd.mediation?.getShowEcpmInfo()
        print("ecpm:\(info?.ecpm ?? "None")")
        print("platform:\(info?.adnName ?? "None")")
        print("ritID:\(info?.slotID ?? "None")")
        print("requestID:\(info?.requestID ?? "None")")
        
        
        if var dic = adModel.extra as? [String: Any] {
            dic["advertising_requestid"] = info?.slotID
            dic["advertising_sdkName"] = info?.adnName
            dic["advertising_ecpm"] = info?.ecpm
        }
        
        adCallBack.onShowSuccessAdModel(adModel) { error in
            print("flutter error")
        }
        
    }
    
    
    func splashAdDidClick(_ splashAd: BUSplashAd) {
        
        print("广告== \(#function)")
    }
    
    //广告关闭
    func splashAdDidClose(_ splashAd: BUSplashAd, closeType: BUSplashAdCloseType) {
        resutCallBack()
        print("广告== \(#function)")
        
        let info = splashAd.mediation?.getShowEcpmInfo()
        
        if var dic = adModel.extra as? [String: Any] {
            dic["advertising_requestid"] = info?.slotID
            dic["advertising_sdkName"] = info?.adnName
            dic["advertising_ecpm"] = info?.ecpm
        }
        if isReward{
            adCallBack.onCloseIsReward(isReward, adModel: adModel){ error in
                print("flutter error")
            }
            return
        }
        
        
        if isJump {
            adCallBack.onSkip(adModel){ error in
                print("flutter error")
            }
            return
        }
        
        adCallBack.onCloseIsReward(isReward, adModel: adModel){ error in
            print("flutter error")
        }
        
    }
    
    func splashAdViewControllerDidClose(_ splashAd: BUSplashAd) {
        
        print("广告== \(#function)")
    }
    
    func splashDidCloseOtherController(_ splashAd: BUSplashAd, interactionType: BUInteractionType) {
        
        print("广告== \(#function)")
    }
    
    func splashVideoAdDidPlayFinish(_ splashAd: BUSplashAd, didFailWithError error: (any Error)?) {
        
        print("广告展示失败=== \(String(describing: error))")
        
    }
    
    
}


