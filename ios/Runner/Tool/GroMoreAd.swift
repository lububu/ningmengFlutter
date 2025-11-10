//
//  GroMoreAd.swift
//  Runner
//
//  Created by 海风微抚 on 2025/3/14.
//

import BUAdSDK
import KSAdSDK
import GDTMobSDK

class GroMoreAd:NSObject{
    static let shared = GroMoreAd()
    
    public static let RESULT_CODE_SUCCESS = 0; //成功
    public static let RESULT_CODE_JUMP = 100;//跳过
    public static let RESULT_CODE_FAIL = 108;//失败
        
    //穿山甲 id
    static let appid = "5672540"
    // 腾讯优量汇ID
    static let GDTAdAPPID: String = "1210843724"
    //快手app ID
    static let kSAdAPPID: String = "2565800002"
    
    //优先请求的广告位id
    private var firstSlotId:String = "103407426"
    
    // 平台
    private var plat: Platform = .BUAdSDK
    // 用于判断是否补量
    private var splashAdCounter: Counter = .first
    //补量过的id 用于继续下一步
    private var PlatformsAdId: [Platform] = []
    
    var resultBlock:((_ map:[String:Any]?)->Void)?
    
    /******************** 初始化 ********************/
    let configuration = BUAdSDKConfiguration()
    var rewardedVideoAd:BUNativeExpressRewardedVideoAd?
    
    //GTD
    var gdtSDKConfig = GDTSDKConfig()
    var rewardGDTVideoAd:GDTRewardVideoAd?
    private var isGDTVideoLoaded = false
    
    //快手
    var ksSDKConfig:KSAdSDKConfiguration?
    var rewardKSVideoAd:KSRewardedVideoAd?
    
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
        
        
        //初始化 广电通 sdk
        let result  = GDTSDKConfig.initWithAppId(Self.GDTAdAPPID)
        if result {
            print("初始化成功")
        }
        GDTSDKConfig.start { success, error in
            if success{
                
            }
        }
        
        //初始化快手 sdk
        ksSDKConfig = KSAdSDKConfiguration.configuration()
        ksSDKConfig?.appId = Self.kSAdAPPID
        ksSDKConfig?.setLoglevel(.off)
        KSAdSDKManager.start { success, error in
            if success{
                
            }
        }
        KSAdSDKManager.startSync { success, error in
            if success{
                
            }
        }
        ksSDKConfig?.setEnablePersonalRecommend(true)
        ksSDKConfig?.setEnableProgrammaticRecommend(true)
        
