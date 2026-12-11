
#import "QYCLA_StatusBaseCell.h"

@interface QYCLA_StatusBaseCell ()
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, strong) QYCLA_StatusBaseLayout *layout;
@end

static NSString * const reuseId = @"QYCLA_StatusBaseCell";
@implementation QYCLA_StatusBaseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_StatusBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_StatusBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SettingBaseLayout *)layout {
    
    self.layout = (QYCLA_StatusBaseLayout *)layout;
    
    [super qyFunc_setCellDataWithLayout:layout];
    
    QYCLA_StatusBaseModel *statusModel = (QYCLA_StatusBaseModel *)self.layout.qyParm_baseModel;
    
    if (statusModel.isEdit == YES) {
        self.detailLabel.textColor = kTitleColor222;
    } else {
        self.detailLabel.textColor = kTitleColor999;
    }
}




@end
