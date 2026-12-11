//

import UIKit

@objc(GiftWallUserModel)
@objcMembers class GiftWallUserModel: NSObject {
    var userID = ""
    var avatar = ""
    var userName = ""
    var giftListNum = 0
    var totalNumber = 0
}

class GiftWallMainHeaderView: UIView {
    
    var userModel: GiftWallUserModel! {
        didSet {
            avatarView.qyFunc_setImagePlace(withUrl: userModel.avatar)
            nicknameLabel.text = userModel.userName;
            contentLabel.text = "已收集 \(userModel.giftListNum)/\(userModel.totalNumber)"
        }
    }

    lazy var contentLabel = {
        let lb = UILabel()
        lb.font = GlobelSemiboldFont(12)
        lb.textColor = .white
        return lb
    }()
    
    lazy var nicknameLabel = {
        let lb = UILabel()
        lb.font = GlobelSemiboldFont(12)
        lb.textColor = .white
        return lb
    }()
    
    var totalImgView = UIImageView(image: UIImage(named: "gift_wall_total_bg"))
    var avatarBgImgView = UIImageView(image: UIImage(named: "gift_wall_avatar_bg"))
    var avatarView = QYCLA_BUserImageView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    func setupUI() {
        addSubview(totalImgView)
        addSubview(contentLabel)
        addSubview(avatarBgImgView)
        addSubview(nicknameLabel)
        avatarBgImgView.addSubview(avatarView)
        
        totalImgView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(ScaleWidth(10))
        }
        
        contentLabel.snp.makeConstraints { make in
            make.center.equalTo(totalImgView)
        }
        
        avatarBgImgView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(totalImgView.snp.centerY)
            make.size.equalTo(CGSize(width: 245, height: 164))
            make.bottom.equalToSuperview()
        }
        
        nicknameLabel.snp.makeConstraints { make in
            make.centerX.equalTo(avatarBgImgView)
            make.bottom.equalTo(avatarBgImgView).offset(-ScaleWidth(10))
        }
        
        let avatarW: Double = 64
        avatarView.layer.cornerRadius = avatarW / 2
        avatarView.layer.masksToBounds = true
        avatarView.snp.makeConstraints { make in
            make.centerX.equalToSuperview().offset(0.5)
            make.top.equalTo(56)
            make.size.equalTo(CGSize(width: avatarW, height: avatarW))
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
