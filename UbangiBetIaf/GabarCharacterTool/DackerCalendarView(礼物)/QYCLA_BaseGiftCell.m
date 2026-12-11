
#import "QYCLA_BaseGiftCell.h"
#import "QYCLA_BaseGiftDetailModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GradientButton.h"


@interface QYCLA_BaseGiftCell ()

@property (nonatomic, strong) UIView *qyParm_topView;
@property (nonatomic, strong) QYCLA_GradientButton *qyParm_allRoomBtn;
@property (nonatomic, strong) QYCLA_GradientButton *qyParm_activityBtn;
@property (nonatomic, strong) QYCLA_GradientButton *qyParm_loveBtn;
@property (nonatomic, strong) QYCLA_GradientButton *qyParm_weekBtn;
@property (nonatomic, strong) QYCLA_GradientButton *qyParm_titleBtn;

@property (nonatomic, strong) QYCLA_GradientButton *qyParm_magicBtn;
@property (nonatomic, strong) QYCLA_GradientButton *qyParm_deafutmagicBtn;

@property (nonatomic, strong) QYCLA_GradientButton *qyParm_returnsiteBtn;
@property (nonatomic, strong) QYCLA_GradientButton *qyParm_fanslevelBtn;


@property (nonatomic, strong) UILabel *qyParm_drawBtn;
@property (nonatomic, strong) UILabel *qyParm_nobilityBtn;

@end

