
#import "QYCLA_AvatarBaseCell.h"

@interface QYCLA_AvatarBaseCell ()
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, strong) QYCLA_AvatarBaseLayout *layout;
@end

static NSString * const reuseId = @"QYCLA_AvatarBaseCell";
@implementation QYCLA_AvatarBaseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_AvatarBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_AvatarBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SettingBaseLayout *)layout {
    
    self.layout = (QYCLA_AvatarBaseLayout *)layout;
    
    [super qyFunc_setCellDataWithLayout:layout];
    
    QYCLA_AvatarBaseModel *avatarModel = (QYCLA_AvatarBaseModel *)self.layout.qyParm_baseModel;
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:avatarModel.avatar];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarLayout;
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_avatarImageView.height * 0.5];
}

@end
