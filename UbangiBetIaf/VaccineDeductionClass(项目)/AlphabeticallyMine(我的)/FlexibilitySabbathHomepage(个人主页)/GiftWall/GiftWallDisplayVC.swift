//

import UIKit

class GiftWallDisplayVC: UIViewController {
    
    private let defaultTitles = ["全部", "已收集", "待收集"];
    
    var userModel: GiftWallUserModel!
    
    lazy var titles = defaultTitles
    
    lazy var listContainerView: JXCategoryListContainerView = {
        let con = JXCategoryListContainerView(type: .scrollView, delegate: self)
        return con!
    }()
    
    lazy var categoryView = {
        let v = JXCategoryTitleView(frame: .zero)
        v.titles = titles;
        v.titleFont = GlobelSemiboldFont(14)
        v.titleColor = Color(0xB5B5B5)
        v.titleSelectedColor = UIColor.white
        v.isCellWidthZoomEnabled = false
        v.isTitleLabelZoomScrollGradientEnabled = false
        v.cellSpacing = 0
        v.delegate = self
        
        v.listContainer = listContainerView
        return v
    }()


    override func viewDidLoad() {
        super.viewDidLoad()

        view.addSubview(categoryView)
        view.addSubview(listContainerView)
        
        categoryView.snp.makeConstraints { make in
            make.centerX.width.equalToSuperview()
            make.top.equalToSuperview()
            make.height.equalTo(ScaleWidth(40))
        }
        
        listContainerView.snp.remakeConstraints { make in
            make.top.equalTo(categoryView.snp.bottom)
            make.left.bottom.right.equalToSuperview()
        }
    }
}

extension GiftWallDisplayVC: JXCategoryViewDelegate {}

extension GiftWallDisplayVC: JXCategoryListContentViewDelegate {
    func listView() -> UIView! {
        return self.view
    }
}

extension GiftWallDisplayVC: JXCategoryListContainerViewDelegate {
    func listContainerView(_ listContainerView: JXCategoryListContainerView!, initListFor index: Int) -> (any JXCategoryListContentViewDelegate)! {
        let vc = GiftWallListBaseVC()
        vc.userModel = userModel
        vc.selectType = GiftWallSelectType(rawValue: index) ?? .all
        
        vc.totalNumUpdateHandle = {[weak self] totalNum in
            self?.updateCategoryViewTitle(index, totalNum: totalNum)
        }
        return vc
    }
    
    func number(ofListsInlistContainerView listContainerView: JXCategoryListContainerView!) -> Int {
        return titles.count
    }
    
    private func updateCategoryViewTitle(_ index: Int, totalNum: Int) {
        let defaultTitle = defaultTitles[index]
        var newTitle = defaultTitle
        if totalNum > 0 { newTitle += "\(totalNum)" }
        titles[index] = newTitle
        categoryView.titles = titles
        categoryView.reloadCell(at: index)
    }
}