@implementation QYCLA_BaseGiftCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        self.backgroundColor = [UIColor clearColor];
        UIImageView *immgbg = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.fillColor = kThemeAlphaColor(0.2);
            corner.radius = QQRadiusMakeSame(kScaleWidth(6));
        } size:CGSizeMake(kScaleWidth(83), kScaleWidth(99))]];
        [self.contentView addSubview:immgbg];
        immgbg.whc_Center(0, 0);
        immgbg.tag = 99999;
        immgbg.hidden = true;
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UIImageView *qyParm_lockImgView = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("jw_lock")]];

    qyParm_lockImgView.hidden = YES;
    qyParm_lockImgView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:qyParm_lockImgView];
    self.qyParm_lockImgView = qyParm_lockImgView;
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nameLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    self.qyParm_nameLabel.textColor = kColor(0xffffff);

    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textAlignment = NSTextAlignmentCenter;
    detailLabel.font = kGlobelRegularFont(10);
    detailLabel.textColor = [kWhiteColor colorWithAlphaComponent:0.5];
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    
    
    
    
    
    UIView *qyParm_topView = [UIView new];
    [self.contentView addSubview:qyParm_topView];
    qyParm_topView.whc_TopSpace(6).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(20));
    self.qyParm_topView = qyParm_topView;
    
    
    CGFloat iconImageViewW = kScaleWidth(50);
    self.iconImageView.whc_CenterX(0).whc_Size(iconImageViewW, iconImageViewW).whc_TopSpace(kScaleWidth(10));
    self.qyParm_lockImgView.whc_SizeWH(kScaleWidth(12)).whc_CenterYToView(0, self.qyParm_nameLabel).whc_LeftSpaceToView(2, self.qyParm_nameLabel);

    self.qyParm_nameLabel.whc_TopSpaceToView(kScaleWidth(9), self.iconImageView).whc_Height(kScaleWidth(13)).whc_CenterX(-kScaleWidth(8)).whc_WidthAuto().whc_Width(kScaleWidth(80)).whc_LessOrEqual();
    self.detailLabel.whc_TopSpaceToView(kScaleWidth(2), self.qyParm_nameLabel).whc_CenterX(0).whc_Height(kScaleWidth(12));
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_BaseGiftDetailModel *)model {
    for (UIView *view in [self.qyParm_topView subviews]){
        [view removeFromSuperview];
        [view whc_ResetConstraints];
    }
    
    if (model.gift_id.isNotBlank) {
        
        self.qyParm_topView.hidden = false;
        self.iconImageView.hidden = NO;
        self.qyParm_nameLabel.hidden = NO;
        self.detailLabel.hidden = NO;
        self.qyParm_nameLabel.text = model.gift_name;
        if ([model.gift_buy_category isEqualToString:kHMD("score")]) {

            self.detailLabel.text = [NSString stringWithFormat:@"%@积分", model.gift_score];
        } else {
            NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:model.gift_coin color:self.detailLabel.textColor font:self.detailLabel.font];
            NSTextAttachment *attchment = [[NSTextAttachment alloc]init];
            attchment.bounds = CGRectMake(0, -kScaleWidth(2), kScaleWidth(12), kScaleWidth(12));
            attchment.image = kIMAGEMake(kHMD("coin_icon"));

            NSAttributedString *attachText = [NSAttributedString attributedStringWithAttachment:attchment];
            [attr insertAttributedString:attachText atIndex:0];
            [self.detailLabel setAttributedText:attr];
        }
        
        if (model.isSelect == YES) {
            [self.contentView viewWithTag:99999].hidden = false;
            
        } else {
            [self.contentView viewWithTag:99999].hidden = true;
        }
        
        BOOL lookShow = true;

        NSMutableArray <UIView *>*arr = [NSMutableArray array];
        if (model.gift_fans_group_level.isNotBlank && ![model.gift_fans_group_level isEqualToString:@"0"]) {

            [self.qyParm_fanslevelBtn setTitle:kstrForMat(kHMD("Lv."), model.gift_fans_group_level) forState:UIControlStateNormal];

            [arr addObject:self.qyParm_fanslevelBtn];
            if (model.fans_group_user_level.integerValue < model.gift_fans_group_level.integerValue) {
                lookShow = NO;
            }else{
                lookShow = YES;
            }
        }
        if ([model.nobility_flg isEqualToString:@"Y"]) {

            self.qyParm_nobilityBtn.text = model.nobility_name;
            if ([model.nobility_show_flg isEqualToString:@"Y"]) {

                lookShow = YES;
            } else {
                lookShow = NO;
            }

            [arr addObject:self.qyParm_nobilityBtn];
        }
        if ([model.gift_all_room_scroll_flg isEqualToString:@"Y"]) {

            [arr addObject:self.qyParm_allRoomBtn];
        }
        if ([model.week_gift_flg isEqualToString:@"Y"]) {

            [arr addObject:self.qyParm_weekBtn];
        }
        if ([model.gift_love_wall_flg isEqualToString:@"Y"]) {

            [arr addObject:self.qyParm_loveBtn];
        }
        if ([model.user_title_flg isEqualToString:@"Y"]) {

            [arr addObject:self.qyParm_titleBtn];
        }
        if ([model.gift_activity_flg isEqualToString:@"Y"]) {

            [arr addObject:self.qyParm_activityBtn];
        }
        if ([model.gift_draw_flg isEqualToString:@"Y"]) {

            [arr addObject:self.qyParm_drawBtn];
        }
        if (model.gift_magical_source.isNotBlank && [model.gift_magical_decr_heart_value_flg isEqualToString:@"N"]) {

            [arr addObject:self.qyParm_magicBtn];
        } else if (model.gift_magical_source.isNotBlank && [model.gift_magical_decr_heart_value_flg isEqualToString:@"Y"]) {

            [arr addObject:self.qyParm_deafutmagicBtn];
        }
        if ([model.gift_return_site_flg isEqualToString:@"Y"]) {

            [arr addObject:self.qyParm_returnsiteBtn];
        }
        CGFloat right = 6;
        for (int i = 0; i < arr.count; i ++) {
            UIView *view = arr[i];
            [self.qyParm_topView addSubview:view];
            view.whc_RightSpace(right).whc_TopSpace(0);
                view.whc_Size(kScaleWidth(22), kScaleWidth(12));
                view.whc_Size(kScaleWidth(22), kScaleWidth(12));
            right = right + view.width + 3;
        }
        
        if ([model.gift_buy_category isEqualToString:@"get"]) {
            self.detailLabel.hidden = true;
        } else {
            self.detailLabel.hidden = false;
        }
        if ([model.gift_id isEqualToString:kHMD("-100")]) {

            self.detailLabel.hidden = YES;
            [self.iconImageView setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_gift_detail_collection_icon_red")]];
        }else if([model.gift_id isEqualToString:kHMD("-1234")]) {

            self.detailLabel.hidden = YES;
            [self.iconImageView setImage:kIMAGEMake(kHMD("gift_v_btw"))];

        }else{
            [self.iconImageView showImageWithGift_id:model.gift_id qyParm_gift_name:model.gift_name qyParm_gift_logo:model.gift_logo];
        }

        if (!lookShow) {
            self.iconImageView.alpha = 0.5;
            self.qyParm_nameLabel.whc_CenterX(-kScaleWidth(8));
        }else{
            self.iconImageView.alpha = 1;
            self.qyParm_nameLabel.whc_CenterX(0);
        }
        self.qyParm_lockImgView.hidden = lookShow;

    } else {
        self.qyParm_topView.hidden = true;
        self.qyParm_lockImgView.hidden = YES;
        self.iconImageView.hidden = YES;
        self.qyParm_nameLabel.hidden = YES;
        self.detailLabel.hidden = YES;
        [self.contentView viewWithTag:99999].hidden = true;

    }
}