        isInitSdk = true
    }
    
    /******** 激励广告配置 *********/
    func loadAd(slotId:String = "103407426",counter:Counter = .first) -> Void {
        
        //未初始化
        if isInitSdk == false{
            map = ["code":GroMoreAd.RESULT_CODE_FAIL,
                   "msg":"广告初始化失败"]
            resultBlock?(map)
            return
        }
        
        splashAdCounter = counter
        self.plat = .BUAdSDK
        
        if counter != .first{
            //补量逻辑
            loadSendSlotAd()
            return
        }
        isReward = false
        isJump = false
        PlatformsAdId.removeAll()
        
        //加载广告， 优先使用传入的id
        firstSlotId = slotId
        adIdIm = slotId
        let slot = BUAdSlot()
        slot.id = firstSlotId
        slot.mediation.mutedIfCan = false;    // 奖励发放设置
        let rewardedVideoModel = BURewardedVideoModel()
        let rewardedVideoAd = BUNativeExpressRewardedVideoAd(slot: slot, rewardedVideoModel: rewardedVideoModel)
        rewardedVideoAd.delegate = self
        // 设置竖屏
        rewardedVideoAd.mediation?.addParam(NSNumber(value: 0), withKey: "show_direction")
        self.rewardedVideoAd = rewardedVideoAd
        self.rewardedVideoAd?.loadData()
        
        
    }
    
    //请求补量的逻辑
    func loadSendSlotAd(){
        
        self.splashAdCounter = .second
        //随机取值了
        var platAll = Platform.allCases
        PlatformsAdId.forEach { pla in
            if let fi = platAll.first(where: {$0.firstSlotID == pla.firstSlotID}){
                platAll.removeAll(where: {$0.firstSlotID == fi.firstSlotID})
            }
        }
        
        //如果都没有了， 那么就展示广告失败了
        if platAll.isEmpty{
            map = ["code":GroMoreAd.RESULT_CODE_FAIL,
                   "msg":"广告全部加载失败"]
            resultBlock?(map)
            return
        }
        
        let plat:Platform = platAll.randomElement()!
        
        PlatformsAdId.append(plat)
        
        self.plat = plat
        adIdIm = plat.firstSlotID
        
        if plat == .GDTSKD {
            
            rewardGDTVideoAd = GDTRewardVideoAd.init(placementId: plat.firstSlotID)
            rewardGDTVideoAd?.delegate = self
            rewardGDTVideoAd?.videoMuted = false // 设置激励视频是否静音
            rewardGDTVideoAd?.load()
            return
            
        }else if plat == .KSKD{
            
            let posId = plat.firstSlotID
            let videoModel = KSRewardedVideoModel()
            rewardKSVideoAd = KSRewardedVideoAd(posId: posId, rewardedVideoModel: videoModel)
            self.rewardKSVideoAd?.delegate = self
            // 可设置竖屏or横屏，见KSAdShowDirection，若不设置默认为竖屏
            self.rewardKSVideoAd?.showDirection = .vertical
            // 加载广告
            rewardKSVideoAd?.loadData()
            
            return
        }
        
        //设置兜底广告位
        let slot = BUAdSlot()
        slot.id = plat.firstSlotID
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
        splashAdCounter = .first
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

extension GroMoreAd:BUNativeExpressRewardedVideoAdDelegate{
    /******** 激励广告回调处理 *********/
    // MARK: - BUMNativeExpressRewardedVideoAdDelegate
    // 广告加载成功
    func nativeExpressRewardedVideoAdDidLoad(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        
        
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
        if let next = splashAdCounter.next() {
            loadAd(counter: next)
        } else{
//            map = ["code":GroMoreAd.RESULT_CODE_FAIL,
//                   "msg":"广告加载失败"]
//            resultBlock?(map)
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
        
        if let next = splashAdCounter.next() {
            loadAd(counter: next)
        } else{
//            map = ["code":GroMoreAd.RESULT_CODE_FAIL,
//                   "msg":"广告展示失败"]
//            resultBlock?(map)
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
        
    }

    // 广告已经关闭
    func nativeExpressRewardedVideoAdDidClose(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        print("广告已经关闭")
        resutCallBack()
    }

    // 广告被点击
    func nativeExpressRewardedVideoAdDidClick(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        print("广告被点击")
    }

    // 广告被点击跳过
    func nativeExpressRewardedVideoAdDidClickSkip(_ rewardedVideoAd: BUNativeExpressRewardedVideoAd) {
        //广告跳过
//        map = ["resultType":"result_type_skip"]
//        resultBlock?(map)
        isJump = true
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


//广点通的协议
extension GroMoreAd:GDTRewardedVideoAdDelegate{
    /**
     广告数据加载成功回调
     */
    func gdt_rewardVideoAdDidLoad(_ rewardedVideoAd: GDTRewardVideoAd) {
        self.isGDTVideoLoaded = true
    }
    
    

    /**
     视频数据下载成功回调，已经下载过的视频会直接回调
     */
    func gdt_rewardVideoAdVideoDidLoad(_ rewardedVideoAd: GDTRewardVideoAd) {
        if !self.isGDTVideoLoaded {
                 return
        }
        if !(self.rewardGDTVideoAd?.isAdValid ?? true) {
            return;
        }
            
        self.rewardGDTVideoAd?.show(fromRootViewController: TWLUIUtil.window()?.rootViewController ?? UIViewController())
    }
   

    /**
     视频播放页即将展示回调
     */
    func gdt_rewardVideoAdWillVisible(_ rewardedVideoAd: GDTRewardVideoAd) {
        isJump = true
    }

    /**
     视频广告曝光回调
     */
    func gdt_rewardVideoAdDidExposed(_ rewardedVideoAd: GDTRewardVideoAd) {
        
    }

    /**
     视频播放页关闭回调
     */
    func gdt_rewardVideoAdDidClose(_ rewardedVideoAd: GDTRewardVideoAd) {
        resutCallBack()
    }
    

    /**
     视频广告信息点击回调
     */
    func gdt_rewardVideoAdDidClicked(_ rewardedVideoAd: GDTRewardVideoAd) {
        
    }

    /**
     视频广告各种错误信息回调
     */
    func gdt_rewardVideoAd(_ rewardedVideoAd: GDTRewardVideoAd, didFailWithError error: any Error) {
        if let nsError = error as NSError? {
            print("广告错误码：\(nsError.code)")
            print("广告错误描述：\(nsError.localizedDescription)")
            errorCode = "\(nsError.code)"
            errorText = nsError.localizedDescription
        }
        
        if let next = splashAdCounter.next() {
            loadAd(counter: next)
        } else{
//            map = ["code":GroMoreAd.RESULT_CODE_FAIL,
//                   "msg":"广告展示失败"]
//            resultBlock?(map)
        }
    }


    /**
     视频广告播放达到激励条件回调
     */
    func gdt_rewardVideoAdDidRewardEffective(_ rewardedVideoAd: GDTRewardVideoAd, info: [AnyHashable : Any]) {
        let model = rewardedVideoAd
        
//        map = ["resultType":"result_type_reward_through",
//               "rewardName":"",
//               "rewardAmount":"",
//               "rewardPropose":""]
//        resultBlock?(map)
        isReward = true
    }
    

    /**
     视频广告视频播放完成
     */
    func gdt_rewardVideoAdDidPlayFinish(_ rewardedVideoAd: GDTRewardVideoAd) {
        
    }

}

///快手广告协议
extension GroMoreAd:KSRewardedVideoAdDelegate{
    /**
     * 激励|已加载广告数据
     */
    func rewardedVideoAdDidLoad(_ rewardedVideoAd: KSRewardedVideoAd) {
        
    }
    
    /**
     * 激励|视频广告从请求到缓存到展示发生任何失败均调用此方法
     */
    func rewardedVideoAd(_ rewardedVideoAd: KSRewardedVideoAd, didFailWithError error: (any Error)?) {
        if let nsError = error as NSError? {
            print("广告错误码：\(nsError.code)")
            print("广告错误描述：\(nsError.localizedDescription)")
            errorCode = "\(nsError.code)"
            errorText = nsError.localizedDescription
        }
        
        if let next = splashAdCounter.next() {
            loadAd(counter: next)
        } else{
//            map = ["code":GroMoreAd.RESULT_CODE_FAIL,
//                   "msg":"广告展示失败"]
//            resultBlock?(map)
        }
    }
    
    /**
     * 激励|缓存视频等资源成功时调用此方法，收到此回调后广告才能开始展示，否则资源是未下载完成的
     */
    func rewardedVideoAdVideoDidLoad(_ rewardedVideoAd: KSRewardedVideoAd) {
        rewardedVideoAd.show(fromRootViewController: TWLUIUtil.window()?.rootViewController ?? UIViewController())
    }
    
    /**
     * 激励|视频广告即将可见
     */
    func rewardedVideoAdWillVisible(_ rewardedVideoAd: KSRewardedVideoAd) {
        
    }
    
    
    /**
     * 激励|视频广告已经可见
     */
    func rewardedVideoAdDidVisible(_ rewardedVideoAd: KSRewardedVideoAd) {
        
    }
    
    /**
     * 激励|视频广告即将关闭
     */
    func rewardedVideoAdWillClose(_ rewardedVideoAd: KSRewardedVideoAd) {
        
    }
    
    /**
     * 激励|视频广告已经关闭
     */
    func rewardedVideoAdDidClose(_ rewardedVideoAd: KSRewardedVideoAd) {
        resutCallBack()
    }
    /**
     * 激励|视频广告被点击
     */
    func rewardedVideoAdDidClick(_ rewardedVideoAd: KSRewardedVideoAd) {
        
    }
    
    /**
     * 激励|视频广告播放完成或发生错误
     */
    func rewardedVideoAdDidPlayFinish(_ rewardedVideoAd: KSRewardedVideoAd, didFailWithError error: (any Error)?) {
        
    }
    
    /**
     * 激励|视频广告开始播放
     */
    func rewardedVideoAdStartPlay(_ rewardedVideoAd: KSRewardedVideoAd) {
        
    }

//    #pragma mark - 用户相关行为回调
    /**
     * 激励|广告被点击跳过
     */
    func rewardedVideoAdDidClickSkip(_ rewardedVideoAd: KSRewardedVideoAd) {
        //广告跳过
//        map = ["resultType":"result_type_skip"]
//        resultBlock?(map)
        isJump = true
    }
    
    /**
     * 激励|用户获得奖励时回调
     */
    func rewardedVideoAd(_ rewardedVideoAd: KSRewardedVideoAd, hasReward: Bool) {
//        map = ["resultType":"result_type_reward_through",
//               "rewardName":"",
//               "rewardAmount":"",
//               "rewardPropose":""]
//        resultBlock?(map)
        isReward = true
    }
    
    /**
     * 激励|分阶段奖励回调（激励广告新玩法，相关政策请联系商务或技术支持）
     */
    
//    - (void)rewardedVideoAd:(KSRewardedVideoAd *)rewardedVideoAd
//                  hasReward:(BOOL)hasReward
//                   taskType:(KSAdRewardTaskType)taskType
//            currentTaskType:(KSAdRewardTaskType)currentTaskType;
    
}



extension GroMoreAd{
    
    //第几次请求 到了第二次都是走的补量了
    enum Counter {
        case first
        case second
        
        func next() -> Counter? {
            switch self {
            case .first: return .second
            case .second: return .second
            }
        }
    }
    
    //补量枚举
    enum Platform: CaseIterable {
        case BUAdSDK, GDTSKD, KSKD
        /// 补量第一条
        var firstSlotID: String {
            switch self {
            case .BUAdSDK: return "964665860"
            case .GDTSKD: return "1126400222560573"
            case .KSKD: return "25658000001"
            }
        }
    }
    
}

