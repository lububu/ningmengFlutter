//
//  YMManager.swift
//  Runner
//
//  Created by 海风微抚 on 2025/5/23.
//

import Foundation
import UIKit

///友盟管理
class YMManager: NSObject {
    let umAppkey = "67bec6309a16fe6dcd52a633"
    
    static let shared = YMManager()
    
    var isInit:Bool = false
    
    
    func initYM(){
        
        if isInit{
            return
        }
        
        if GroMoreAd.shared.isAgreePrivacy == false{
            return
        }
        
#if DEBUG
        UMConfigure.setLogEnabled(true)
#endif
        UMConfigure.initWithAppkey(umAppkey, channel: "App Store")
       
        isInit = true
    }
    
    
    
    
}
