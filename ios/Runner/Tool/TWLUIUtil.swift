//
//  TWLUIUtil.swift
//  Runner
//
//  Created by 海风微抚 on 2025/3/14.
//

import Foundation
import UIKit
import AVKit
import CoreTelephony
import CoreBluetooth

public class TWLUIUtil {
    
    let Appdelegate = UIApplication.shared.delegate as? AppDelegate
    
    class func topVC () -> UIViewController? {
        let app = UIApplication.shared.delegate as? AppDelegate
        return presentedVC(topVC: app?.window?.rootViewController)
    }
    
    class func presentedVC (topVC: UIViewController?) -> UIViewController? {
        if topVC == nil {
            return nil
        } else {
            if topVC!.presentedViewController != nil {
                return presentedVC(topVC: topVC!.presentedViewController)
            } else {
                if topVC?.isKind(of: UITabBarController.self) ?? false {
                    let tabVC = topVC as? UITabBarController
                    let selectedVC = tabVC?.selectedViewController
                    return selectedVC
                } else {
                    return topVC
                }
            }
        }
    }
    
    class func visibleVC() -> UIViewController? {
        let topVC = self.topVC()
        if topVC?.isKind(of: UINavigationController.self) ?? false {
            let navVC = topVC as? UINavigationController
            return navVC?.visibleViewController
        } else {
            return topVC
        }
    }
    
    /// 用颜色生成图片
    /// - Parameters:
    ///   - color: color description
    ///   - size: size description
    /// - Returns: description
    class func generateImage(color: UIColor, size:CGSize) -> UIImage {
        let view = UIView(frame: CGRect(origin: .zero, size: size))
        view.backgroundColor = color
        let renderer = UIGraphicsImageRenderer(bounds: view.bounds)
        return renderer.image { rendererContext in
            view.layer.render(in: rendererContext.cgContext)
        }
    }
}


extension TWLUIUtil{
    
    class func calcCircleCoordinateWithCenter(center:CGPoint ,angle: CGFloat,radius:CGFloat) -> CGPoint{
        let x2 = radius * cos(angle * .pi / 180)
        let y2 = radius * sin(angle * .pi / 180)
        //        dPrint("===x===\(x2)====\(center.x)=====y===\(y2)====\(center.y)===")
        return CGPoint(x: center.x + x2, y: center.y + y2)
    }
    
    class func calcCircleCoordinateAngleWithCenter(center:CGPoint ,angle: CGFloat,radius:CGFloat) -> CGPoint{
        let x2 = radius * cos(angle )
        let y2 = radius * sin(angle )
        //        dPrint("===x===\(x2)====\(center.x)=====y===\(y2)====\(center.y)===")
        return CGPoint(x: center.x + x2, y: center.y + y2)
    }
    
    /// 计算三点之间的角度
    ///
    /// - Parameters:
    ///   - p1: 点1
    ///   - p2: 点2（也是角度所在点）
    ///   - p3: 点3
    /// - Returns: 角度（180度制）
    class  func getAnglesWithThreePoints(p1:CGPoint,p2:CGPoint,p3:CGPoint) -> Double {
        
        let v1 = CGVector(dx: p1.x - p2.x, dy: p1.y - p2.y)
        let v2 = CGVector(dx: p3.x - p2.x, dy: p3.y - p2.y)
        
        let angle = atan2(v2.dy, v2.dx) - atan2(v1.dy, v1.dx)
        //          dPrint("===angle====\(angle)===")
        return angle
    }
    
    
    /// 获取字符出现的位置信息(支持多次位置获取)
    /// - Parameter string: 原始文本
    /// - Parameter inString: 需要查找的字符
    class func rangeOfString(string:NSString, andInString inString:String) -> [NSRange] {
        
        var arrRange = [NSRange]()
        var _fullText = string
        var rang:NSRange = _fullText.range(of: inString)
        
        while rang.location != NSNotFound {
            var location:Int = 0
            if arrRange.count > 0 {
                if arrRange.last!.location + arrRange.last!.length < string.length {
                    location = arrRange.last!.location + arrRange.last!.length
                }
            }
            
            _fullText = NSString.init(string: _fullText.substring(from: rang.location + rang.length))
            
            if arrRange.count > 0 {
                rang.location += location
            }
            arrRange.append(rang)
            
            rang = _fullText.range(of: inString)
        }
        
        return arrRange
    }
    
