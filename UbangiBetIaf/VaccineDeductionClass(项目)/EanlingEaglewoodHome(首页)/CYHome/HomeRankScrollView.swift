//

import UIKit
import SnapKit

@objc(HomeRankAvatarModel)
@objcMembers
class HomeRankAvatarModel: NSObject {
    var avatarFirst: String = ""
    var avatarSecond: String = ""
}

@objc(HomeRankScrollView)
class HomeRankScrollView: UIView {
    @objc var bgImgView = UIImageView(image: UIImage(named: "home_nav_star_bg"))
    
    @objc var datas: [HomeRankAvatarModel] = [] {
        didSet {
            let imgs: [String] = Array(repeating: "", count: datas.count)
            scroll.imageURLStringsGroup = imgs;
            scroll.mainView.reloadData()
        }
    }
    
    lazy var scroll: SDCycleScrollView = {
        let v = SDCycleScrollView()
        v.scrollDirection = .vertical
        v.autoScrollTimeInterval = 5
        v.backgroundColor = .clear
        v.showPageControl = false
        v.delegate = self
        return v
    }() 
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        addSubview(bgImgView)
        addSubview(scroll)
        
        bgImgView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(CGSize(width: 125, height: 30))
            make.size.equalToSuperview()
        }
        
        scroll.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.size.equalTo(CGSize(width: 70, height: 30))
            make.right.equalTo(-8)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

class HomeRankScrollCell: UICollectionViewCell {
    lazy var avatarImg1: QYCLA_BUserImageView = QYCLA_BUserImageView()
    lazy var avatarImg2: QYCLA_BUserImageView = QYCLA_BUserImageView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(avatarImg1)
        contentView.addSubview(avatarImg2)
        
        let cover1 = UIImageView(image: UIImage(named: "home_rank_avatar_cover1"))
        let cover2 = UIImageView(image: UIImage(named: "home_rank_avatar_cover2"))
        contentView.addSubview(cover2)
        contentView.addSubview(cover1)
        
        let coverW = 37.0
        
        cover1.snp.makeConstraints { make in
            make.centerY.left.equalToSuperview()
            make.size.equalTo(CGSize(width: coverW, height: coverW))
        }
        
        cover2.snp.makeConstraints { make in
            make.size.centerY.equalTo(cover1)
            make.left.equalTo(cover1.snp.right).offset(3)
            make.right.equalToSuperview()
        }
        
        let imgW = 24.0
        avatarImg1.layer.cornerRadius = imgW / 2
        avatarImg1.layer.masksToBounds = true
        avatarImg2.layer.cornerRadius = imgW / 2
        avatarImg2.layer.masksToBounds = true
        
        avatarImg1.snp.makeConstraints { make in
            make.center.equalTo(cover1)
            make.size.equalTo(CGSize(width: imgW, height: imgW))
        }
        
        avatarImg2.snp.makeConstraints { make in
            make.center.equalTo(cover2)
            make.size.equalTo(avatarImg1)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension HomeRankScrollView: SDCycleScrollViewDelegate {
    func customCollectionViewCellClass(for view: SDCycleScrollView!) -> AnyClass! {
        return HomeRankScrollCell.self
    }
    
    func setupCustomCell(_ cell: UICollectionViewCell!, for index: Int, cycleScrollView view: SDCycleScrollView!) {
        guard let rankCell = cell as? HomeRankScrollCell, datas.count > 0 else { return }
        let data = datas[index]
        rankCell.avatarImg1.qyFunc_setImageUser(withUrl: data.avatarFirst)
        rankCell.avatarImg2.qyFunc_setImageUser(withUrl: data.avatarSecond)
    }
}