- (QYCLA_GradientButton *)qyParm_allRoomBtn{
    if (!_qyParm_allRoomBtn) {
        _qyParm_allRoomBtn = [self returnTypeBtn:@"全服" :@[kColor(0x4B381D),kColor(0x5E4326)]];
        _qyParm_allRoomBtn.layer.borderWidth = 1;
        _qyParm_allRoomBtn.layer.borderColor = kColor(0xF9BC30).CGColor;;
        [_qyParm_allRoomBtn setTitleColor:kColor(0xFFF2B4) forState:UIControlStateNormal];
    }
    return _qyParm_allRoomBtn;
}
- (QYCLA_GradientButton *)qyParm_activityBtn{
    if (!_qyParm_activityBtn) {
        _qyParm_activityBtn = [self returnTypeBtn:@"活动" :@[kColor(0xFF4B89),kColor(0x403EFF)]];
    }
    return _qyParm_activityBtn;
}
- (QYCLA_GradientButton *)qyParm_loveBtn{
    if (!_qyParm_loveBtn) {
        _qyParm_loveBtn = [self returnTypeBtn:@"表白" :@[kColor(0xFE4ADC),kColor(0xFF3343)]];
    }
    return _qyParm_loveBtn;
}
- (QYCLA_GradientButton *)qyParm_weekBtn{
    if (!_qyParm_weekBtn) {
        _qyParm_weekBtn = [self returnTypeBtn:@"周星" :@[kColor(0xFF7C49),kColor(0xFFAA00)]];
    }
    return _qyParm_weekBtn;
}
- (QYCLA_GradientButton *)qyParm_titleBtn{
    if (!_qyParm_titleBtn) {
        _qyParm_titleBtn = [self returnTypeBtn:@"头衔" :@[kColor(0x00A5FF),kColor(0x322DFF)]];
    }
    return _qyParm_titleBtn;
}

- (QYCLA_GradientButton *)qyParm_magicBtn {
    if (!_qyParm_magicBtn) {
        _qyParm_magicBtn = [self returnTypeBtn:@"魔法" :@[kColor(0x3AFE6C),kColor(0x0A8FFF)]];
    }
    return _qyParm_magicBtn;
}

- (QYCLA_GradientButton *)qyParm_deafutmagicBtn {
    if (!_qyParm_deafutmagicBtn) {
        _qyParm_deafutmagicBtn = [self returnTypeBtn:@"魔法" :@[kTitleColor999,kTitleColor999]];
    }
    return _qyParm_deafutmagicBtn;
}
- (QYCLA_GradientButton *)qyParm_returnsiteBtn {
    if (!_qyParm_returnsiteBtn) {
        _qyParm_returnsiteBtn = [self returnTypeBtn:@"返场" :@[kColor(0x2274FF),kColor(0xEC2CFF)]];
        
    }
    return _qyParm_returnsiteBtn;
}

- (QYCLA_GradientButton *)qyParm_fanslevelBtn {
    if (!_qyParm_fanslevelBtn) {
        _qyParm_fanslevelBtn = [self returnTypeBtn:kHMD("Lv.6") :@[kColor(0xD351C6),kColor(0x8B55FF)]];

        
    }
    return _qyParm_fanslevelBtn;
}



- (UILabel *)qyParm_drawBtn{
    if (!_qyParm_drawBtn) {
        UILabel *qyParm_rightBtn = [[UILabel alloc]init];
        qyParm_rightBtn.size = CGSizeMake(kScaleWidth(22), kScaleWidth(12));
        qyParm_rightBtn.textAlignment = NSTextAlignmentCenter;
        qyParm_rightBtn.text = @"绘制";
        qyParm_rightBtn.font = kGlobelRegularFont(8);
        qyParm_rightBtn.textColor = kColor(0xFFFFFF);
        qyParm_rightBtn.backgroundColor = kRGBColor(0xFFFFFF, 0.3);
        kCornerViewBorderRadius(qyParm_rightBtn, kScaleWidth(6), 0, kColor(0x000000));
        _qyParm_drawBtn =  qyParm_rightBtn;
    }
    return _qyParm_drawBtn;
}

- (UILabel *)qyParm_nobilityBtn{
    if (!_qyParm_nobilityBtn) {
        UILabel *qyParm_rightBtn = [[UILabel alloc]init];
        qyParm_rightBtn.size = CGSizeMake(kScaleWidth(22), kScaleWidth(12));
        qyParm_rightBtn.textAlignment = NSTextAlignmentCenter;
        qyParm_rightBtn.font = kGlobelRegularFont(8);
        qyParm_rightBtn.textColor = kColor(0xFFE9B0);
        qyParm_rightBtn.backgroundColor = kColor(0x5E4326);
        kCornerViewBorderRadius(qyParm_rightBtn, kScaleWidth(6), 1, kColor(0xF9BC30));
        _qyParm_nobilityBtn = qyParm_rightBtn;
    }
    return _qyParm_nobilityBtn;
}


- (QYCLA_GradientButton *)returnTypeBtn:(NSString *)qyParm_str :(NSArray*)colorArr{
    QYCLA_GradientButton *qyParm_rightBtn = [[QYCLA_GradientButton alloc]init];
    qyParm_rightBtn.size = CGSizeMake(kScaleWidth(22), kScaleWidth(12));
    [qyParm_rightBtn setTitle:qyParm_str forState:UIControlStateNormal];
    [qyParm_rightBtn.titleLabel setFont:kGlobelRegularFont(8)];
    [qyParm_rightBtn setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    qyParm_rightBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_rightBtn.qyParm_gradientColorArrays = colorArr;
    kCornerViewBorderRadius(qyParm_rightBtn, kScaleWidth(6), 0, kColor(0x000000));
    return qyParm_rightBtn;
}




@end
