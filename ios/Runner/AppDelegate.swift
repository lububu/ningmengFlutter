import Flutter
import AdReport
import AppTrackingTransparency
import AdSupport
import UIKit
import AVFoundation
import Common
import RongIMLibCore
//import Pigeon
//import AdSupport

// @main
// @objc class AppDelegate: FlutterAppDelegate {
//   override func application(
//     _ application: UIApplication,
//     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//   ) -> Bool {
//     GeneratedPluginRegistrant.register(with: self)
//     return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//   }
// }

//版本号 请求


@main
@objc class AppDelegate: FlutterAppDelegate {
    
    var appInfo:[String:Any] = [:]
    //通知的值
    var notificationMap:[String:Any]? = nil
    var isSupportWx: Bool = false
    var isSupportQQ: Bool = false
    
    var channelAds:FlutterMethodChannel?
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        // 设置代理
        UNUserNotificationCenter.current().delegate = self
        
        setupAppInfo();
        //初始化友盟
        YMManager.shared.initYM()
        
        
        
        let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
        
        
        //初始化flutter 广告pigeon通讯
        SetUpAdInterface(controller.binaryMessenger, AdServiceImpl())
        GroMoreAdNew.shared.adCallBack = AdCallback(binaryMessenger: controller.binaryMessenger)
        
        
        
        let channel = FlutterMethodChannel(name: "plugins.flutter.mika/appinfo",
                                           binaryMessenger: controller.binaryMessenger)
        
//        channelAds = FlutterMethodChannel(name: "plugins.flutter.mika/notification",
//                                           binaryMessenger: controller.binaryMessenger)
        
        channel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
            if call.method == "getAppInfo" {
                result(self.appInfo)
            }else if call.method == "getIdfa" {
                self.getIdfa()
            }else if call.method == "getAppAction"{//通知回传处理
                result(self.notificationMap)
                self.notificationMap = nil
            }else {
                result(FlutterMethodNotImplemented)
            }
        }
        
        let channelAds = FlutterMethodChannel(name: "plugins.flutter.mika/ttad",
                                           binaryMessenger: controller.binaryMessenger)
        channelAds.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
            if call.method == "getTTADInfo" {
                
                var count = 0
                
                if let dic = call.arguments as? [String:Any] ,let codeId = dic["codeId"] as? String{
                    GroMoreAd.shared.loadAd(slotId:codeId)
                }else{
                    GroMoreAd.shared.loadAd()
                }
                
                GroMoreAd.shared.resultBlock = { (info) in
                    
                    if count == 0{
                        result(info)
                        count += 1
                    }
//                    do {
//                        try result(info)
//                    } catch  {
//                        print("flutter 原生通信报错")
//                    }
                }
            }else if call.method == "agreePrivacy"{//同意隐私政策
                GroMoreAd.shared.isAgreePrivacy = true
                GroMoreAd.shared.initAd()
                GroMoreAdNew.shared.isAgreePrivacy = true
                GroMoreAdNew.shared.initAd()
                YMManager.shared.initYM()
            }else if call.method == "appIconBadgeNumber"{//设置图标的通知数量
                if let dic = call.arguments as? [String:Any] ,let badge = dic["badgeNumber"] as? Int{
                    self.setAppIconBadgeNumber(badge)
                }
            }
            else {
                result(FlutterMethodNotImplemented)
            }
        }
        
        
        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 2) {
            self.getIdfa()
            GroMoreAd.shared.initAd()
            GroMoreAdNew.shared.initAd()
        }
        
        GeneratedPluginRegistrant.register(with: self)
        
        self.notificationRemoveAll()
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
    override func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
        let deviceId = deviceToken.map{ String(format: "%02.2hhx", $0) }.joined()
