
#import "QYCLA_VoiceRoomBlackCell.h"

@interface QYCLA_VoiceRoomBlackCell ()

@property (nonatomic, weak) UIButton *setBlackButton;
@property (nonatomic, strong) QYCLA_VoiceRoomBlackLayout *layout;

@end
static NSString * const reuseId = @"QYCLA_VoiceRoomBlackCell";
@implementation QYCLA_VoiceRoomBlackCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceRoomBlackCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomBlackCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
    
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    
    UIButton *setBlackButton = [[UIButton alloc] init];
    [setBlackButton setTitle:@"设为拉黑" forState:UIControlStateNormal];
    [setBlackButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    setBlackButton.titleLabel.font = kGlobelMediumFont(12);
    [setBlackButton addTarget:self action:@selector(qyFunc_setBlack) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:setBlackButton];
    self.setBlackButton = setBlackButton;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_UserRelationBaseLayout *)layout {
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.layout = (QYCLA_VoiceRoomBlackLayout *)layout;
    
    if ([layout.qyParm_baseModel.is_black isEqualToString:@"Y"]) {




          [self.setBlackButton setTitle:@"取消拉黑" forState:UIControlStateNormal];
      } else {
          [self.setBlackButton setTitle:@"拉黑" forState:UIControlStateNormal];
      }
}

- (void)qyFunc_setBlack {
    
    if (self.setQyParm_blackHandler) {
        self.setQyParm_blackHandler();
    }
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.setBlackButton.frame = self.layout.setBlackLayout;
    [self.setBlackButton qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
        rectCorner.radius = YZERectSameCornerRadiusMake(self.setBlackButton.height * 0.5);
        rectCorner.fillColor = kThemeColor2;
        
    }];
    
}

@end
