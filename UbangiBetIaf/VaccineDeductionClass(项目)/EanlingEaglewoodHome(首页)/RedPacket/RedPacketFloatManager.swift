
import UIKit

/// Objective C调用
@objc enum RedPacketFloatDisplayScene: Int {
    case home       = 0x000001     // 1 << 0
    case party      = 0x000010     // 1 << 1
    case moment     = 0x000100     // 1 << 2
    case message    = 0x001000     // 1 << 3
    case mine       = 0x010000     // 1 << 4
    
    case none       = 0
}

@objcMembers
class RedPacketFloatManager: NSObject {
    
    static let manager = RedPacketFloatManager()
    
    static var cacheList: [[String : Any]]? {
        return manager.cacheList
    }
    
    private var cacheList: [[String : Any]]?
    private var redNumber = 0
    
    private var floatView: RedPacketFloatView
    private var currentScene: DisplayScene = .none
    private var timer: Timer?
    
    static func start(_ hostView: UIView?, fire: Bool = true) {
        manager.start(fire: fire)
        guard let _ = hostView else {
            UIApplication.shared.delegate?.window??.addSubview(manager.floatView)
            return
        }
        hostView?.addSubview(manager.floatView)
    }
    
    static func stop() {
        manager.stop()
    }
    
    private func start(fire: Bool = true) {
        stop()
        timer = Timer.scheduledTimer(withTimeInterval: 300, repeats: true, block: { [weak self] timer in
            guard let self = self else { return }
            self.requestRedEnvelopeDelivery()
        })
        if fire {
            timer?.fire()
        }
        
        NotificationCenter.default.addObserver(forName: .fullRedBag, object: nil, queue: .main) { [weak self] notification in
            guard let self = self else { return }
            self.requestRedEnvelopeDelivery()
        }
    }
    
    private func stop() {
        timer?.invalidate()
        timer = nil
        redNumber = 0
        cacheList = []
        NotificationCenter.default.removeObserver(self)
    }
    
    static func requestRedEnvelopeDelivery() {
        manager.requestRedEnvelopeDelivery()
    }
    
    private func requestRedEnvelopeDelivery(_ handler: ((Int, [[String : Any]]) -> ())? = nil) {
        RequestManager.shareInstance().qyFunc_request(withPath: "live/redenvelopet/redEnvelopeDelivery", pamameters: [:]) { responseObject in
            guard
                let responseDict = responseObject as? [String : Any],
                let d = responseDict["d"] as? [String : Any]
            else { return }
            
            let red_number = d["red_number"] as? Int ?? 0
            let list = d["list"] as? [[String : Any]] ?? []
            
            NotificationCenter.default.post(name: .redEnvelopeDelivery, object: nil, userInfo: ["list" : list])
            
            self.redNumber = red_number
            self.cacheList = list
            self.updateFloatViewDisplayStatus()
        } qyFiaHandler: { error in
        }
    }
    
    private override init() {
        let screenW = UIScreen.main.bounds.size.width
        let screenH = UIScreen.main.bounds.size.height
        let floatW = ScaleWidth(50)
        let floatH = ScaleWidth(46)
        floatView = RedPacketFloatView(frame: CGRect(x: screenW - floatW - 10, y: screenH * 0.6, width: floatW, height: floatH))
        
        super.init()
        updateFloatViewDisplayStatus()
    }
}

@objc
extension RedPacketFloatManager {
    private struct DisplayScene: OptionSet {
        let rawValue: Int

        static let home     = DisplayScene(.home)
        static let party    = DisplayScene(.party)
        static let moment   = DisplayScene(.moment)
        static let message  = DisplayScene(.message)
        static let mine     = DisplayScene(.mine)
        
        static let none     = DisplayScene(.none)
        
        init(rawValue: Int) {
            self.rawValue = rawValue
        }
        
        init(_ scene: RedPacketFloatDisplayScene) {
            self.rawValue = scene.rawValue
        }
    }
    
    @objc static func enter(_ scene: RedPacketFloatDisplayScene) {
        RedPacketFloatManager.manager.currentScene.insert(DisplayScene(rawValue: scene.rawValue))
        RedPacketFloatManager.manager.updateFloatViewDisplayStatus()
        // 切换tab刷新数据
        if RedPacketFloatManager.manager.isInDisplayScene() {
            RedPacketFloatManager.manager.requestRedEnvelopeDelivery()
        }
    }
    
    @objc static func leave(_ scene: RedPacketFloatDisplayScene) {
        RedPacketFloatManager.manager.currentScene.remove(DisplayScene(rawValue: scene.rawValue))
        RedPacketFloatManager.manager.updateFloatViewDisplayStatus()
    }
    
    func updateFloatViewDisplayStatus() {
        floatView.isHidden = !isInDisplayScene() || (redNumber < 1)
        floatView.redNumber = redNumber
    }
    
    func isInDisplayScene() -> Bool {
        if currentScene.contains(.home) {
            return true
        }
        
        if currentScene.contains(.party) {
            return true
        }
        return false
    }
}

extension Notification.Name {
    static let fullRedBag = Notification.Name("YZERoomFullRedBagNotification")
    static let redEnvelopeDelivery = Notification.Name("RedEnvelopeDeliveryNotification")
}

