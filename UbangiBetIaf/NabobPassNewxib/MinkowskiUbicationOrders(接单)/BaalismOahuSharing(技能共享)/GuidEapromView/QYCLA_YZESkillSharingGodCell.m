
#import "QYCLA_YZESkillSharingGodCell.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_YZESkillSharingGodCell ()

@property (nonatomic, strong) UIImageView *qyParm_headImg;
@property (nonatomic, strong) UILabel *qyParm_nameLab;
@property (nonatomic, strong) UILabel *qyParm_coinLab;
@property (nonatomic, strong) UILabel *qyParm_categoryLab;
@property (nonatomic, strong) UIImageView *qyParm_categoryImg;
@property (nonatomic, weak) QYCLA_YZESkillSharingVoiceView *qyParm_voiceView;
@property (nonatomic, strong) UILabel *qyParm_bottomLab;

@property (nonatomic, strong) UIButton *qyParm_subtitleBtn;


@property (strong, nonatomic) UIImageView *qyParm_sexImg;
@property (strong, nonatomic) UILabel *qyParm_sexLab;

@property (strong, nonatomic) UILabel *qyParm_onlineLab;

@end
@implementation QYCLA_YZESkillSharingGodCell

- (void)touchRight {
    self.yueBlock();
}
- (void)setupView2 {
    
    UILabel *lab3 = [UILabel new];
    lab3.font = kGlobelMediumFont(10);
    lab3.textColor = [UIColor whiteColor];
    self.qyParm_sexLab = lab3;

    self.qyParm_sexImg = [UIImageView new];
    [self.contentView addSubview:self.qyParm_sexImg];
    [self.contentView addSubview:lab3];

    self.qyParm_headImg = [[UIImageView alloc]init];
    UILabel *qyParm_nameLab = [[UILabel alloc]init];
    [qyParm_nameLab setFont:kGlobelMediumFont(14)];
    [qyParm_nameLab setTextColor:kTitleColor222];
    self.qyParm_nameLab = qyParm_nameLab;
    
    UILabel *cateLab = [UILabel new];
    [cateLab setFont:kGlobelRegularFont(12)];
    [cateLab setTextColor:kTitleColor666];
    self.qyParm_categoryLab = cateLab;
    
    UILabel *cateLab2 = [UILabel new];
    [cateLab2 setFont:kGlobelRegularFont(12)];
    [cateLab2 setTextColor:kTitleColor999];
    self.qyParm_bottomLab = cateLab2;

    UILabel *qyParm_coinLab = [UILabel new];
    self.qyParm_coinLab = qyParm_coinLab;
    UILabel *qyParm_coinLab2 = [UILabel new];
    self.qyParm_onlineLab = qyParm_coinLab2;
    
    UIButton *but = [UIButton new];
    [but setBackgroundColor:kThemeColor];
    [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [but.titleLabel setFont:kGlobelRegularFont(12)];
    [but setTitle:@"约TA" forState:UIControlStateNormal];
    [but addTarget:self action:@selector(touchRight) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_subtitleBtn = but;

    self.qyParm_categoryImg = [UIImageView new];
    [self.contentView addSubview:self.qyParm_headImg];
    [self.contentView addSubview:self.qyParm_categoryImg];
    [self.contentView addSubview:self.qyParm_nameLab];
    [self.contentView addSubview:self.qyParm_coinLab];
    [self.contentView addSubview:self.qyParm_categoryLab];
    [self.contentView addSubview:self.qyParm_subtitleBtn];
    [self.contentView addSubview:self.qyParm_bottomLab];
    [self.contentView addSubview:self.qyParm_onlineLab];
    

    QYCLA_YZESkillSharingVoiceView *qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame2:CGRectMake(kScaleWidth(88-56)/2+ kScaleWidth(16), kScaleWidth(90), kScaleWidth(56), kScaleWidth(22)) byLeftSpace:kScaleWidth(10)];
    [self.contentView addSubview:qyParm_voiceView];
    self.qyParm_voiceView = qyParm_voiceView;
    
    


    kWeakObj(self);
    qyParm_voiceView.qyParm_playHandler = ^{
        kStrongObj(self);
        [self qyFunc_playVoice];
    };

    

    kCornerViewBorderRadius(self.qyParm_headImg, kScaleWidth(6), 1.5, [UIColor clearColor]);
    
    self.qyParm_headImg.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(kScaleWidth(13)).whc_Size(kScaleWidth(88), kScaleWidth(88));
    self.qyParm_nameLab.whc_LeftSpaceToView(kScaleWidth(10), self.qyParm_headImg).whc_TopSpaceEqualView(self.qyParm_headImg);
    self.qyParm_sexImg.whc_LeftSpaceToView(4, self.qyParm_nameLab).whc_Size(kScaleWidth(36), kScaleWidth(15)).whc_CenterYToView(0, self.qyParm_nameLab);
    lab3.whc_LeftSpaceEqualViewOffset(self.qyParm_sexImg, kScaleWidth(17)).whc_Size(kScaleWidth(27), kSEXICONWIDTH-2).whc_CenterYToView(0, self.qyParm_sexImg);
    
    
    but.whc_RightSpace(kMargin15).whc_CenterYToView(0, self.qyParm_headImg).whc_Size(kScaleWidth(60), kScaleWidth(25));
    [self.contentView addSubview:self.qyParm_categoryImg];
    self.qyParm_categoryImg.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_TopSpaceToView(8, self.qyParm_nameLab).whc_Size(kScaleWidth(20), kScaleWidth(20));
    self.qyParm_categoryLab.whc_LeftSpaceToView(3, self.qyParm_categoryImg).whc_CenterYToView(0, self.qyParm_categoryImg).whc_RightSpaceToView(3, but);
    self.qyParm_coinLab.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_TopSpaceToView(8, self.qyParm_categoryLab);
    self.qyParm_bottomLab.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_TopSpaceToView(8, self.qyParm_coinLab).whc_RightSpace(10);
    
    
    self.qyParm_onlineLab.whc_RightSpace(kMargin15).whc_BottomSpaceToView(-kScaleWidth(8), but);
    
    UIView *line = [UIView new];
    line.backgroundColor = kBackgroundColor;
    [self.contentView addSubview:line];
    line.whc_BottomSpace(1).whc_RightSpace(0).whc_Height(1).whc_LeftSpace(kScaleWidth(120));
}

- (void)layoutSubviews{
    [super layoutSubviews];
    [self.qyParm_subtitleBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12.5)];
}

