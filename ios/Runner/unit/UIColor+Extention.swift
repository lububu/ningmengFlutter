//
//  UIColor+Extention.swift
//  StarVation
//
//  Created by yc l on 2022/3/21.
//

import Foundation

extension UIColor{
    var toHexString: String {
        var r: CGFloat = 0
        var g: CGFloat = 0
        var b: CGFloat = 0
        var a: CGFloat = 0
        
        self.getRed(&r, green: &g, blue: &b, alpha: &a)
        
        return String(
            format: "%02X%02X%02X",
            Int(r * 0xff),
            Int(g * 0xff),
            Int(b * 0xff)
        )
    }
    
    convenience init(hex: String,alpha:CGFloat = 1) {
        let newHex = hex.replacingOccurrences(of: "#", with: "")
        
        let scanner = Scanner(string: newHex)
        scanner.scanLocation = 0
        
        var rgbValue: UInt64 = 0
        
        scanner.scanHexInt64(&rgbValue)
        
        let r = (rgbValue & 0xff0000) >> 16
        let g = (rgbValue & 0xff00) >> 8
        let b = rgbValue & 0xff
        
        self.init(
            red: CGFloat(r) / 0xff,
            green: CGFloat(g) / 0xff,
            blue: CGFloat(b) / 0xff, alpha: alpha
        )
    }
}


extension UIColor{
    static  func colorImage(name:String) -> UIColor{
        if let firstImage = UIImage(named: name){
            return UIColor(patternImage: firstImage)
        }
        return UIColor.white
    }

    
}
