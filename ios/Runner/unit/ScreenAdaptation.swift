//
//  YLScreenAdaptation.swift
//  StarVation
//
//  Created by yc l on 2022/3/21.
//

import UIKit


//MARK: 尺寸
let Screen_width = UIScreen.main.bounds.size.width
let Screen_height = UIScreen.main.bounds.size.height

// MARK: - 宽高比
///宽高比 宽/高
let AspectRatio = Screen_width/Screen_height
///获取是否是ipad
let isIpad = UIDevice.current.userInterfaceIdiom == .pad

///获取是否是ipad
let isIpad_129 = isIpad&&Screen_width == 1024

//MARK: -透明度
let alert_Backgroud_alpha: CGFloat = 0.7


// MARK: - 屏幕适配
///适配屏幕宽度
func adaptation(_ value:CGFloat,interval:CGFloat = 0) -> CGFloat!{
    let num = (Screen_width - interval)/(375.0 - interval) * value
    return num
}

///四舍五入 用于不需要小数点的布局  如果有小数点有时候会导致字体高度自撑高度会出现不够
func adaptationInt(_ value:CGFloat,interval:CGFloat = 0) -> CGFloat!{
    return round((Screen_width - interval)/(375.0 - interval) * value)
}

func adaptationWith1284(_ value:CGFloat,interval:CGFloat = 0) -> CGFloat!{
    return (Screen_width - interval)/(1284.0 - interval) * value
}

func adaptationHeight(_ value:CGFloat) -> CGFloat!{
    return (Screen_height) / (765.33) * value
}

func adaptationHeight812(_ value:CGFloat) -> CGFloat!{
    return (Screen_height) / (812) * value
}

func adaptationHeight926(_ value:CGFloat) -> CGFloat!{
    return (Screen_height) / (926) * value
}

func adaptationHeight428(_ value:CGFloat) -> CGFloat!{
    return (Screen_width) / (428) * value
}


func adaptationHeightIpadDevice(_ value:CGFloat) -> CGFloat!{
    return Screen_width/834.0 * value
}

/// 适配ipad
func adaptationHeightIpad(_ number:CGFloat) -> CGFloat{
    return isIpad ? adaptationHeight812(number):adaptation(number)
}

/// 按屏幕宽度比例缩放
func scaleWidth(_ width:CGFloat) -> CGFloat {
    let scale = Screen_width/375
    return width * scale
}

/// 按屏幕高度比例缩放
func scaleHeight(_ height: CGFloat, _ screen: Bool = false) -> CGFloat {
    var scale = 0.0
    //375 812
    if screen == true{
        if Screen_height < 736{
            scale = Screen_width/375
        }else{
            scale = Screen_width/812
        }
    }else{
        scale = Screen_height/812
    }
    return height * scale
}



///1. 获得当前窗口
var LY_WINDOW: UIWindow? {
    get{
        if let app = UIApplication.shared.delegate as? AppDelegate {
            return app.window
        }
        return nil
    }
}


//2. iPhoneX系列
var iphoneX_Series: Bool {
    get {
        if #available(iOS 11.0, *) {
            if let bottom = LY_WINDOW?.safeAreaInsets.bottom , bottom > 0 {
                return true
            }
        }
        return false
    }
}

//2. iPhoneX系列
var iphoneX: Bool {
    get {
        if #available(iOS 11.0, *) {
            if let bottom = LY_WINDOW?.safeAreaInsets.bottom , bottom > 0 {
                return true
            }
        }
        return false
    }
}

var safeXDiff:CGFloat{
    iphoneX ? 0 : 22.0
}

/// 安全区顶部高度
var safeTopH : CGFloat!{
    var height:CGFloat = 0.0
   if #available(iOS 11.0, *) {
       height = LY_WINDOW?.safeAreaInsets.top ?? 0
    }
    return height
}

/// 安全区底部高度
var safeBottomH : CGFloat!{
    var height:CGFloat = 0.0
   if #available(iOS 11.0, *) {
       height = LY_WINDOW?.safeAreaInsets.bottom ?? 0
    }
    return height
}

/// 状态栏高度
var stateH : CGFloat!{
    get {
        if #available(iOS 11.0, *) {
            if let bottom = LY_WINDOW?.safeAreaInsets.bottom , bottom > 0 {
                return 44
            }
        }
        return 20
    }
}

/// 顶部高度
var K_TopHeight : CGFloat!{
    return stateH + 44
}


var noSafeAreaH : CGFloat!{
    var height:CGFloat = 0.0
    if iphoneX_Series {
        if #available(iOS 11.0, *) {
            height = Screen_height - safeTopH - safeBottomH
        } else {
            height = Screen_height
        }
    }
    return height - stateH
}

//防止重复点击
func PreventDuplicateClicks(_ view : UIView ,time : Double = 1){
    view.isUserInteractionEnabled = false
    DispatchQueue.main.asyncAfter(deadline: (.now()) + time) {
        view.isUserInteractionEnabled = true
    }
}

/// app版本信息
struct Version {
    @MainActor static let shared = Version()
    var version: String? {
        return Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
    }
    var numverVersion: String? {
        return version?.replacingOccurrences(of: ".", with: "")
    }
}

//适配ipad 的字体大小
var isIpadDevice:Bool{
    
    if UIDevice.current.userInterfaceIdiom == .pad {
        return true
    } else {
        //iPhone
        return false
    }
}

//app版本号
struct BuildVersion {
    @MainActor static let shared = BuildVersion()
    var version: String {
        return FS(Bundle.main.infoDictionary?["CFBundleVersion"])
    }
    
    var numverBuildVersion: String? {
        return version.replacingOccurrences(of: ".", with: "")
    }
}

func adapName(_ name:String) -> String{
    return isIpad ? (name + "_ipad") : name
}


//MARK:-将对象安全的转换为String
func FS(_ id : Any?)->String
{
    if(id is String){
        return id as! String
    }
    if(id == nil){
        return ""
    }
    return "\(id!)"
}
