
#import "QYCLA_YZESkillSharingUserDetailHeaderView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_AvatarView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "QYCLA_YYPhotoGroupView.h"
#import "QYCLA_HomePageBaseController.h"

#import "QYCLA_UserInfoBaseLevelView.h"


@interface QYCLA_YZESkillSharingUserDetailHeaderView()


@property (weak, nonatomic) IBOutlet UIView *qyParm_headView;
@property (weak, nonatomic) IBOutlet UIView *qyParm_bodyView;
@property (weak, nonatomic) IBOutlet UIView *qyParm_footView;
@property (weak, nonatomic) IBOutlet UIView *qyParm_tagView;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_tagTitleLab;

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_headImg;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_richImg;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_charmImg;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_nameLab;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_onlineLab;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_sexIcon;
@property (weak, nonatomic) UILabel *qyParm_sexLab;

@property (weak, nonatomic) IBOutlet UIButton *qyParm_followbtn;

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_skillImg;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_skillNameLab;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_skillScoreLab;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_skillCoinLab;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_skillDetailLab;

@property (weak, nonatomic) UILabel *praiseLab;

@property (weak, nonatomic) UIButton *qyParm_subtitleBtn;

@property (nonatomic, weak) QYCLA_YZESkillSharingVoiceView *qyParm_voiceView;


@property (nonatomic, strong) NSMutableArray *qyParm_tagsArr;

@property (copy, nonatomic) NSString *qyParm_skillImgUrl;
@property (copy, nonatomic) NSString *user_id;


@property (nonatomic, strong) QYCLA_UserInfoBaseLevelView *qyParm_userLevelView;

@end

@implementation QYCLA_YZESkillSharingUserDetailHeaderView

- (void)awakeFromNib{
    [super awakeFromNib];
    QYCLA_UserInfoBaseLevelView *qyParm_levelView = [QYCLA_UserInfoBaseLevelView new];
    [self.qyParm_headView addSubview:qyParm_levelView];
    self.qyParm_userLevelView = qyParm_levelView;

    UILabel *lab = [UILabel new];
    lab.font = kGlobelRegularFont(10);
    self.qyParm_sexLab = lab;
    [self.qyParm_headView addSubview:lab];
    
    _qyParm_richImg.hidden = true;
    _qyParm_charmImg.hidden = true;
    [self addLayout];
    [self setFollowBtnStatus:false];
    
    
    self.backgroundColor = kBackgroundColor;
    _qyParm_skillNameLab.font = kGlobelMediumFont(14);
    _qyParm_skillNameLab.textColor = kTitleColor222;
    _qyParm_nameLab.font = kGlobelMediumFont(14);
    _qyParm_nameLab.textColor = kTitleColor222;
    
    _qyParm_skillScoreLab.layer.masksToBounds = true;
    _praiseLab.layer.masksToBounds = true;
    _qyParm_skillScoreLab.layer.cornerRadius = 3;
    _praiseLab.layer.cornerRadius = 3;
    _qyParm_skillScoreLab.font = kGlobelRegularFont(10);
    _qyParm_skillScoreLab.textColor = kTitleColor666;
    _praiseLab.font = kGlobelRegularFont(10);
    _praiseLab.textColor = kTitleColor666;
    _qyParm_skillScoreLab.backgroundColor = kLineColor;
    _praiseLab.backgroundColor = kLineColor;


    self.qyParm_followbtn.hidden = true;
}

- (IBAction)followClick:(UIButton *)sender {
    
    kWeakObj(self);
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/setFollow") pamameters:@{kHMD("to_user_id"):self.user_id,kHMD("remove_flg"):sender.selected?@"Y":@"N"} qySucHandler:^(id  _Nonnull responseObject) {




        kStrongObj(self);
        [self setFollowBtnStatus:!sender.selected];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}
- (void)clickHead {
    for (UIViewController *vc in [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.viewControllers) {
       if ([vc isKindOfClass:[QYCLA_HomePageBaseController class]]) {
           QYCLA_HomePageBaseController *personData = (QYCLA_HomePageBaseController *)vc;
           [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController popToViewController:personData animated:YES];
           return;
       }
    }
    QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
    homePage.user_id = self.user_id;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:homePage animated:YES];
}

- (void)setFollowBtnStatus:(BOOL)selected {
    [_qyParm_followbtn setSelected:selected];
    if (selected) {
        _qyParm_followbtn.layer.borderColor = kTitleColor999.CGColor;
    }else{
        _qyParm_followbtn.layer.borderColor = kRedColor.CGColor;
    }
}