- (void)setDataModel:(YZESkillSharingCategoryUserModel *)model{

    if ([model.user_gender isEqualToString:kMale]) {


        _qyParm_sexImg.image = kIMAGEMake(kHMD("recommnd_friend_nan"));

        [self.qyParm_voiceView qyFunc_setStyle:true];
        self.qyParm_headImg.layer.borderColor = kColor(0xB3E9FF).CGColor;
    }else{
        _qyParm_sexImg.image = kIMAGEMake(kHMD("recommnd_friend_nv"));

        [self.qyParm_voiceView qyFunc_setStyle:false];
        self.qyParm_headImg.layer.borderColor = kColor(0xFFC3DF).CGColor;
    }
    
    
    
    [self.qyParm_sexLab setText:[model.user_birth qyFunc_returnAgeWithUserBirth]];

    [self.qyParm_headImg qyFunc_setImageWithUrl:model.user_avatar];
    [self.qyParm_nameLab setText:model.user_nickname];
    
    [self.qyParm_categoryImg qyFunc_setImageWithUrl:model.skill_icon];
    
    NSString *sub = [NSString stringWithFormat:@"%@ | 服务%@单",model.skill_name,model.technician_order_number];
    if ([model.user_online_flg isEqualToString:@"Y"]) {



        NSMutableAttributedString *attr2 = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelMediumFont(8),NSForegroundColorAttributeName:kGreenColor} text:@"●"];



        [attr2 appendAttributedString:[NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelRegularFont(12),NSForegroundColorAttributeName:kTitleColor999} text:@" 在线"]];
        [self.qyParm_onlineLab setAttributedText:attr2];
    }else{
        [self.qyParm_onlineLab setAttributedText:[[NSAttributedString alloc] initWithString:@""]];



    }
    [self.qyParm_categoryLab setText:sub];

    [self.qyParm_bottomLab setText:model.technician_intro];
    
    NSMutableAttributedString *attr = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelMediumFont(18),NSForegroundColorAttributeName:kRed2Color} text:model.technician_coin];
    [attr appendAttributedString:[NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelRegularFont(12),NSForegroundColorAttributeName:kRed2Color} text:[NSString stringWithFormat:@" %@/%@",kCoinNameTechnician,model.skill_single_unit]]];
    [self.qyParm_coinLab setAttributedText:attr];

    
    
    [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:model.technician_voice_intro voiceDuration:model.technician_voice_duration isPlaying:false];
}
- (void)qyFunc_changgeVoiceViewPlaying:(BOOL)isPlaying{
    [self.qyParm_voiceView qyFunc_pauseVoice];
}

- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        [self.contentView setBackgroundColor:[UIColor whiteColor]];

        [self setupView2];
    }
    return self;
}









- (void)setupView {
    self.qyParm_headImg = [[UIImageView alloc]init];
    UILabel *qyParm_nameLab = [[UILabel alloc]init];
    [qyParm_nameLab setFont:kGlobelMediumFont(14)];
    [qyParm_nameLab setTextColor:kTitleColor222];
    self.qyParm_nameLab = qyParm_nameLab;
    UILabel *qyParm_coinLab = [UILabel new];
    self.qyParm_coinLab = qyParm_coinLab;
    UILabel *cateLab = [UILabel new];
    [cateLab setFont:kGlobelRegularFont(12)];
    [cateLab setTextColor:kTitleColor999];
    cateLab.textAlignment = NSTextAlignmentRight;
    self.qyParm_categoryLab = cateLab;
    
    UIButton *but = [UIButton new];
    [but setBackgroundColor:kRGBColor(0x000000, 0.2)];
    but.hidden = true;
    [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [but.titleLabel setFont:kGlobelRegularFont(11)];
    but.layer.masksToBounds = true;
    but.layer.cornerRadius = kScaleWidth(9);
    self.qyParm_subtitleBtn = but;
}

- (void)setupViewFrame {
    CGFloat labW = self.width/2 - 6 - 2;
    CGFloat labY = self.width + kScaleWidth(4);
    self.qyParm_headImg.frame = CGRectMake(0, 0, self.width, self.width);
    self.qyParm_nameLab.frame = CGRectMake(6, labY, labW, kScaleWidth(27));
    self.qyParm_coinLab.frame = CGRectMake(6, labY + kScaleWidth(27), labW, kScaleWidth(27));
    self.qyParm_categoryLab.frame = CGRectMake(self.width - labW -6, labY + kScaleWidth(27 + 2), labW, kScaleWidth(27));
    [self.contentView addSubview:self.qyParm_headImg];
    [self.contentView addSubview:self.qyParm_nameLab];
    [self.contentView addSubview:self.qyParm_coinLab];
    [self.contentView addSubview:self.qyParm_categoryLab];
    [self.contentView addSubview:self.qyParm_subtitleBtn];

    self.qyParm_subtitleBtn.whc_RightSpace(8).whc_TopSpace(8).whc_Height(kScaleWidth(19)).whc_WidthAuto();

    
    QYCLA_YZESkillSharingVoiceView *qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame:CGRectMake(self.qyParm_categoryLab.mj_x, CGRectGetCenter(self.qyParm_nameLab.frame).y - 19/2, labW, 19)];
    [self.contentView addSubview:qyParm_voiceView];
    self.qyParm_voiceView = qyParm_voiceView;


    kWeakObj(self);
    qyParm_voiceView.qyParm_playHandler = ^{
        kStrongObj(self);
        [self qyFunc_playVoice];
    };
}







- (void)qyFunc_playVoice {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    if (self.qyParm_playVoiceHandler) {
        self.qyParm_playVoiceHandler();
    }
}

@end