    /// 获取字符出现的位置信息(支持多次位置获取)
    /// - Parameter string: 原始文本
    /// - Parameter inString: 需要查找的字符
    class func getMutableString(string:NSString, inString:String,font:UIFont,color:UIColor) -> NSMutableAttributedString {
        if string.contains(inString) == false {
            return NSMutableAttributedString(string: string as String)
        }
        let  rang:NSRange = string.range(of: inString)
        let mutableString = NSMutableAttributedString(string: string as String)
        mutableString.addAttributes([.font:font,
                                     .foregroundColor:color],
                                    range: rang)
        
        return mutableString
    }
}





extension TWLUIUtil{
    
    /// 获取设备原始字符串  iphone 7,1
    static func getDeviceIdentifier() ->String  {
        var systemInfo = utsname()
        uname(&systemInfo)
        let mirror = Mirror(reflecting: systemInfo.machine)
        
        let identifier = mirror.children.reduce("") { identifier, element in
            guard let value = element.value as? Int8, value != 0 else { return identifier }
            return identifier + String(UnicodeScalar(UInt8(value)))
        }
        return identifier
    }
}


extension TWLUIUtil{
    class func window() -> UIWindow?{
        var window:UIWindow?
        if #available(iOS 13, *) {
            if #available(iOS 15, *) {
                window = UIApplication.shared.connectedScenes
                    .map({ $0 as? UIWindowScene })
                    .compactMap({ $0 })
                    .first?.windows.first
            }else{
                window = UIApplication.shared.windows.first
            }
        }else{
            window = UIApplication.shared.keyWindow
        }
        
        return window
    }
}

/**横竖屏操作*/
extension TWLUIUtil{
    ///横屏
    class func setLandscapeScreen(){
        
        let app = UIApplication.shared.delegate as! AppDelegate
        if #available(iOS 16.0, *) {
            
            let windowScene = app.window?.windowScene
            windowScene?.requestGeometryUpdate(.iOS(interfaceOrientations: .landscapeRight)) { error in
                print("---requestGeometryUpdate 处理拒绝请求 \n\n")
            }
            UIViewController.attemptRotationToDeviceOrientation()
        } else {
            
            let value = UIDeviceOrientation.landscapeRight.rawValue
            UIDevice.current.setValue(value, forKey: "orientation")
            UIViewController.attemptRotationToDeviceOrientation()
        }
    }
    ///竖屏
    class func setVerticalScreen(){
        
        let app = UIApplication.shared.delegate as! AppDelegate
        app.application(UIApplication.shared, supportedInterfaceOrientationsFor: TWLUIUtil.visibleVC()?.view.window)
        
        if #available(iOS 16.0, *) {
            
            let windowScene = app.window?.windowScene
            windowScene?.requestGeometryUpdate(.iOS(interfaceOrientations: .portrait)) { error in
                print("---requestGeometryUpdate 处理拒绝请求 \n\n")
            }
            UIViewController.attemptRotationToDeviceOrientation()
        } else {
            let value = UIDeviceOrientation.portrait.rawValue
            
            UIDevice.current.setValue(value, forKey: "orientation")
            UIViewController.attemptRotationToDeviceOrientation()
        }
    }
}


extension TWLUIUtil{
    
    //压缩图片 到指定字节
    static func compressImage(image: UIImage, maxSize: Int,targetSize:CGSize = CGSizeMake(750, 1000)) -> Data? {
        var compression: CGFloat = 1.0
        let maxCompression: CGFloat = 0.1
        let targetSize = targetSize //指定尺寸
        let scale = UIScreen.main.scale //根据设备屏幕缩放比例调整尺寸
        var imageData = image.jpegData(compressionQuality: compression)
        var imageSize = imageData?.count ?? 0
        var sizeExceeded = imageSize > maxSize
        
        while sizeExceeded && compression > maxCompression {
            compression -= 0.1
            imageData = image.jpegData(compressionQuality: compression)
            imageSize = imageData?.count ?? 0
            sizeExceeded = imageSize > maxSize
        }
        
        
        if let imageSource = CGImageSourceCreateWithData(imageData! as CFData, nil) {
            let options: [CFString: Any] = [
                kCGImageSourceThumbnailMaxPixelSize: max(targetSize.width, targetSize.height) * scale,
                kCGImageSourceCreateThumbnailFromImageAlways: true,
                kCGImageSourceCreateThumbnailWithTransform: true]
            
            if let scaledImage = CGImageSourceCreateThumbnailAtIndex(imageSource, 0, options as CFDictionary) {
                if let scaledImageData = UIImage(cgImage: scaledImage).jpegData(compressionQuality: compression) {
                    imageData = scaledImageData
                }
            }
        }
        return imageData
        
    }
}

