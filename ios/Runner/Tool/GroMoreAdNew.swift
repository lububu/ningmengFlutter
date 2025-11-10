//
//  GroMoreAdNew.swift
//  Runner
//
//  Created by 海风微抚 on 2025/9/1.
//

import BUAdSDK
import KSAdSDK
import GDTMobSDK

class GroMoreAdNew:NSObject{
    static let shared = GroMoreAdNew()
    
    let splashView = SplashCustomView(frame: CGRectMake(0, 0, Screen_width, Screen_height))
    
    //持有一个回调的广告接口
    var adCallBack:AdCallback = AdCallback()
    var adModel:AdModel = AdModel()
    
    public static let RESULT_CODE_SUCCESS = 0; //成功
    public static let RESULT_CODE_JUMP = 100;//跳过
    public static let RESULT_CODE_FAIL = 108;//失败
        
    //穿山甲 id
    static let appid = "5672540"
    
    // 穿山甲广告
    var splashAd: BUSplashAd?
    
    
    var resultBlock:((_ map:[String:Any]?)->Void)?
    
    /******************** 初始化 ********************/
    let configuration = BUAdSDKConfiguration()
    var rewardedVideoAd:BUNativeExpressRewardedVideoAd?
    
    
    //是否已经初始化
    private var isInitSdk:Bool = false
    
    //是否已经同意隐私
    var isAgreePrivacy:Bool = false{
        didSet{
            UserDefaults.standard.set(isAgreePrivacy, forKey: "GroMoreAdisAgreePrivacy")
        }
    }
    
    ///看了广告后的 map   code-错误码   msg-说明
    private var map:[String:Any] = [:]
    
    private var isReward:Bool = false // 是否领取奖励
    private var isJump:Bool = false //是否跳过了
    private var errorCode:String = ""//广告报错码
    private var errorText:String = ""//广告错误描述
    private var adIdIm:String = "" //最后一次 展示的id 或者失败的id
    
    
    private override init(){
        let agree = UserDefaults.standard.value(forKey: "GroMoreAdisAgreePrivacy") as? Bool ?? false
        isAgreePrivacy = agree
    }
    
    //初始化
    func initAd(){
        
        if isInitSdk{
            return
        }
        
        if isAgreePrivacy == false{
            return
        }
        
        // 设置APPID
        configuration.appID = GroMoreAd.appid
        // 设置日志输出
        configuration.debugLog = true
        configuration.sdkdebug = true
        // 是否使用聚合
        configuration.useMediation = true
        // 主题模式
        configuration.themeStatus = NSNumber(integerLiteral: 0)

        // 初始化 聚合sdk
        BUAdSDKManager.start(asyncCompletionHandler:{ success, error in
            if success {
                // 处理成功之后的逻辑
                print("初始化成功")
            }
        })
        
        
        isInitSdk = true
    }
    
