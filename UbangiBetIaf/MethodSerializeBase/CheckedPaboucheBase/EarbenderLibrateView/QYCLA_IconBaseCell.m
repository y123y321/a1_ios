
#import "QYCLA_IconBaseCell.h"

@interface QYCLA_IconBaseCell ()
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, strong) QYCLA_IconBaseLayout *layout;
@end

static NSString * const reuseId = @"QYCLA_IconBaseCell";
@implementation QYCLA_IconBaseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_IconBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_IconBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    self.titleLabel.textColor = kTitleColor222;
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    

}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SettingBaseLayout *)layout {
    
    self.layout = (QYCLA_IconBaseLayout *)layout;
    
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:layout.qyParm_baseModel.imageName];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
     self.iconImageView.frame = self.layout.imageLayout;
}


@end
