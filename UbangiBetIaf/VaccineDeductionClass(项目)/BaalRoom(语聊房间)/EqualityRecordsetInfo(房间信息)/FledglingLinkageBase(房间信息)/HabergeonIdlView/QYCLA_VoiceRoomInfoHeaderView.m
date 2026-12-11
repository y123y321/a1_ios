
#import "QYCLA_VoiceRoomInfoHeaderView.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_VoiceRoomTotalBaseController.h"
@interface QYCLA_VoiceRoomInfoHeaderView ()
@property (nonatomic, weak) UIImageView *qyParm_coverImageView;
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_idLabel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_onlineLabel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_collectionLabel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_giftLabel;
@property (nonatomic, weak) UIImageView *arrowImageView;
@end

@implementation QYCLA_VoiceRoomInfoHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_coverImageView = [[UIImageView alloc] init];
    qyParm_coverImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:qyParm_coverImageView];
    self.qyParm_coverImageView = qyParm_coverImageView;
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.textColor = kColor(0xffffff);
    qyParm_nameLabel.font = kGlobelMediumFont(14);
    [self addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    
    self.qyParm_idLabel = [self qyFunc_quickSetUpLabelWithImageName:kHMD("voice_room_info_id")];

    self.qyParm_onlineLabel = [self qyFunc_quickSetUpLabelWithImageName:kHMD("voice_room_info_online")];

    self.qyParm_collectionLabel = [self qyFunc_quickSetUpLabelWithImageName:kHMD("voice_room_info_collection")];

    self.qyParm_giftLabel = [self qyFunc_quickSetUpLabelWithImageName:kHMD("voice_room_info_gift")];

    [self.qyParm_giftLabel addTarget:self action:@selector(qyFunc_checkTotal) forControlEvents:UIControlEventTouchUpInside];
    
    UIImageView *arrowImageView = [[UIImageView alloc] init];
    arrowImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_arrow_white")];

    arrowImageView.hidden = YES;
    [self addSubview:arrowImageView];
    self.arrowImageView = arrowImageView;
}
- (void)setQyParm_isLive:(BOOL)qyParm_isLive{
    _qyParm_isLive = qyParm_isLive;
    if (qyParm_isLive) {
        self.qyParm_giftLabel.userInteractionEnabled = false;
        self.arrowImageView.hidden = true;
    }
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomInfoModel *)qyParm_infoModel {
    
    YZEVoiceRoomInfoRoomModel *room = qyParm_infoModel.room;
    
    BOOL qyParm_canCheck = [room.room_sign_flg isEqualToString:@"Y"] && self.qyParm_baseModel.roleType != YZEUserRoleNormal;
//    [qyParm_infoModel.owner.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];

    if (!self.qyParm_isLive) {
        self.qyParm_giftLabel.userInteractionEnabled = qyParm_canCheck;
        self.arrowImageView.hidden = !qyParm_canCheck;
    }
    
    [self.qyParm_coverImageView qyFunc_setImageWithUrl:room.room_cover];
    
    self.qyParm_nameLabel.text = room.room_name;
    
    [self.qyParm_idLabel setTitle:room.room_number forState:UIControlStateNormal];
    [self.qyParm_onlineLabel setTitle:room.room_online_count forState:UIControlStateNormal];
    [self.qyParm_collectionLabel setTitle:room.room_total_collect forState:UIControlStateNormal];
    [self.qyParm_giftLabel setTitle:room.room_total_coin forState:UIControlStateNormal];
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)qyFunc_checkTotal {
    
    
    QYCLA_VoiceRoomTotalBaseController *qyParm_total = [[QYCLA_VoiceRoomTotalBaseController alloc] init];
    
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_total animated:YES];
    
}


- (QYCLA_CustomButton *)qyFunc_quickSetUpLabelWithImageName:(NSString *)imageName {
    
    QYCLA_CustomButton *label = [[QYCLA_CustomButton alloc] init];
    label.start = 0;
    label.margin = kScaleWidth(10);
    label.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    [label setImage:[QYCLA_Image qyFunc_imageNamed:imageName] forState:UIControlStateNormal];
    [label setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    label.titleLabel.font = kGlobelMediumFont(12);
    label.userInteractionEnabled = NO;
    [self addSubview:label];
    
    return label;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat coverImageViewW = kScaleWidth(80);
    CGFloat coverImageViewH = kScaleWidth(80);
    CGFloat coverImageViewX = kMargin15;
    CGFloat coverImageViewY = (self.height - coverImageViewH) * 0.5;
    self.qyParm_coverImageView.frame = CGRectMake(coverImageViewX, coverImageViewY, coverImageViewW, coverImageViewH);
    [self.qyParm_coverImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    
    CGFloat nameLabelH = kScaleWidth(16);
    CGFloat labelWidth = kScaleWidth(112);
    CGFloat labelHeight = kScaleWidth(13);
    CGFloat heightMargin = kScaleWidth(13);
    
    
    CGFloat nameLabelX = self.qyParm_coverImageView.right + kMargin15;
    CGFloat nameLabelY = coverImageViewY + (coverImageViewH - (nameLabelH + labelHeight * 2 + heightMargin * 2)) * 0.5;
    CGFloat nameLabelW = [self.qyParm_nameLabel.text qyFunc_sizeWithFont:self.qyParm_nameLabel.font].width;
    self.qyParm_nameLabel.frame = CGRectMake(nameLabelX, nameLabelY, nameLabelW, nameLabelH);
    
    
    CGFloat idLabelX = nameLabelX;
    CGFloat idLabelY = self.qyParm_nameLabel.bottom + heightMargin;
    CGFloat idLabelW = labelWidth;
    CGFloat idLabelH = labelHeight;
    self.qyParm_idLabel.frame = CGRectMake(idLabelX, idLabelY, idLabelW, idLabelH);
    
    CGFloat onlineLabelX = self.qyParm_idLabel.right;
    CGFloat onlineLabelY = idLabelY;
    CGFloat onlineLabelW = labelWidth;
    CGFloat onlineLabelH = labelHeight;
    self.qyParm_onlineLabel.frame = CGRectMake(onlineLabelX, onlineLabelY, onlineLabelW, onlineLabelH);
    
    
    CGFloat collectionLabelX = idLabelX;
    CGFloat collectionLabelY = self.qyParm_idLabel.bottom + heightMargin;
    CGFloat collectionLabelW = labelWidth;
    CGFloat collectionLabelH = labelHeight;
    self.qyParm_collectionLabel.frame = CGRectMake(collectionLabelX, collectionLabelY, collectionLabelW, collectionLabelH);
    
    CGFloat giftLabelX = onlineLabelX;
    CGFloat giftLabelY = collectionLabelY;
    CGFloat giftLabelW = labelWidth;
    CGFloat giftLabelH = labelHeight;
    self.qyParm_giftLabel.frame = CGRectMake(giftLabelX, giftLabelY, giftLabelW, giftLabelH);
    
    CGFloat arrowImageViewH = kScaleWidth(10);
    CGFloat arrowImageViewX = giftLabelX + self.qyParm_giftLabel.titleLabel.left + kScaleWidth(9) + [self.qyParm_giftLabel.titleLabel.text qyFunc_sizeWithFont:self.qyParm_giftLabel.titleLabel.font].width;
  
    
    CGFloat arrowImageViewY = giftLabelY + (giftLabelH - arrowImageViewH) * 0.5;
    CGFloat arrowImageViewW = kScaleWidth(6);
    self.arrowImageView.frame = CGRectMake(arrowImageViewX, arrowImageViewY, arrowImageViewW, arrowImageViewH);
    
}


@end
