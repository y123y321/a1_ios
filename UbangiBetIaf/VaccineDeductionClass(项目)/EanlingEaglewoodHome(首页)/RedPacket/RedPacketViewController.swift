
import UIKit

@objc(RedPacketViewController)
class RedPacketViewController: UIViewController {
    
    var dataList: [RedEnvelopeModel] = []
    
    lazy var tableView: UITableView = setupTableView()
    
    private var modalDelegate = RoomModalTransitionManager()
    private lazy var contentView = UIView()
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        modalPresentationStyle = .custom
        transitioningDelegate = modalDelegate
        
        NotificationCenter.default.addObserver(forName: .redEnvelopeDelivery, object: nil, queue: .main) { [weak self] notification in
            guard let self = self, let list = notification.userInfo?["list"] as? [[String : Any]] else { return }
            self.refreshDataList(list)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        getListData()
    }
    
    func getListData() {
        refreshDataList(RedPacketFloatManager.cacheList)
        RedPacketFloatManager.requestRedEnvelopeDelivery()
    }

    @objc private func refreshDataList(_ list: [[String : Any]]?) {
        guard let dictList = list else { return }
        var modelList: [RedEnvelopeModel] = []
        for dict in dictList {
            if let model = RedEnvelopeModel.yy_model(with: dict) {
                modelList.append(model)
            }
        }
        dataList = modelList
        tableView.reloadData()
    }

    @objc private func refreshClick(sender: UIButton) {
        // 设置旋转动画
        let rotationAnimation = CABasicAnimation(keyPath: "transform.rotation")
        rotationAnimation.toValue = NSNumber(value: Double.pi * 2)
        rotationAnimation.duration = 1.0
        rotationAnimation.repeatCount = 2
        rotationAnimation.isRemovedOnCompletion = false
        rotationAnimation.fillMode = .forwards
        sender.layer.add(rotationAnimation, forKey: "rotation")
        
        getListData()
    }
    
    @objc private func dimmingViewTapped(_ gesture: UITapGestureRecognizer) {
        dismiss(animated: true)
    }
}

extension RedPacketViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RedEnvelopeHomeListCell", for: indexPath) as! RedEnvelopeHomeListCell
        let model = dataList[indexPath.row]
        cell.model = model
        cell.goButtonClickHandle = { [weak self] in
            guard let self = self else { return }
            self.gotoRoom(model)
        }
        return cell
    }
    
    func gotoRoom(_ model: RedEnvelopeModel) {
        dismiss(animated: true) {
            QYCLA_VoiceRoomTool.qyFunc_userEnterRoom(withCurrentController: QYCLA_YZEGlobalTool.qyFunc_findCurrentViewControllor(),
                                                     inviteUserId: "",
                                                     room_id: model.room_id, room_password: "") { model in
                
            };
        }
    }
}

private extension RedPacketViewController {
    func setupTableView() -> UITableView {
        let tableView = UITableView()
        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none;
        tableView.showsVerticalScrollIndicator = false;
        tableView.rowHeight = ScaleWidth(88)
        tableView.register(RedEnvelopeHomeListCell.self, forCellReuseIdentifier: "RedEnvelopeHomeListCell")
        tableView.backgroundColor = .clear;
        return tableView
    }
    
    func setupUI() {
        self.gk_interactivePopDisabled = true
        view.backgroundColor = .clear
        
        let tapView = UIView()
        tapView.backgroundColor = .clear
        let tap = UITapGestureRecognizer(target: self, action: #selector(dimmingViewTapped))
        tapView.addGestureRecognizer(tap)
        view.addSubview(tapView)
        
        let content = UIView()
        let bgImg = UIImage(gradualChangingColor: { color in
            color?.fromColor = Color(0xEF2725)
            color?.toColor = Color(0xE8742B)
            color?.type = .leftToRight
        }, size: CGSize(width: ScaleWidth(UIScreen.main.bounds.size.width), height: ScaleWidth(340)), cornerRadius: QQRadiusMakeSame(18))
        let imgView = UIImageView(image: bgImg);
        imgView.layer.masksToBounds = true
        imgView.layer.cornerRadius = 18;
        content.addSubview(imgView)
        view.addSubview(content)
        
        let titleHeader = UIImageView(image: UIImage(named: "red_packet_title_header"))
        content.addSubview(titleHeader)
        
        contentView = content
        
        let refreshBtn = UIButton(type: .custom)
        refreshBtn.adjustsImageWhenHighlighted = false
        refreshBtn.setImage(UIImage(named: "icon_refresh"), for: .normal)
        refreshBtn.addTarget(self, action: #selector(refreshClick), for: .touchUpInside)
        content.addSubview(refreshBtn)
        
        content.addSubview(tableView)
        
        tapView.snp.makeConstraints { make in
            make.left.top.right.equalToSuperview()
            make.bottom.equalTo(titleHeader.snp.top)
        }
        
        content.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScaleWidth(340))
        }
        
        imgView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        refreshBtn.snp.makeConstraints { make in
            make.size.equalTo(CGSize(width: ScaleWidth(18), height: ScaleWidth(18)))
            make.top.equalTo(ScaleWidth(20))
            make.right.equalTo(-ScaleWidth(18))
        }
        
        titleHeader.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(-ScaleWidth(55))
            make.size.equalTo(CGSize(width: ScaleWidth(274), height: ScaleWidth(134)))
        }
        
        tableView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.top.equalTo(ScaleWidth(50))
        }
    }
}

