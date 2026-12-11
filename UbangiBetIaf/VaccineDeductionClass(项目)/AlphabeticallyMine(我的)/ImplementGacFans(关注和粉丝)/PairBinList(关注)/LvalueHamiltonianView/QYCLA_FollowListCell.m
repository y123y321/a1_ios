
#import "QYCLA_FollowListCell.h"

@interface QYCLA_FollowListCell ()
@property (nonatomic, strong) UIButton *qyParm_followButton;
@end

static NSString * const reuseId = @"QYCLA_FollowListCell";
@implementation QYCLA_FollowListCell


- (void)initUI {
    
    [super initUI];
    self.contentView .backgroundColor = kBackgroundColor;

    UIButton *qyParm_followButton = [[UIButton alloc] init];
    
    [qyParm_followButton setImage:kIMAGEMake(kHMD("homepage_follow_add_true_black")) forState:UIControlStateSelected];


    [qyParm_followButton setImage:kIMAGEMake(kHMD("homepage_follow_add_black")) forState:UIControlStateNormal];


    [qyParm_followButton addTarget:self action:@selector(qyFunc_addFollow) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_followButton];
    self.qyParm_followButton = qyParm_followButton;
    
    CGFloat followW = kScaleWidth(25);
    CGFloat followH = kScaleWidth(25);
    [self.qyParm_followButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.right.offset(-kScaleWidth(15));
        make.size.mas_equalTo(CGSizeMake(followW, followH));
    }];
    
}


- (void)setQyParm_baseModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel {
        [super setQyParm_baseModel:qyParm_baseModel];

    
    QYCLA_UserRelationBaseModel *model = qyParm_baseModel;
    
    self.qyParm_followButton.selected = [model.user_follow_flg isEqualToString:@"Y"];




    
    
    

}

- (void)qyFunc_addFollow {
    
    QYCLA_UserRelationBaseModel *model = self.qyParm_baseModel;
    
    if ([model.user_follow_flg isEqualToString:@"N"]) {




        [QYCLA_CommonRequestManager qyFunc_followUserWithUser_id:model.user_id qySucHandler:^(id  _Nonnull responseObject) {
            
            model.user_follow_flg = @"Y";




            [self setQyParm_baseModel:model];
        }];
    } else {
        

        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认取消关注？" leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
            [QYCLA_CommonRequestManager qyFunc_unfollowUserWithUser_id:model.user_id qySucHandler:^(id  _Nonnull responseObject) {
                model.user_follow_flg = @"N";




                [self setQyParm_baseModel:model];
            }];

        }];

        
    }
}

- (void)setFrame:(CGRect)frame{
    frame.origin.x = kScaleWidth(16);
    frame.size.width -= 2*kScaleWidth(16);
    frame.origin.y += kScaleWidth(8);
    frame.size.height -= kScaleWidth(16);
    [super setFrame:frame];

}
- (void)layoutSubviews {
    [super layoutSubviews];
    [self.contentView updateCornerRadius:^(QQCorner *corner) {
        corner.radius = QQRadiusMakeSame(kScaleWidth(12));
        corner.fillColor = kWhiteColor;
    }];
}


@end
