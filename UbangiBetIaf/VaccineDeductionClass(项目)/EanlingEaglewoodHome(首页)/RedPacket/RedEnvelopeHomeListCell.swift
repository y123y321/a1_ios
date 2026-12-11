
import UIKit

@objcMembers
class RedEnvelopeModel: NSObject {
    var room_id: String = ""
    var room_cover: String = ""
    var room_name: String = ""
    var red_number: String = ""
    var red_des: String = ""
}

class RedEnvelopeHomeListCell: UITableViewCell {
    
    var model: RedEnvelopeModel? {
        didSet {
            updateModel(model ?? RedEnvelopeModel())
        }
    }
    
    var goButtonClickHandle: (() -> ())?
    
    lazy var containerView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 15;
        v.clipsToBounds = true
        return v
    }()
    
    lazy var coverImageView: QYCLA_BUserImageView = {
        let v = QYCLA_BUserImageView()
        v.layer.cornerRadius = 8;
        v.clipsToBounds = true
        return v
    }()
    
    lazy var nameLabel: UILabel = {
        let lb = UILabel()
        lb.textColor = .black
        lb.font = GlobelMediumFont(ScaleFont(16))
        return lb
    }()
    
    lazy var detailLabel: UILabel = {
        let lb = UILabel()
        lb.textColor = Color(0x898989)
        lb.font = GlobelFont(ScaleFont(12))
        return lb
    }()
    
    var iconView = UIImageView(image: UIImage(named: "red_packet_list_icon"))
    var numberLabel = UILabel()
    
    lazy var goButton: UIButton = {
        let bt = UIButton(type: .custom)
        bt.adjustsImageWhenHighlighted = false
        bt.setTitleColor(.white, for: .normal)
        bt.setTitle("抢红包", for: .normal)
        let bgImg = UIImage(gradualChangingColor: { color in
            color?.fromColor = Color(0xEA4527)
            color?.toColor = Color(0xF0954E)
            color?.type = .upToDown
        }, size: CGSize(width: ScaleWidth(UIScreen.main.bounds.size.width), height: ScaleWidth(72)), cornerRadius: QQRadiusZero)
        bt.setBackgroundImage(bgImg, for: .normal)
        bt.addTarget(self, action: #selector(goButtonClick), for: .touchUpInside)
        bt.titleLabel?.font = GlobelMediumFont(ScaleFont(14))
        bt.layer.cornerRadius = ScaleWidth(28) / 2
        bt.layer.masksToBounds = true
        return bt
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
        setupLayout()
    }
    
    private func updateModel(_ model: RedEnvelopeModel) {
        coverImageView.qyFunc_setImagePlace(withUrl: model.room_cover)
        nameLabel.text = model.room_name
        
        let detailAttr = NSMutableAttributedString()
        detailAttr.append(NSAttributedString(string: model.red_des, attributes: [.foregroundColor : Color(0x898989),
                                                                            .font : GlobelFont(ScaleWidth(12))]))
        detailLabel.attributedText = detailAttr
        
        let numAttr = NSMutableAttributedString()
        numAttr.append(NSAttributedString(string: "x", attributes: [.foregroundColor : Color(0xEB4929),
                                                                                    .font : GlobelMediumFont(ScaleWidth(12))]))
        numAttr.append(NSAttributedString(string: model.red_number, attributes: [.foregroundColor : Color(0xEB4929),
                                                                            .font : GlobelFont(ScaleWidth(14))]))
        numberLabel.attributedText = numAttr
    }
    
    private func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        contentView.addSubview(containerView)
        containerView.addSubview(coverImageView)
        containerView.addSubview(nameLabel)
        containerView.addSubview(detailLabel)
        containerView.addSubview(iconView)
        containerView.addSubview(numberLabel)
        containerView.addSubview(goButton)
    }
    
    private func setupLayout() {
        containerView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.left.equalTo(ScaleWidth(10))
            make.centerX.equalToSuperview()
            make.bottom.equalTo(-ScaleWidth(12))
        }
        
        coverImageView.snp.makeConstraints { make in
            make.left.equalTo(ScaleWidth(10))
            make.centerY.equalToSuperview()
            make.size.equalTo(CGSize(width: ScaleWidth(54), height: ScaleWidth(54)))
        }
        
        nameLabel.snp.makeConstraints { make in
            make.left.equalTo(coverImageView.snp.right).offset(ScaleWidth(12))
            make.top.equalTo(ScaleWidth(15))
        }
        
        detailLabel.snp.makeConstraints { make in
            make.left.equalTo(nameLabel)
            make.top.equalTo(nameLabel.snp.bottom).offset(ScaleWidth(8))
        }
        
        iconView.snp.makeConstraints { make in
            make.centerY.equalTo(detailLabel)
            make.left.equalTo(detailLabel.snp.right).offset(ScaleWidth(6))
        }
        
        numberLabel.snp.makeConstraints { make in
            make.centerY.equalTo(detailLabel)
            make.left.equalTo(iconView.snp.right).offset(ScaleWidth(2))
        }
        
        goButton.snp.makeConstraints { make in
            make.right.equalTo(-ScaleWidth(10))
            make.centerY.equalToSuperview()
            make.size.equalTo(CGSize(width: ScaleWidth(72), height: ScaleWidth(28)))
        }
    }
    
    @objc func goButtonClick() {
        goButtonClickHandle?()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

