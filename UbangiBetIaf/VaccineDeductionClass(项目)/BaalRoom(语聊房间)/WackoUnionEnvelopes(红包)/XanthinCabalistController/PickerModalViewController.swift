
import UIKit
import SnapKit

@objc(PickerModalViewController)
class PickerModalViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    
    // 数据源
    @objc var data: [String] = []
    
    // 当前选中的行索引
    @objc var selectedRow: Int = 0 {
        didSet {
            pickerView.selectRow(selectedRow > 0 ? selectedRow : 0, inComponent: 0, animated: true)
        }
    }
    
    // 回调闭包
    @objc var completion: ((Int, String?) -> Void)?
    
    private var modalDelegate = RoomModalTransitionManager()
    
    // 行高度
    private let rowHeight: CGFloat = 32.0
    
    // UI 控件
    private let containerView = UIView()
    private let pickerView = UIPickerView()
    private let toolbar = UIToolbar()
    
    init(data: [String]) {
        super.init(nibName: nil, bundle: nil)
        self.data = data
    }
    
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
        
        setupView()
        setupToolbar()
        setupPickerView()
    }
    
    private func setupView() {
        // 设置背景为半透明
        view.backgroundColor = .clear
        containerView.backgroundColor = Color(0x161823)
        view.addSubview(containerView)
        containerView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
        }
        
        let tapView = UIView()
        let tap = UITapGestureRecognizer(target: self, action: #selector(cancelButtonTapped))
        tapView.addGestureRecognizer(tap)
        view.addSubview(tapView)
        
        tapView.snp.makeConstraints { make in
            make.left.top.right.equalToSuperview()
            make.bottom.equalTo(containerView.snp.top)
        }
    }
    
    private func setupToolbar() {
        // 配置 UIToolbar
        toolbar.backgroundColor = .clear
        toolbar.setBackgroundImage(UIImage(), forToolbarPosition: .any, barMetrics: .default)
        toolbar.setShadowImage(UIImage(), forToolbarPosition: .any)
        
        // 创建取消按钮
        let cancelButton = UIBarButtonItem(title: "取消", style: .plain, target: self, action: #selector(cancelButtonTapped))
        cancelButton.setTitleTextAttributes([.font: GlobelMediumFont(16), .foregroundColor: UIColor.white], for: .normal)
        
        // 创建弹性空格
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        
        // 创建完成按钮
        let doneButton = UIBarButtonItem(title: "完成", style: .plain, target: self, action: #selector(doneButtonTapped))
        doneButton.setTitleTextAttributes([.font: GlobelMediumFont(16), .foregroundColor: UIColor.white], for: .normal)
        
        toolbar.items = [cancelButton, flexibleSpace, doneButton]
        
        // 添加 UIToolbar 到视图
        containerView.addSubview(toolbar)
        
        // 使用 SnapKit 布局
        toolbar.snp.makeConstraints { make in
            make.leading.top.trailing.equalToSuperview()
            make.height.equalTo(44)
        }
    }
    
    private func setupPickerView() {
        // 配置 UIPickerView
        pickerView.delegate = self
        pickerView.dataSource = self
        pickerView.backgroundColor = .clear
        
        // 添加 UIPickerView 到视图
        containerView.addSubview(pickerView)
        
        // 动态计算 PickerView 高度
        let numberOfRows = min(max(data.count, 4), 6) // 最小4行，最大6行
        let pickerHeight = CGFloat(numberOfRows) * rowHeight
        
        // 使用 SnapKit 布局
        pickerView.snp.makeConstraints { make in
            make.top.equalTo(toolbar.snp.bottom)
            make.leading.trailing.bottom.equalToSuperview()
            make.height.equalTo(pickerHeight)
        }
        
        pickerView.selectRow(selectedRow, inComponent: 0, animated: false)
    }
    
    // MARK: - Button Actions
    
    @objc private func cancelButtonTapped() {
        dismiss(animated: true, completion: nil)
    }
    
    @objc private func doneButtonTapped() {
        let selectedItem = data[selectedRow]
        completion?(selectedRow, selectedItem) // 回调选中结果
        dismiss(animated: true, completion: nil)
    }
    
    // MARK: - UIPickerViewDataSource
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1 // 单列
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return data.count
    }
    
    // MARK: - UIPickerViewDelegate
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return data[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        selectedRow = row
    }
    
    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
        return rowHeight
    }
    
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        // 检查是否有可复用的视图
        let label: UILabel
        if let reusedLabel = view as? UILabel {
            // 使用复用的视图
            label = reusedLabel
        } else {
            // 创建新的 UILabel
            label = UILabel()
            label.textAlignment = .center
            label.textColor = .white
            label.font = GlobelMediumFont(14)
        }
        
        // 配置视图内容
        label.text = data[row]
        
        return label
    }
}
