//

import UIKit

class GiftWallListCell: UICollectionViewCell {
    var bgImgView = UIImageView(image: UIImage(named: "gift_wall_bg_small"))
    var iconImgView = UIImageView()
    var valueLabel = UILabel()
    
    lazy var typeButton = {
        let btn = UIButton(type: .custom)
        btn.adjustsImageWhenHighlighted = false;
        btn.setTitleColor(.white, for: .normal)
        btn.setBackgroundImage(UIImage(named: "gift_item_type_bg"), for: .normal)
        btn.titleLabel?.font = GlobelRegularFont(ScaleWidth(10))
        return btn
    }()
    
    lazy var nameLabel = {
        let lb = UILabel()
        lb.font = GlobelMediumFont(12)
        lb.textColor = .white
        return lb
    }()
    
    lazy var countLabel = {
        let lb = UILabel()
        lb.font = GlobelRegularFont(14)
        lb.textColor = .white
        lb.textAlignment = .center
        lb.backgroundColor = Color(0xE42E4C)
        lb.layer.cornerRadius = ScaleWidth(10)
        lb.layer.masksToBounds = true
        return lb
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(bgImgView)
        contentView.addSubview(iconImgView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(countLabel)
        contentView.addSubview(valueLabel)
        contentView.addSubview(typeButton)
        
        bgImgView.snp.makeConstraints { make in
            make.size.equalTo(CGSize(width: ScaleWidth(102), height: ScaleWidth(154)))
            make.top.centerX.equalToSuperview()
        }
        
        iconImgView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(ScaleWidth(20))
            make.size.equalTo(CGSize(width: ScaleWidth(86), height: ScaleWidth(86)))
        }
        
        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(bgImgView.snp.bottom)
            make.centerX.equalToSuperview()
        }
        
        countLabel.snp.makeConstraints { make in
            make.top.equalTo(-ScaleWidth(6))
            make.right.equalTo(ScaleWidth(5))
            make.height.equalTo(ScaleWidth(20))
            make.width.greaterThanOrEqualTo(ScaleWidth(20))
        }
        
        valueLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(nameLabel.snp.bottom).offset(-ScaleWidth(4))
        }
        
        typeButton.snp.makeConstraints { make in
            make.top.equalTo(ScaleWidth(8))
            make.left.equalTo(ScaleWidth(9))
            make.size.equalTo(CGSize(width: ScaleWidth(24), height: 13))
        }
    }

    func setCellModel(_ model: YZEHomePageBaseGiftListModel) {
        iconImgView.qyFunc_setImage(withUrl: model.gift_log_gift_logo)
        nameLabel.text = model.gift_log_gift_name
        setTagType(model.tag)
        let num = Int(model.total_number) ?? 0
        countLabel.isHidden = (num == 0)
        if num < 100 {
            countLabel.text = "\(num)"
        } else {
            countLabel.text = "99+"
        }
        
        let attach = NSTextAttachment()
        attach.image = UIImage(named: "gift_wall_coin")
        attach.bounds = CGRect(origin: CGPoint(x: 0, y: -2), size: CGSize(width: 12, height: 12))
        let attr = NSMutableAttributedString(attachment: attach)
        attr.append(NSAttributedString(string: " " + model.user_gift_get_gift_coin, 
                                       attributes: [.foregroundColor : UIColor.white,
                                                    .font : GlobelRegularFont(12)]))
        valueLabel.attributedText = attr
    }
    
    func setTagType(_ tag: String) {
        let index = Int(tag) ?? 0
        var tiytl = ""
        switch index {
        case 1:
            tiytl = "全服"
        case 2:
            tiytl = "爵位"
        case 3:
            tiytl = "表白"
        case 4:
            tiytl = "活动"
        case 5:
            tiytl = "稀有"
        default:
            tiytl = ""
        }
        
        typeButton.setTitle(tiytl, for: .normal)
        typeButton.isHidden = tiytl.isEmpty
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
