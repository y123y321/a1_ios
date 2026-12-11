
#import "QYCLA_BlackListCell.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_BlackListCell ()
@property (nonatomic, strong) QYCLA_BlackListLayout *layout;
@property (nonatomic, strong) UIButton *qyParm_removeButton;
@end

static NSString * const reuseId = @"QYCLA_BlackListCell";
@implementation QYCLA_BlackListCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_BlackListCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_BlackListCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    cell.contentView .backgroundColor = kBackgroundColor;

    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    self.qyParm_nicknameLabel.textColor = kTitleColor222;
    
    UIButton *qyParm_removeButton = [[UIButton alloc] init];
    [qyParm_removeButton setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    [qyParm_removeButton setTitle:@"移除" forState:UIControlStateNormal];
    qyParm_removeButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_removeButton addTarget:self action:@selector(qyFunc_removeBlack) forControlEvents:UIControlEventTouchUpInside];
    qyParm_removeButton.backgroundColor = kThemeColor;
    [self.contentView addSubview:qyParm_removeButton];
    self.qyParm_removeButton = qyParm_removeButton;
    
    qyParm_removeButton.whc_RightSpace(kScaleWidth(16)).whc_Size(kScaleWidth(54), kScaleWidth(28)).whc_CenterY(0);

}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_UserRelationBaseLayout *)layout {
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.layout = (QYCLA_BlackListLayout *)layout;

}

- (void)qyFunc_removeBlack {
    
    if (self.qyParm_removeHandler) {
        self.qyParm_removeHandler();
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    [self.qyParm_removeButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_removeButton.height * 0.5];
    
    [self.contentView updateCornerRadius:^(QQCorner *corner) {
        corner.radius = QQRadiusMakeSame(kScaleWidth(12));
        corner.fillColor = kWhiteColor;
    }];
}


- (void)setFrame:(CGRect)frame{
    frame.origin.x = kScaleWidth(16);
    frame.size.width -= 2*kScaleWidth(16);
    frame.origin.y += kScaleWidth(4);
    frame.size.height -= kScaleWidth(8);
    [super setFrame:frame];
}



@end
