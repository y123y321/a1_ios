
import UIKit

class GuildMemberManageViewController: UIViewController {
    @objc var enableManageRedPacket = false {
        didSet {
            redPacketView?.isHidden = !enableManageRedPacket
        }
    }
    @objc var enableManageAdmin = false {
        didSet {
            manageView?.isHidden = !enableManageAdmin
        }
    }
    @objc var userModel: Organization_user_list? {
        didSet {
            updateUserModel(userModel)
        }
    }
    
    @objc var removeHandle: (() -> ())?
    @objc var manageHandle: (() -> ())?
    @objc var redPacketHandle: (() -> ())?

    private var modalDelegate = RoomModalTransitionManager()
    private var contentView = UIView()
    private var titleLabel = UILabel()
    
    private var manageView: UIView?
    private var manageLabel: UILabel?
    private var manageButton: UIButton?
    
    private var redPacketView: UIView?
    private var redPacketLabel: UILabel?
    private var redPacketButton: UIButton?
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        modalPresentationStyle = .custom
        transitioningDelegate = modalDelegate
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupListUI()
        updateUserModel(userModel)
    }
    
    func setupUI() {
        self.gk_interactivePopDisabled = true
        view.backgroundColor = .clear
        
        let tapView = UIView()
        tapView.backgroundColor = .clear
        let tap = UITapGestureRecognizer(target: self, action: #selector(dimmingViewTapped))
        tapView.addGestureRecognizer(tap)
        view.addSubview(tapView)
        
        let content = contentView
        let bgImg = UIImage(named: "dialog_bg")?.qyFunc_defaultCapInsetsResizable()
        let imgView = UIImageView(image: bgImg);
        imgView.layer.masksToBounds = true
        imgView.layer.cornerRadius = 18;
        content.addSubview(imgView)
        view.addSubview(content)
        
        titleLabel.font = GlobelMediumFont(ScaleFont(14))
        titleLabel.textColor = .black
        content.addSubview(titleLabel)
        
        let delBtn = UIButton(type: .custom)
        delBtn.adjustsImageWhenHighlighted = false
        delBtn.setTitle("移除", for: .normal)
        delBtn.setTitleColor(Color(0xED0000), for: .normal)
        delBtn.titleLabel?.font = GlobelMediumFont(ScaleFont(14))
        delBtn.addTarget(self, action: #selector(deleteClick), for: .touchUpInside)
        content.addSubview(delBtn)
        
        tapView.snp.makeConstraints { make in
            make.left.top.right.equalToSuperview()
            make.bottom.equalTo(content.snp.top)
        }
        
        content.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScaleWidth(256))
        }
        
        imgView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        delBtn.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-ScaleWidth(24))
        }
        
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(ScaleWidth(20))
            make.height.greaterThanOrEqualTo(ScaleWidth(20))
        }
    }
    
    func setupListUI() {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = ScaleWidth(20)
        contentView.addSubview(stack)
        
        let line1 = UIView()
        let lb1 = UILabel()
        lb1.textColor = .black
        lb1.text = "设为管理员"
        lb1.font = GlobelMediumFont(ScaleFont(14))
        manageLabel = lb1;
        
        let btn1 = UIButton(type: .custom)
        btn1.adjustsImageWhenHighlighted = false
        btn1.addTarget(self, action: #selector(manageClick), for: .touchUpInside)
        manageButton = btn1
        
        line1.addSubview(lb1)
        line1.addSubview(btn1)
        stack.addArrangedSubview(line1)
        line1.isHidden = !enableManageAdmin
        manageView = line1
        
        lb1.snp.makeConstraints { make in
            make.left.equalToSuperview()
            make.centerY.equalToSuperview()
            make.top.greaterThanOrEqualToSuperview()
        }
        
        btn1.snp.makeConstraints { make in
            make.right.equalToSuperview()
            make.centerY.equalToSuperview()
            make.top.greaterThanOrEqualToSuperview()
            make.size.equalTo(CGSize(width: ScaleWidth(35), height: ScaleWidth(20)))
        }
        
        let line2 = UIView()
        let lb2 = UILabel()
        lb2.textColor = .black
        lb2.text = "发红包权限"
        lb2.font = GlobelMediumFont(ScaleFont(14))
        redPacketLabel = lb2;
        
        let btn2 = UIButton(type: .custom)
        btn2.adjustsImageWhenHighlighted = false
        btn2.addTarget(self, action: #selector(redPacketClick), for: .touchUpInside)
        redPacketButton = btn2
        
        line2.addSubview(lb2)
        line2.addSubview(btn2)
        stack.addArrangedSubview(line2)
        
        line2.isHidden = !enableManageRedPacket
        redPacketView = line2
        
        lb2.snp.makeConstraints { make in
            make.left.equalToSuperview()
            make.centerY.equalToSuperview()
            make.height.lessThanOrEqualToSuperview()
        }
        
        btn2.snp.makeConstraints { make in
            make.right.equalToSuperview()
            make.centerY.equalToSuperview()
            make.height.lessThanOrEqualToSuperview()
            make.size.equalTo(CGSize(width: ScaleWidth(35), height: ScaleWidth(20)))
        }
        
        stack.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.left.equalTo(ScaleWidth(24))
            make.top.equalTo(titleLabel.snp.bottom).offset(ScaleWidth(15))
        }
    }
    
    @objc private func dimmingViewTapped(_ gesture: UITapGestureRecognizer) {
        dismiss(animated: true)
    }
    
    @objc private func deleteClick() {
        removeHandle?()
    }
    
    @objc private func manageClick() {
        manageHandle?()
    }
    
    @objc private func redPacketClick() {
        redPacketHandle?()
    }
    
    private func updateUserModel(_ model: Organization_user_list?) {
        guard let model = model else { return }
        titleLabel.text = model.user_nickname
        let onImg = UIImage(named: "slider_on_bg")
        let offImg = UIImage(named: "slider_off_bg")
        
        if model.user_role == "100" {
            manageButton?.setBackgroundImage(onImg, for: .normal)
        } else {
            manageButton?.setBackgroundImage(offImg, for: .normal)
        }
        
        if model.organization_red_envelope_flag == "Y" {
            redPacketButton?.setBackgroundImage(onImg, for: .normal)
        } else {
            redPacketButton?.setBackgroundImage(offImg, for: .normal)
        }
        
    }
}
