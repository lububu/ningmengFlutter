//
//  SplashCustomView.swift
//  Runner
//
//  Created by 海风微抚 on 2025/9/29.
//

///开屏的自定义视图
class SplashCustomView:UIView{
    
    var count = 5
    
    //关闭回调
    var closeActionBlack: (() -> Void)?
    
    //倒计时的按钮  75 35
    lazy var countdownBtn:UIButton = {
        let view = UIButton(type: .custom)
        view.setTitle("关闭 5s", for: .normal)
        view.titleLabel?.textAlignment = .center
        view.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        view.setTitleColor(UIColor.white, for: .normal)
        view.layer.cornerRadius = adaptation(35 * 0.5)
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor(hex:"707070").cgColor
        view.layer.masksToBounds = true
        view.backgroundColor = .black.withAlphaComponent(0.6)
        
        view.addTarget(self, action: #selector(countCloseAction), for: .touchUpInside)
        
        return view
    }()
    
    lazy var centerMonthView:UILabel = {
        let view = UILabel()
        view.font = UIFont.systemFont(ofSize: 14)
        view.text = "开通月卡免开屏"
        view.textAlignment = .center
        view.textColor = .white
        
        view.layer.cornerRadius = adaptation(48 * 0.5)
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor(hex:"707070").cgColor
        view.layer.masksToBounds = true
        view.backgroundColor = .black.withAlphaComponent(0.6)
        return view
    }()
    
    //下面logo的视图
    lazy var bottomView:UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    //96  28
    lazy var logoImgView:UIImageView = {
        let view = UIImageView(image: UIImage(named: "splash_logo"))
        return view
    }()
    
    
    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
            let hitView = super.hitTest(point, with: event)
            if hitView == self {
                return nil
            }
            return hitView
        }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setViews(){
        
        self.addSubview(countdownBtn)
        countdownBtn.frame = CGRectMake(Screen_width - adaptation(15) - adaptation(75), safeTopH + adaptation(5), adaptation(75), adaptation(35))
        
        self.addSubview(centerMonthView)
        centerMonthView.frame = CGRectMake(Screen_width / 2 - adaptation(171) / 2, safeTopH + adaptation(0), adaptation(171), adaptation(48))
        
        
//        self.addSubview(bottomView)
//        bottomView.frame = CGRectMake(0, Screen_height - adaptation(104), Screen_width, adaptation(104))
//        
//        bottomView.addSubview(logoImgView)
//        logoImgView.frame = CGRectMake(Screen_width / 2 - adaptation(48), adaptation(104 * 0.5) - adaptation(28 * 0.5), adaptation(96), adaptation(28))
        
        
    }
    
    
    //开始计时
    func startTime (){
        
        GCDTimerManager.share.scheduledDispatchTimer(withName: "SplashCustomView", timeInterval: 1.0, queue: DispatchQueue.main, repeats: true) {[weak self] in
            guard let `self` = self else { return }
            
            if count <= 0 {
                countCloseAction()
                return
            }
            
            countdownBtn.setTitle("关闭 \(count)s", for: .normal)
            count -= 1
            
        }
        
    }
    
    
    //停止
    func stopShow(){
        self.removeFromSuperview()
        GCDTimerManager.share.destoryTimer(withName: "SplashCustomView")
    }
    
    //主动点击关闭
    @objc func countCloseAction(){
        closeActionBlack?()
        stopShow()
    }
    
    
}