- (void)setDataModel:(YZESkillSharingCategoryUserModel *)model{
    [_qyParm_userLevelView setQyParm_levelImg:model.user_rich_level qyParm_charm:model.user_charm_level jw:model.user_nobility_source];
    
    if (model.technician_title.isNotBlank) {
    }else{
    }
    
    self.qyParm_skillImgUrl = model.technician_screenshot;
    self.user_id = model.user_id;
    [_qyParm_headImg qyFunc_setImagePlaceWithUrl:model.user_avatar];
    
    if (model.technician_screenshot.isNotBlank) {
        [_qyParm_skillImg qyFunc_setImagePlaceWithUrl:model.technician_screenshot];
        _qyParm_bodyView.whc_Height(kScaleWidth(198));
        _qyParm_bodyView.hidden = false;
    }else{
        _qyParm_bodyView.whc_Height(kScaleWidth(15));
        _qyParm_bodyView.hidden = true;
    }
    
    _qyParm_sexIcon.image = kIMAGEMake([model.user_gender qyFunc_returnSexImageNamedWithUserGender]);
    if ([model.user_gender isEqualToString:kMale]) {


        self.qyParm_sexLab.textColor = kColor(0x3EC6FF);
    }else{
        self.qyParm_sexLab.textColor = kPinkColor;
    }
    if (model.user_birth.isNotBlank) {
        [self.qyParm_sexLab setText:[model.user_birth qyFunc_returnAgeWithUserBirth]];
    }

    [_qyParm_nameLab setText:model.user_nickname];
    [_qyParm_skillNameLab setText:model.skill_name];
    
    NSMutableAttributedString *attr = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelMediumFont(20),NSForegroundColorAttributeName:kRedColor} text:model.technician_coin];
    [attr appendAttributedString:[NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelRegularFont(12),NSForegroundColorAttributeName:kRedColor} text:[NSString stringWithFormat:@" %@/起",kCoinNameTechnician]]];
    [_qyParm_skillCoinLab setAttributedText:attr];
    
    [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:model.technician_voice_intro voiceDuration:model.technician_voice_duration isPlaying:false];
    
    NSMutableAttributedString *attr2 = [[NSMutableAttributedString alloc]initWithString:model.technician_intro.isNotBlank?model.technician_intro:@""];



    attr2.yy_color = kTitleColor666;
    attr2.yy_font = kGlobelRegularFont(12);
    
    [attr2 setYy_lineSpacing:6];
    [_qyParm_skillDetailLab setAttributedText:attr2];;
    
    NSMutableAttributedString *attr2attr2 = [QYCLA_YZEGlobalTool qyFunc_markString:kHMD("  |   ") color:kLineColor font:kGlobelRegularFont(10)];

    [attr2attr2 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"在线   " color:kGreenColor font:kGlobelRegularFont(10)]];

    if ([model.user_online_flg isEqualToString:@"Y"]) {



        [_qyParm_onlineLab setAttributedText:attr2attr2];
    }else{
        [_qyParm_onlineLab setText:@""];



    }





    
    
    if (model.technician_order_number.isNotBlank) {
        [_qyParm_skillScoreLab setText:[NSString stringWithFormat:@"   接单数%@  ",model.technician_order_number]];
    }
    if (model.praise.isNotBlank) {
        [_praiseLab setText:[NSString stringWithFormat:@"   好评率%@%%  ",model.praise]];
    }

    CGFloat evHeight = 0;
    if (model.evaluate_count != 0) {
        NSMutableArray *arr = [NSMutableArray array];
        [arr addObject:[NSString stringWithFormat:@" 全部 %ld ",model.evaluate_count]];
        if (model.evaluate_title_list.count > 0) {
            for (YZESkillSharingEvaluateTitleModel *titleModel in model.evaluate_title_list) {
                [arr addObject:[NSString stringWithFormat:@" %@ %@ ",titleModel.technician_evaluate_title_name,titleModel.title_number]];
            }
        }
        evHeight = [self setupData:arr];
    }

    [self layoutIfNeeded];
    CGFloat viewHeight = _qyParm_footView.whc_y + _qyParm_skillDetailLab.whc_maxY+ kMargin16 ;
    if (model.evaluate_count == 0) {
        viewHeight += kScaleWidth(50);
        _qyParm_tagView.whc_Height(kScaleWidth(50));
    }else{
        viewHeight += evHeight;
        _qyParm_tagView.whc_Height(evHeight);

    }
    _qyParm_footView.whc_Height(_qyParm_skillDetailLab.whc_maxY + kMargin16 );
    [self setFrame:CGRectMake(0, 0, kWidth, viewHeight)];
}

