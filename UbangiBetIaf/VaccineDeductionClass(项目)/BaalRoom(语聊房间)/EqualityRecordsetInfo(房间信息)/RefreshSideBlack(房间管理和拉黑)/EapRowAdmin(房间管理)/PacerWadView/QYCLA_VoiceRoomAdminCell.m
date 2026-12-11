
#import "QYCLA_VoiceRoomAdminCell.h"

@interface QYCLA_VoiceRoomAdminCell ()

@property (nonatomic, weak) UIButton *setAdminButton;
@property (nonatomic, strong) QYCLA_VoiceRoomAdminLayout *layout;
@end


static NSString * const reuseId = @"QYCLA_VoiceRoomAdminCell";
@implementation QYCLA_VoiceRoomAdminCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceRoomAdminCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomAdminCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
    
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    
    UIButton *setAdminButton = [[UIButton alloc] init];
    [setAdminButton setTitle:@"设为管理" forState:UIControlStateNormal];
    [setAdminButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    setAdminButton.titleLabel.font = kGlobelMediumFont(12);
    [setAdminButton addTarget:self action:@selector(qyFunc_setAdmin) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:setAdminButton];
    self.setAdminButton = setAdminButton;
    
    
    
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_UserRelationBaseLayout *)layout {
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.layout = (QYCLA_VoiceRoomAdminLayout *)layout;
    if ([layout.qyParm_baseModel.is_admin isEqualToString:@"Y"]) {




        [self.setAdminButton setTitle:@"取消管理" forState:UIControlStateNormal];
    } else {
        [self.setAdminButton setTitle:@"设为管理" forState:UIControlStateNormal];
    }
    
}

- (void)qyFunc_setAdmin {
    
    if (self.setAdminHandler) {
        self.setAdminHandler();
    }
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.setAdminButton.frame = self.layout.setAdminLayout;
    
    [self.setAdminButton qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
        rectCorner.radius = YZERectSameCornerRadiusMake(self.setAdminButton.height * 0.5);
        rectCorner.fillColor = kThemeColor2;
    }];
    
}


@end