//        dPrint("deviceToken2:\(deviceId)")
//        LYCacheManager.saveToken(token: deviceId)
        RCCoreClient.shared().setDeviceTokenData(deviceToken)
        
    }
    
    // 点击通知的回调
    override func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        // 在这里处理通知点击后的逻辑，例如根据userInfo跳转到特定页面
        print("点击了通知，userInfo: \(userInfo)")
        if let rc = userInfo["rc"] as? [String:Any],let conversationType = rc["cType"] as? String,let tid = rc["tId"]{
            //通知flutter那边，点击了融云消息
            notificationMap = [:]
            notificationMap?["action"] = conversationType
            notificationMap?["extra"] = ["targetId":tid]
            
//            channelAds.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
//                if call.method == "getNotificationMsg"{//通知消息处理
//                    result(["type":1])
//                }else {
//                    result(FlutterMethodNotImplemented)
//                }
//            }
//            // 原生执行回调
//            channelAds?.invokeMethod("getNotificationMsg", arguments:["type":1]) { result in
//                print("Flutter 返回: \(result ?? "无返回值")")
//            }
            
            print(userInfo)
        }
        
        completionHandler()
    }
    // 处理后台或应用未启动时，点击通知的回调
    override func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        print("后台点击了通知")
        completionHandler([.alert,.badge,.sound])
    }
    

    private func getNativeMessage(result: FlutterResult) {
        result("ios原生传过去的值")
    }
    
    
    
    private func setupAppInfo() {
        // 获取设备信息并返回
        appInfo["_appid"] = AdReport.appid
        appInfo["_device_id"] = AdReport.device
        appInfo["_version"] = AdReport.build
        appInfo["_version_name"] = AdReport.version
        appInfo["_channel"] = AdReport.channel
        appInfo["_model"] = AdReport.model
        appInfo["_idfv"] = UIDevice.current.identifierForVendor?.uuidString
        appInfo["_support_wx"] = "\(isSupportWx)"
        appInfo["_support_qq"] = "\(isSupportQQ)"
        appInfo["_caid"] = UserAgent.shared.getCAIDParametersJsonString()
    }
    
    func getIdfa(){
        if #available(iOS 14.3, *) {
            ATTrackingManager.requestTrackingAuthorization { (status) in
                switch status {
                case .denied:
                    print("用户拒绝")
                    break
                case .authorized:
                    print("用户允许")
                    print("IDFA:\(ASIdentifierManager.shared().advertisingIdentifier.uuidString)")
                    self.appInfo["_idfa"] = ASIdentifierManager.shared().advertisingIdentifier.uuidString
                    self.reportDevice()
                    break
                case .notDetermined:
                    print("用户没有选择")
                default:
                    break
                }
            }
        }else{
            if #available(iOS 14, *) {
                ATTrackingManager.requestTrackingAuthorization { (status) in
                    switch status {
                    case .denied:
                        print("用户拒绝")
                        break
                    case .authorized:
                        print("用户允许")
                        print("IDFA:\(ASIdentifierManager.shared().advertisingIdentifier.uuidString)")
                        self.appInfo["_idfa"] = ASIdentifierManager.shared().advertisingIdentifier.uuidString
                        self.reportDevice()
                        break
                    case .notDetermined:
                        print("用户没有选择")
                    default:
                        break
                    }
                }
            } else {
                // iOS13及之前版本，继续用以前的方式
                //                self.getAsaInfo()
                if ASIdentifierManager.shared().isAdvertisingTrackingEnabled {
                    print("可以获取:\(ASIdentifierManager.shared().advertisingIdentifier.uuidString)")
                    self.appInfo["_idfa"] = ASIdentifierManager.shared().advertisingIdentifier.uuidString
                    self.reportDevice()
                    //                    self.activeData()
                    //                    self.activeChannel()
                } else {
                    print("用户未打开IDFA开关")
                }
            }
        }
    }
    
    override func applicationDidBecomeActive(_ application: UIApplication) {
        notificationRemoveAll()
        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 2) {
            self.getIdfa()
        }
    }
    
    //上报设备数据
    private func reportDevice() {
//        AdReport.reportDeviceHandler(cid:"", aid: "", adName: "") { response in
//            
//        }
    }
    
    //设置图标的数量，为0就消失
    func setAppIconBadgeNumber(_ number: Int) {
        UIApplication.shared.applicationIconBadgeNumber = number
    }
    
    func notificationRemoveAll(){
        //清除通知的消息
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            if settings.authorizationStatus == .authorized {
                // 清除所有通知
                UNUserNotificationCenter.current().removeAllDeliveredNotifications()
            }
        }
    }
    
}




//广告接口协议实现
class AdServiceImpl: NSObject, AdInterface {
    
    func showAdAdModel(_ adModel: AdModel, error: AutoreleasingUnsafeMutablePointer<FlutterError?>) {
        
        if let adId = adModel.adId{
            
            if adModel.adType == 1{
                GroMoreAdNew.shared.showSplashAd(slotid: adId,adModel: adModel)
                print("加载开屏广告")
                return
            }
            
            //调用广告
            GroMoreAdNew.shared.loadAd(slotId:adId,adModel: adModel)
        }
        
    }
    
}