- (void)qyFunc_stopVoice{
    [self.qyParm_voiceView qyFunc_pauseVoice];
}



- (void)addLayout {
    _qyParm_headView.whc_TopSpace(1).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(92));
    _qyParm_bodyView.whc_TopSpaceToView(kScaleWidth(8), _qyParm_headView).whc_WidthEqualView(_qyParm_headView).whc_Height(kScaleWidth(198)).whc_CenterX(0);
    _qyParm_footView.whc_TopSpaceToView(-kScaleWidth(15), _qyParm_bodyView).whc_WidthEqualView(_qyParm_headView).whc_CenterX(0).whc_HeightWidthRatio(222.0/375.0);
    _qyParm_tagView.whc_TopSpaceToView(kScaleWidth(8), _qyParm_footView).whc_WidthEqualView(_qyParm_headView).whc_CenterX(0).whc_Height(kScaleWidth(50));
    _qyParm_tagTitleLab.whc_LeftSpace(kMargin15).whc_TopSpace(kMargin16).whc_WidthAuto();
    
    _qyParm_headImg.whc_CenterY(0).whc_LeftSpace(kMargin15).whc_Size(kScaleWidth(60), kScaleWidth(60));
    _qyParm_headImg.layer.cornerRadius = kScaleWidth(60/2);
    _qyParm_nameLab.whc_LeftSpaceToView(kScaleWidth(13), _qyParm_headImg).whc_CenterY(-15).whc_WidthAuto().whc_Width(kWidth - kMargin15*2 - kScaleWidth(60  + 36 + 15 + 12 + 13)).whc_LessOrEqual();
    
    _qyParm_sexIcon.whc_LeftSpaceToView(kScaleWidth(8), _qyParm_nameLab).whc_CenterYToView(0, _qyParm_nameLab);
    self.qyParm_sexLab.whc_LeftSpaceToView(2, _qyParm_sexIcon).whc_CenterYToView(0, _qyParm_sexIcon);
    _qyParm_onlineLab.whc_LeftSpaceToView(0, self.qyParm_sexLab).whc_CenterYToView(0, _qyParm_nameLab);
    
    _qyParm_userLevelView.whc_LeftSpaceToView(kScaleWidth(13), _qyParm_headImg).whc_CenterYToView(15, _qyParm_headImg);
    
    
    
    [_qyParm_skillImg whc_AutoSize:kMargin15 top:kMargin16 right:kMargin15 bottom:kMargin16];
    
    
    _qyParm_skillNameLab.whc_LeftSpace(kMargin15).whc_TopSpace(kMargin16).whc_WidthAuto();
    _qyParm_skillCoinLab.whc_RightSpace(kMargin15).whc_CenterYToView(0, _qyParm_skillNameLab).whc_WidthAuto();
    
    
    QYCLA_YZESkillSharingVoiceView *qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(63), kScaleWidth(20))];
    [_qyParm_footView addSubview:qyParm_voiceView];
    qyParm_voiceView.whc_LeftSpace(kMargin15).whc_TopSpaceToView(kScaleWidth(12), _qyParm_skillNameLab).whc_Size(kScaleWidth(63), kScaleWidth(20));
    self.qyParm_voiceView = qyParm_voiceView;
    
    _qyParm_skillScoreLab.whc_RightSpace(kMargin15).whc_CenterYToView(0, qyParm_voiceView).whc_WidthAuto().whc_Height(kScaleWidth(18));
    UILabel *lab = [UILabel new];
    self.praiseLab = lab;
    [self.qyParm_footView addSubview:lab];
    lab.whc_RightSpaceToView(kScaleWidth(8), _qyParm_skillScoreLab).whc_CenterYToView(0, _qyParm_skillScoreLab).whc_HeightEqualView(_qyParm_skillScoreLab);
     
    
    _qyParm_skillDetailLab.whc_TopSpaceToView(kMargin16, qyParm_voiceView).whc_LeftSpace(kMargin15).whc_Width(kWidth - kMargin15*4).whc_HeightAuto();
    
  



    
    
    _qyParm_skillImg.layer.cornerRadius = kScaleWidth(10);
    _qyParm_skillImg.contentMode = UIViewContentModeScaleToFill;
    
    
    [_qyParm_bodyView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    [_qyParm_headView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(clickHead)]];

    
    kCornerViewBorderRadius(_qyParm_headView, kScaleWidth(12), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(_qyParm_bodyView, kScaleWidth(12), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(_qyParm_footView, kScaleWidth(12), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(_qyParm_tagView, kScaleWidth(12), 0, [UIColor clearColor]);

    
}

- (void)handleBtn:(UIButton *)btn{
    if (btn.selected) {
        return;
    }
    for (UIButton *btn2 in self.qyParm_tagsArr) {
        btn2.selected = false;
        btn2.layer.borderColor = kTitleColor999.CGColor;
        [btn2 setBackgroundColor:[UIColor clearColor]];
    }
    btn.selected = true;
    btn.layer.borderColor = kColor(0xFF5A00).CGColor;
    [btn setBackgroundColor:kColor(0xFFF2F2)];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_userDetailHeaderViewDidSelectedEvaluate:)]) {
        [self.delegate qyFunc_userDetailHeaderViewDidSelectedEvaluate:btn.tag];
    }
}

