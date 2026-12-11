//

import UIKit

class GiftWallListWeekVC: GiftWallListBaseVC {
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        isWeek = true
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    lazy var countLabel = {
        let lb = UILabel()
        lb.font = GlobelSemiboldFont(12)
        lb.textColor = .white
        lb.text = "本周收到了0款礼物"
        return lb
    }()

    lazy var titleView = {
        let v = UIView()
        let imgView1 = UIImageView(image: UIImage(named: "gift_wall_list_left"))
        let imgView2 = UIImageView(image: UIImage(named: "gift_wall_list_right"))
        v.addSubview(imgView1)
        v.addSubview(imgView2)
        v.addSubview(countLabel)
        
        countLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(ScaleWidth(15))
        }
        
        imgView1.snp.makeConstraints { make in
            make.centerY.equalTo(countLabel)
            make.right.equalTo(countLabel.snp.left).offset(ScaleWidth(-8))
        }
        
        imgView2.snp.makeConstraints { make in
            make.centerY.equalTo(countLabel)
            make.left.equalTo(countLabel.snp.right).offset(ScaleWidth(8))
        }
        
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        totalNumUpdateHandle = {[weak self] totalNum in 
            self?.countLabel.text = "本周收到了\(totalNum)款礼物"
        }
    }
    
    override func setupUI() {
        super.setupUI()
        
        view.addSubview(titleView)
        titleView.snp.makeConstraints { make in
            make.centerX.width.equalToSuperview()
            make.top.equalToSuperview()
            make.height.equalTo(ScaleWidth(40))
        }
        
        collectionView.snp.remakeConstraints { make in
            make.top.equalTo(titleView.snp.bottom)
            make.left.bottom.right.equalToSuperview()
        }
    }
}
