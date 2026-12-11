
import UIKit

@objc
class RedPacketFloatView: FragFloatView {

    var imgView = UIImageView()
    var badgeImgView = UIImageView()
    lazy var badgeLabel = {
        let lb = UILabel()
        lb.font = GlobelMediumFont(ScaleWidth(10))
        lb.textColor = .white
        return lb
    }()
    
    var redNumber = 0 {
        didSet {
            badgeImgView.isHidden = redNumber < 1
            let max = 99
            if redNumber > max {
                badgeLabel.text = String(max) + "+"
            } else {
                badgeLabel.text = String(redNumber)
            }
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    override init() {
        super.init()
    }
    
    func setupUI() {
        imgView.image = UIImage(named: "float_fudai")
        badgeImgView.image = UIImage(named: "float_fudai_badge")
        
        addSubview(imgView)
        addSubview(badgeImgView)
        badgeImgView.addSubview(badgeLabel)
        
        imgView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        badgeImgView.snp.makeConstraints { make in
            make.top.right.equalTo(-2)
        }
        
        badgeLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.lessThanOrEqualToSuperview()
            make.height.lessThanOrEqualToSuperview()
        }
        
        clickHanlde = {
            let vc = RedPacketViewController()
            QYCLA_YZEGlobalTool.qyFunc_findCurrentViewControllor().present(vc, animated: true)
        }
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