- (CGFloat)setupData:(NSArray *)qyParm_titleArr{
    [self.qyParm_tagsArr removeAllObjects];
    for (UIView *view in _qyParm_tagView.subviews) {
        if ([view isKindOfClass:[UIButton class]]) {
            [view removeFromSuperview];
        }
    }
        
    CGFloat currentX = kMargin15;
    CGFloat currentY = kScaleWidth(48);
    CGFloat spaceX = kScaleWidth(12);     
    CGFloat spaceY = kScaleWidth(8);
    CGFloat marginRL = kScaleWidth(10);   
    CGFloat lineH = kScaleWidth(28);
    for (int i = 0; i< qyParm_titleArr.count; i++) {
        NSString *keyword = qyParm_titleArr[i];
        if (keyword == nil) continue;
        if (![keyword isKindOfClass:NSString.class]) keyword = [keyword description];
        CGFloat width = [keyword sizeWithAttributes:@{NSFontAttributeName:kGlobelRegularFont(11)}].width + marginRL;
        UIButton *button = [self getBtn:i :keyword];
        [_qyParm_tagView addSubview:button];
        [self.qyParm_tagsArr addObject:button];
        if (width > kWidth - kMargin15*2) {
            currentY += currentX == kMargin15 ? 0:(lineH+spaceY); 
            currentX = kMargin15;
            button.whc_LeftSpace(currentX).whc_TopSpace(currentY).whc_Width(kWidth-kMargin15*2).whc_Height(lineH);
            currentX = kMargin15; 
            currentY += lineH+spaceY;
        }
        else if (kWidth-currentX-kMargin15-3 > width) {
            button.whc_LeftSpace(currentX).whc_TopSpace(currentY).whc_Width(width).whc_Height(lineH);
            currentX += width+spaceX;
        }
        else{
            currentY += lineH+spaceY;
            currentX = kMargin15;
            button.whc_LeftSpace(currentX).whc_TopSpace(currentY).whc_Width(width).whc_Height(lineH);
            currentX += width+spaceX;
        }
    }
    if (qyParm_titleArr.count > 0) {
        [self handleBtn:self.qyParm_tagsArr[0]];
    }
    return currentY+lineH+kMargin15 ;
}

- (UIButton *)getBtn:(int)index :(NSString *)title {
    UIButton *button = [[UIButton alloc]init];
    button.tag = index;
    button.backgroundColor = [UIColor clearColor];
    button.titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    button.titleLabel.font = kGlobelRegularFont(11);
    button.layer.cornerRadius = kScaleWidth(6);
    button.layer.borderColor = kTitleColor999.CGColor;
    button.layer.borderWidth = 0.5;
    [button setTitle:title forState:UIControlStateNormal];
    [button setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [button setTitleColor:kRedColor forState:UIControlStateSelected];
    [button addTarget:self action:@selector(handleBtn:) forControlEvents:UIControlEventTouchUpInside];
    return button;
}



- (void)qyFunc_tapAvatar {
    if (!self.qyParm_skillImgUrl) {
        return;
    }
    NSMutableArray *items = [NSMutableArray new];
    
    YYPhotoGroupItem *item = [YYPhotoGroupItem new];
    item.qyParm_isNeedWatermark = true;
    item.qyParm_thumbView = self.qyParm_skillImg;
    item.qyParm_largeImageURL = [NSURL URLWithString:self.qyParm_skillImgUrl];
    [items addObject:item];
    QYCLA_YYPhotoGroupView *view = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:items];
    [view qyFunc_presentFromImageView:self.qyParm_bodyView toContainer:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.tabBarController.view animated:true completion:nil imageLoadCompletion:nil needToSave:false];
}

- (NSMutableArray *)qyParm_tagsArr{
    if (!_qyParm_tagsArr) {
        _qyParm_tagsArr = [NSMutableArray array];
    }
    return _qyParm_tagsArr;
}




@end
