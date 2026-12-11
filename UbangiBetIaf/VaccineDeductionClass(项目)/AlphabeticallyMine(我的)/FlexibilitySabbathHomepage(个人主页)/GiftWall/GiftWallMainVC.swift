//

import UIKit

@objc(GiftWallMainVC)
class GiftWallMainVC: UIViewController {
    
    @objc var userModel: GiftWallUserModel!
    
    var bgScrollView = UIScrollView()
    var headerView = GiftWallMainHeaderView()
    var borderImgView = UIImageView(image: UIImage(named: "gift_wall_boder"))
    
    var titles: [String] = ["本周礼物", "礼物墙"];
    
    lazy var listContainerView: JXCategoryListContainerView = {
        let con = JXCategoryListContainerView(type: .scrollView, delegate: self)
        return con!
    }()
    
    lazy var categoryView = {
        let v = JXCategoryTitleView(frame: .zero)
        v.titles = titles;
        v.titleFont = GlobelSemiboldFont(19)
        v.titleColor = Color(0x5742D4)
        v.titleSelectedColor = UIColor.white
        v.cellWidth = ScaleWidth(118)
        v.isCellWidthZoomEnabled = false
        v.contentEdgeInsetLeft = 0
        v.contentEdgeInsetRight = 0
        v.isTitleLabelZoomScrollGradientEnabled = false
        v.cellSpacing = 0
        v.delegate = self
        
        let indicator = JXCategoryIndicatorImageView()
        indicator.indicatorImageView.image = UIImage(named: "gift_wall_segment_selected")
        indicator.indicatorImageViewSize = CGSize(width: ScaleWidth(118), height: ScaleWidth(32))
        indicator.indicatorHeight = 0
        v.indicators = [indicator]
        
        v.listContainer = listContainerView
        return v
    }()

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
        contentView.addSubview(listContainerView)
        contentView.addSubview(categoryView)
        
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
            make.top.equalTo(headerView.snp.bottom).offset(ScaleWidth(20))
            make.size.equalTo(CGSize(width: ScaleWidth(360), height: ScaleWidth(478)))
        }

        categoryView.snp.makeConstraints { make in
            make.top.equalTo(borderImgView).offset(ScaleWidth(3))
            make.centerX.equalToSuperview()
            make.size.equalTo(CGSize(width: ScaleWidth(236), height: ScaleWidth(32)))
        }
        
        listContainerView.snp.makeConstraints { make in
            make.top.equalTo(borderImgView).offset(ScaleWidth(38))
            make.centerX.equalToSuperview()
            make.left.equalTo(ScaleWidth(22))
            make.bottom.equalToSuperview()
        }
    }
    
    func getData() {
        headerView.userModel = userModel
    }
}

extension GiftWallMainVC: JXCategoryViewDelegate {}

extension GiftWallMainVC: JXCategoryListContainerViewDelegate {
    func listContainerView(_ listContainerView: JXCategoryListContainerView!, initListFor index: Int) -> (any JXCategoryListContentViewDelegate)! {
        if index == 0 {
            let vc = GiftWallListWeekVC()
            vc.userModel = userModel
            return vc
        } else {
            let vc = GiftWallDisplayVC()
            vc.userModel = userModel
            return vc
        }
    }
    
    func number(ofListsInlistContainerView listContainerView: JXCategoryListContainerView!) -> Int {
        return titles.count
    }
}
