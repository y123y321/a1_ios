//

import UIKit

class GiftWallDetailVC: UIViewController {
    
    var userModel: GiftWallUserModel!
    var model: YZEHomePageBaseGiftListModel!
    
    var bgScrollView = UIScrollView()
    var headerView = GiftWallMainHeaderView()
    var borderImgView = UIImageView(image: UIImage(named: "gift_wall_bg_big"))
    var donorImgView = UIImageView(image: UIImage(named: "gift_wall_donor_icon"))
    
    lazy var donorLabel = {
        let lb = UILabel()
        lb.font = GlobelRegularFont(12)
        lb.textColor = .white
        return lb
    }()
    
    var iconImgView = UIImageView()
    
    lazy var giftNameLabel = {
        let lb = UILabel()
        lb.font = GlobelMediumFont(24)
        lb.textColor = .white
        return lb
    }()
    
    var valueLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        getData()
    }
    
    func setupUI() {
        gk_backStyle = .white
        gk_navTitle = "礼物墙"
        gk_navTitleColor = .white
        gk_navBackgroundColor = .clear
        gk_statusBarStyle = .lightContent
        
        view.layer.contents = UIImage(named: "gift_wall_bg")?.cgImage
        
        view.addSubview(bgScrollView)
        let contentView = UIView()
        bgScrollView.addSubview(contentView)
        contentView.addSubview(headerView)
        contentView.addSubview(borderImgView)
        contentView.addSubview(donorImgView)
        contentView.addSubview(donorLabel)
        contentView.addSubview(iconImgView)
        contentView.addSubview(giftNameLabel)
        contentView.addSubview(valueLabel)
        
        headerView.snp.makeConstraints { make in
            make.left.top.right.equalToSuperview()
        }
        
        bgScrollView.snp.makeConstraints { make in
            make.top.equalTo(gk_navigationBar.snp.bottom)
            make.centerX.width.equalToSuperview()
            make.bottom.equalToSuperview()
        }
        
        contentView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.left.width.equalToSuperview()
            make.right.lessThanOrEqualToSuperview()
            make.bottom.lessThanOrEqualToSuperview()
        }
        
        borderImgView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
            make.top.equalTo(headerView.snp.bottom).offset(ScaleWidth(25))
            make.size.equalTo(CGSize(width: ScaleWidth(280), height: ScaleWidth(425)))
        }
        
        donorImgView.snp.makeConstraints { make in
            make.left.equalTo(borderImgView).offset(ScaleWidth(32))
            make.top.equalTo(borderImgView).offset(ScaleWidth(26))
        }
        
        donorLabel.snp.makeConstraints { make in
            make.centerY.equalTo(donorImgView)
            make.left.equalTo(donorImgView.snp.right).offset(ScaleWidth(2))
        }
        
        donorImgView.isHidden = true
        donorLabel.isHidden = true
        
        iconImgView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(borderImgView).offset(ScaleWidth(60))
            make.size.equalTo(CGSize(width: ScaleWidth(204), height: ScaleWidth(204)))
        }
        
        giftNameLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(iconImgView.snp.bottom).offset(ScaleWidth(16))
        }
        
        valueLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(giftNameLabel.snp.bottom).offset(ScaleWidth(5))
        }
    }
    
    func getData() {
        headerView.userModel = userModel
        
        giftNameLabel.text = model.gift_log_gift_name
        iconImgView.qyFunc_setImage(withUrl: model.gift_log_gift_logo)
        
        let attach = NSTextAttachment()
        attach.image = UIImage(named: "gift_wall_coin")
        attach.bounds = CGRect(origin: CGPoint(x: 0, y: -2), size: CGSize(width: 12, height: 12))
        let attr = NSMutableAttributedString(attachment: attach)
        attr.append(NSAttributedString(string: " " + model.user_gift_get_gift_coin, 
                                       attributes: [.foregroundColor : UIColor.white,
                                                    .font : GlobelRegularFont(12)]))
        valueLabel.attributedText = attr
        
        let param = ["user_gift_get_id" : model.user_gift_get_id, "gift_id" : model.gift_id]
        QYCLA_CommonRequestManager.qyFunc_getUserGiftDetail(param) {[weak self] responseObject in
            guard let self = self, 
                let dict = responseObject as? [String : Any] else { return }
            
            if let nickname = dict["user_nickname"] as? String, !nickname.isEmpty {
                donorLabel.text = "来自\(nickname)的赠送"
                donorLabel.isHidden = false
                donorImgView.isHidden = false
            }
            
            if let gift_log_gift_logo = dict["gift_log_gift_logo"] as? String, !gift_log_gift_logo.isEmpty {
                iconImgView.qyFunc_setImage(withUrl: gift_log_gift_logo)
            }
        }
    }

}