    /******** 激励广告配置 *********/
    func loadAd(slotId:String = "103407426",adModel:AdModel) -> Void {
        
        //未初始化
        if isInitSdk == false{
            map = ["code":GroMoreAd.RESULT_CODE_FAIL,
                   "msg":"广告初始化失败"]
            resultBlock?(map)
            return
        }
        
        
        isReward = false
        isJump = false
        
        self.adModel = adModel
        
        //加载广告， 优先使用传入的id
        adIdIm = slotId
        let slot = BUAdSlot()
        slot.id = adIdIm
        slot.mediation.mutedIfCan = false;    // 奖励发放设置
        let rewardedVideoModel = BURewardedVideoModel()
        let rewardedVideoAd = BUNativeExpressRewardedVideoAd(slot: slot, rewardedVideoModel: rewardedVideoModel)
        rewardedVideoAd.delegate = self
        // 设置竖屏
        rewardedVideoAd.mediation?.addParam(NSNumber(value: 0), withKey: "show_direction")
        self.rewardedVideoAd = rewardedVideoAd
        self.rewardedVideoAd?.loadData()
        
        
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

extension GroMoreAdNew:BUNativeExpressRewardedVideoAdDelegate{
    /******** 激励广告回调处理 *********/
    // MARK: - BUMNativeExpressRewardedVideoAdDelegate
    // 广告加载成功
    func nativeExpressRewardedVideoAdDidLoad(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        
        let info = rewardedVideoAd.mediation?.getShowEcpmInfo()
        
        if var dic = adModel.extra as? [String: Any] {
            dic["advertising_requestid"] = info?.slotID
            dic["advertising_sdkName"] = info?.adnName
            dic["advertising_ecpm"] = info?.ecpm
        }
        //广告加载成功
        adCallBack.onLoadSuccessAdModel(adModel){ error in
            print("flutter error")
        }
        // 广告加载成功之后，可以调用展示方法，按照实际需要调整代码位置
        rewardedVideoAd.show(fromRootViewController: TWLUIUtil.window()?.rootViewController ?? UIViewController())
    }

    // 广告加载失败
    func nativeExpressRewardedVideoAd(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd, didFailWithError error: Error?) {
        print("广告加载失败")
        if let nsError = error as NSError? {
            print("广告错误码：\(nsError.code)")
            print("广告错误描述：\(nsError.localizedDescription)")
            errorCode = "\(nsError.code)"
            errorText = nsError.localizedDescription
        }
        
        let info = rewardedVideoAd.mediation?.getShowEcpmInfo()
        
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

    // 广告素材加载完成
    func nativeExpressRewardedVideoAdDidDownLoadVideo(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        print("广告素材加载完成")
    }

    // 广告展示失败
    func nativeExpressRewardedVideoAdDidShowFailed(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd, error: Error) {
        print("广告展示失败")
        if let nsError = error as NSError? {
            print("广告错误码：\(nsError.code)")
            print("广告错误描述：\(nsError.localizedDescription)")
            errorCode = "\(nsError.code)"
            errorText = nsError.localizedDescription
        }
        
        let info = rewardedVideoAd.mediation?.getShowEcpmInfo()
        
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
    

    // 广告已经展示
    func nativeExpressRewardedVideoAdDidVisible(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        
        //  (注意: getShowEcpmInfo 需要在当前广告展示之后调用, 展示之前调用该方法会返回 nil)
        let info = rewardedVideoAd.mediation?.getShowEcpmInfo()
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

    // 广告已经关闭
    func nativeExpressRewardedVideoAdDidClose(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        print("广告已经关闭")
        resutCallBack()
        
        let info = rewardedVideoAd.mediation?.getShowEcpmInfo()
        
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

    // 广告被点击
    func nativeExpressRewardedVideoAdDidClick(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        print("广告被点击")
        
        let info = rewardedVideoAd.mediation?.getShowEcpmInfo()
        
        if var dic = adModel.extra as? [String: Any] {
            dic["advertising_requestid"] = info?.slotID
            dic["advertising_sdkName"] = info?.adnName
            dic["advertising_ecpm"] = info?.ecpm
        }
        
        adCallBack.onClick(adModel){ error in
            print("flutter error")
        }
    }

    // 广告被点击跳过
    func nativeExpressRewardedVideoAdDidClickSkip(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        //广告跳过
//        map = ["resultType":"result_type_skip"]
//        resultBlock?(map)
        isJump = true
        
        let info = rewardedVideoAd.mediation?.getShowEcpmInfo()
        
        if var dic = adModel.extra as? [String: Any] {
            dic["advertising_requestid"] = info?.slotID
            dic["advertising_sdkName"] = info?.adnName
            dic["advertising_ecpm"] = info?.ecpm
        }
        
//        adCallBack.onSkip(adModel){ error in
//            print("flutter error")
//        }
    }

    // 广告视频播放完成
    func nativeExpressRewardedVideoAdDidPlayFinish(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd, didFailWithError error: Error?) {
        print("广告视频播放完成")
    }

    // 广告奖励下发
    func nativeExpressRewardedVideoAdServerRewardDidSucceed(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd, verify: Bool) {
        if verify {
            isReward = true
            // 验证通过
            // 从rewardedVideoAd.rewardedVideoModel读取奖励信息
            // 当用户的观看行为满足了奖励条件，验证通过
            let model = rewardedVideoAd.rewardedVideoModel
//            map = ["resultType":"result_type_reward_through",
//                   "rewardName":model.rewardName,
//                   "rewardAmount":model.rewardAmount,
//                   "rewardPropose":model.rewardPropose]
//            resultBlock?(map)
            
            let info = rewardedVideoAd.mediation?.getShowEcpmInfo()
            
            if var dic = adModel.extra as? [String: Any] {
                dic["advertising_requestid"] = info?.slotID
                dic["advertising_sdkName"] = info?.adnName
                dic["advertising_ecpm"] = info?.ecpm
            }
            
            adCallBack.onRewardAdModel(adModel){ error in
                print("flutter error")
            }
            
        } else {
            
            // 未验证通过
//            map = ["resultType":"result_type_reward_fail"]
//            resultBlock?(map)
        }
    }


    // 广告奖励下发失败
    func nativeExpressRewardedVideoAdServerRewardDidFail(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd, error: Error?) {

    }
    
}






// MARK: - 加载开屏广告
extension GroMoreAdNew {
    
    // 加载开屏广告
    func showSplashAd(slotid:String,adModel:AdModel) {
        self.adModel = adModel
        
        let size = UIScreen.main.bounds.size
        
        let slotid = slotid
        splashAd = BUSplashAd(slotID: slotid, adSize: CGSize(width: size.width, height: size.height * 0.9))// - adaptation(104)
        splashAd?.delegate = self
        splashAd?.loadData()
        
        
        //点击关闭按钮的回调
        splashView.closeActionBlack = { [weak self] in
            guard let `self` = self else { return }
            
            resutCallBack()
            
            
            print("广告关闭回调")
            
            let info = splashAd?.mediation?.getShowEcpmInfo()
            
            if var dic = adModel.extra as? [String: Any] {
                dic["advertising_requestid"] = info?.slotID
                dic["advertising_sdkName"] = info?.adnName
                dic["advertising_ecpm"] = info?.ecpm
            }
            if isReward && splashAd != nil{
                adCallBack.onCloseIsReward(isReward, adModel: adModel){ error in
                    print("flutter error")
                }
                
                splashAd?.removeSplashView()
                splashAd = nil
                return
            }
            
            
            if isJump && splashAd != nil{
                adCallBack.onSkip(adModel){ error in
                    print("flutter error")
                }
                splashAd?.removeSplashView()
                splashAd = nil
                return
            }
            
            
            if splashAd != nil{
                adCallBack.onCloseIsReward(isReward, adModel: adModel){ error in
                    print("flutter error")
                }
                splashAd?.removeSplashView()
                splashAd = nil
            }
            
            
            
        }
        
    }
    
}

// MARK: - 开屏广告 BUSplashAdDelegate
extension GroMoreAdNew: BUSplashAdDelegate {
    
    //移除
    
    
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
        
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {[weak self] in
            guard let `self` = self else { return }
            
            //加一个图层到开屏广告上面
            rootControl.view.addSubview(splashView)
            splashView.startTime()
        }
        
        
        
        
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
        print("广告关闭回调")
        splashView.stopShow()
        
        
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
            
            self.splashAd?.removeSplashView()
            self.splashAd = nil
            return
        }
        
        
        if isJump {
            adCallBack.onSkip(adModel){ error in
                print("flutter error")
            }
            
            self.splashAd?.removeSplashView()
            self.splashAd = nil
            return
        }
        
        adCallBack.onCloseIsReward(isReward, adModel: adModel){ error in
            print("flutter error")
        }
        
        
        self.splashAd?.removeSplashView()
        self.splashAd = nil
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


