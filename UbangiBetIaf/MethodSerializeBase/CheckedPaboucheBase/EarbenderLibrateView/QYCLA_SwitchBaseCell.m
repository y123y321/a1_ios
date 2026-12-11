
#import "QYCLA_SwitchBaseCell.h"

@interface QYCLA_SwitchBaseCell ()
@property (nonatomic, weak) UISwitch *qyParm_switchButton;
@property (nonatomic, strong) QYCLA_SwitchBaseLayout *layout;
@end

static NSString *const reuseId = @"QYCLA_SwitchBaseCell";
@implementation QYCLA_SwitchBaseCell


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_SwitchBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_SwitchBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    
    UISwitch *qyParm_switchButton = [[UISwitch alloc] init];
    qyParm_switchButton.onTintColor = kGreenColor;
    qyParm_switchButton.tintColor = kColor(0xf0f0f0);
    [qyParm_switchButton addTarget:self action:@selector(switchAction:) forControlEvents:UIControlEventValueChanged];
    [self.contentView addSubview:qyParm_switchButton];
    self.qyParm_switchButton = qyParm_switchButton;
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SettingBaseLayout *)layout {
    
    self.layout = (QYCLA_SwitchBaseLayout *)layout;
    
    [super qyFunc_setCellDataWithLayout:layout];
    
    QYCLA_SwitchBaseModel *switchModel = (QYCLA_SwitchBaseModel *)self.layout.qyParm_baseModel;
    
    self.qyParm_switchButton.on = switchModel.isOn;
    
    self.qyParm_switchButton.enabled = !switchModel.isNotEnabel;
    
    self.qyParm_switchButton.hidden = [switchModel.title isEqualToString:@"注销账号"];
}




- (void)switchAction:(UISwitch *)sender {
    
    QYCLA_SwitchBaseModel *switchModel = (QYCLA_SwitchBaseModel *)self.layout.qyParm_baseModel;
    
    
    if (switchModel.swicthHandler) {
        switchModel.swicthHandler(switchModel, sender.isOn);
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    self.qyParm_switchButton.frame = self.layout.qyParm_switchLayout;
}

@end
