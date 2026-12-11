
import UIKit

@objc
class FragFloatView: UIView {
    /// 点击事件
    @objc var clickHanlde: (() -> ())?
    /// 屏幕宽度
    private var screenW: CGFloat = UIScreen.main.bounds.size.width
    /// 屏幕高度
    private var screenH: CGFloat = UIScreen.main.bounds.size.height
    /// 悬浮view 大小
    private var contentSize: CGSize = CGSize(width: 100, height: 100)
    /// 顶部最小 margin
    private let topMinMargin: CGFloat = 88
    /// 底部最小 margin
    private let bottomMinMargin: CGFloat = 88
    /// 左边最小 margin
    private let leftMinMargin: CGFloat = 10
    /// 右边最小 magin
    private let rightMinMargin: CGFloat = 10
    /// 拖动开始时 位置
    private var beginPoint: CGPoint = .zero
    
    /// 点击开始
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        guard let touch = touches.first else {return}
        
        let curPoint = touch.location(in: self)
        let prePoint = touch.previousLocation(in: self)
        
        let offsetX = curPoint.x - prePoint.x
        let offsetY = curPoint.y - prePoint.y
        
        let centerX = offsetX + self.center.x
        let centerY = offsetY + self.center.y
        /// 记录开始位置
        beginPoint = CGPoint(x: centerX, y: centerY)
        
    }
    /// 拖动
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesMoved(touches, with: event)
        guard let touch = touches.first else {return}
        
        let curPoint = touch.location(in: self)
        let prePoint = touch.previousLocation(in: self)
        
        let offsetX = curPoint.x - prePoint.x
        let offsetY = curPoint.y - prePoint.y
        
        let centerX = offsetX + self.center.x
        let centerY = offsetY + self.center.y
        /// 拖动
        self.center = CGPoint(x: centerX, y: centerY)
    
    }
    /// 点击结束
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        guard let touch = touches.first else {return}
        let curPoint = touch.location(in: self)
        let prePoint = touch.previousLocation(in: self)
        
        let offsetX = curPoint.x - prePoint.x
        let offsetY = curPoint.y - prePoint.y
        
        let centerX = offsetX + self.center.x
        let centerY = offsetY + self.center.y
        
        let endPoint = CGPoint(x: centerX, y: centerY)
        /// 区分点击和拖动
        if endPoint == beginPoint { /// 点击
            // TODO: 处理点击事件
            clickHanlde?()
        } else { /// 拖动
            correctLocation()
        }
    }
    /// 修正位置 动画吸附在屏幕两侧
    func correctLocation() {
    
        var endCenter = center
        endCenter.x = center.x > screenW * 0.5 ? screenW - (rightMinMargin + contentSize.width * 0.5) : (leftMinMargin + contentSize.width * 0.5)
        
        if center.y < (topMinMargin + contentSize.height * 0.5) {
            endCenter.y = (topMinMargin + contentSize.height * 0.5)
        } else if center.y > screenH - (bottomMinMargin + contentSize.height * 0.5) {
            endCenter.y = screenH - (bottomMinMargin + contentSize.height * 0.5)
        }
        UIView.animate(withDuration: 0.25) {
            self.center = endCenter
        }
        
    }
    func setupSubview() {}
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupSubview()
    }
        
    init() {
        super.init(frame: CGRect(x: 0, y: 0, width: contentSize.width, height: contentSize.height))
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        contentSize = frame.size
    }
}

