//

import UIKit

enum GiftWallSelectType: Int {
    case all = 0
    case collected = 1
    case toCollect = 2
}

class GiftWallListBaseVC: UIViewController {
    
    var userModel:GiftWallUserModel!
    
    var isWeek = false
    var selectType:GiftWallSelectType  = .all
    var page = 1
    var pagesize = 20
    
    var totalNumUpdateHandle:((_ totalNum: Int) -> ())?
    
    var datas: [YZEHomePageBaseGiftListModel] = []
    
    lazy var collectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 0
        layout.minimumLineSpacing = 0
        layout.itemSize = CGSize(width: ScaleWidth(100), height: ScaleWidth(200))
        layout.sectionInset = UIEdgeInsets(top: ScaleWidth(10), left: ScaleWidth(4), bottom: 0, right: ScaleWidth(6))
        
        let col = UICollectionView(frame: .zero, collectionViewLayout: layout)
        col.backgroundColor = .clear
        col.dataSource = self
        col.delegate = self
        col.showsVerticalScrollIndicator = false
        col.register(GiftWallListCell.self, forCellWithReuseIdentifier: "GiftWallListCell")
        
        col.mj_footer = MJRefreshAutoFooter(refreshingBlock: { [weak self] in
            guard let self = self else { return }
            self.page += 1
            self.getListData()
        })
        
        return col
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        getListData()
    }
    
    func getListData() {
        var dict = [
            "page" : "\(page)", 
            "pagesize" : "\(pagesize)", 
            "to_user_id" : userModel.userID
        ]
        if isWeek {
            dict["time_dimension"] = "week"
        } else {
            dict["select_type"] = "\(selectType.rawValue)"
        }
        QYCLA_CommonRequestManager.qyFunc_getUserGiftWallList(dict, qySucHandler: {[weak self] responseObject in
            guard let self = self else { return }
            guard let dict = responseObject as? [String : Any],
                  let list = dict["list"] as? [[String : Any]] else { return }
            let modelList = list.map { YZEHomePageBaseGiftListModel.yy_model(with: $0)! } as [YZEHomePageBaseGiftListModel] 
            if (self.page == 1) { self.datas.removeAll() }
            self.datas += modelList
            self.collectionView.reloadData();
            
            if let totalNum = dict["total_num"] as? Int {
                totalNumUpdateHandle?(totalNum)
            }
        }, qyParm_endRefresh: { 
            
        }, scrollView: collectionView)
    }
    
    func setupUI() {
        view.addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

extension GiftWallListBaseVC: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return datas.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "GiftWallListCell", for: indexPath) as? GiftWallListCell 
        else { return UICollectionViewCell() }
        let model = datas[indexPath.row]
        cell.setCellModel(model)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = datas[indexPath.row]
        let vc = GiftWallDetailVC()
        vc.userModel = userModel
        vc.model = model
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension GiftWallListBaseVC: JXCategoryListContentViewDelegate {
    func listView() -> UIView! {
        return self.view
    }
}
