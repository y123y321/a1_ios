
#import "QYCLA_SkillOnePeCell.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillNewMarketModel.h"

@interface QYCLA_SkillOnePeCell()

@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_headImg;
@property (nonatomic, weak) UILabel *qyParm_nameLab;

@property (weak, nonatomic) UIImageView *qyParm_sexImg;
@property (weak, nonatomic) UILabel *qyParm_sexLab;

@property (nonatomic, weak) QYCLA_YZESkillSharingVoiceView *qyParm_voiceView;
@property (nonatomic, weak) UILabel *qyParm_contentLab;

@property(nonatomic, weak) UIView *skillView;
@end


@implementation QYCLA_SkillOnePeCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    QYCLA_BUserImageView *userimg = [[QYCLA_BUserImageView alloc]init];
    userimg.contentMode = UIViewContentModeScaleAspectFill;

    self.qyParm_headImg = userimg;
    
    UILabel *qyParm_nameLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    self.qyParm_nameLab = qyParm_nameLab;

    UIView *bgvoew = [UIView new];
    bgvoew.layer.cornerRadius = kScaleWidth(7);
    
    UIImageView *seximg = [[UIImageView alloc]init];
    self.qyParm_sexImg = seximg;

    UILabel *sexLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(10)];
    self.qyParm_sexLab = sexLab;

    UILabel *contLAB = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    contLAB.numberOfLines = 0;
    self.qyParm_contentLab = contLAB;
    
    
    [self.contentView addSubview:userimg];
    [self.contentView addSubview:qyParm_nameLab];
    [self.contentView addSubview:bgvoew];
    [bgvoew addSubview:seximg];
    
    [self.contentView addSubview:sexLab];
    [self.contentView addSubview:contLAB];

    
    userimg.whc_SizeWH(kScaleWidth(48)).whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    qyParm_nameLab.whc_TopSpaceEqualViewOffset(userimg, kScaleWidth(6)).whc_LeftSpaceToView(kScaleWidth(12), userimg);
    bgvoew.whc_Size(kScaleWidth(30), kScaleWidth(13)).whc_LeftSpaceEqualView(qyParm_nameLab).whc_TopSpaceToView(kScaleWidth(5), qyParm_nameLab);
    seximg.whc_SizeWH(kScaleWidth(12)).whc_LeftSpace(kScaleWidth(2)).whc_CenterY(0);
    sexLab.whc_CenterYToView(0, bgvoew).whc_LeftSpaceToView(kScaleWidth(26), userimg);
    contLAB.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(8), userimg).whc_HeightAuto();
    
    UIView *voicView = [UIView new];
    QYCLA_YZESkillSharingVoiceView *qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame4:CGRectMake(0, 0, kScaleWidth(121), kScaleWidth(32))];
    self.qyParm_voiceView = qyParm_voiceView;
    [voicView addSubview:qyParm_voiceView];
    [self.contentView addSubview:voicView];
    voicView.whc_LeftSpace(kMargin16).whc_RightSpace(10).whc_TopSpaceToView(kScaleWidth(12), contLAB).whc_Height(kScaleWidth(32));
    
    MJWeakSelf
    qyParm_voiceView.qyParm_playHandler = ^{
        [weakSelf qyFunc_playVoice];
    };

    
    UIView *skillView = [UIView new];
    [self.contentView addSubview:skillView];
    self.skillView = skillView;
    
    skillView.whc_TopSpaceToView(kMargin16, voicView).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_Height(0);
    
    UIView *linvewi = [UIView new];
    linvewi.backgroundColor = kLineColor;
    [self.contentView addSubview:linvewi];
    linvewi.whc_RightSpace(0).whc_Height(0.5).whc_LeftSpace(kMargin16).whc_TopSpaceToView(kMargin16, skillView);
    
    [self.qyParm_headImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(24)];
    [bgvoew qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(7)];

    
    self.qyParm_headImg.userInteractionEnabled = true;
    [self.qyParm_headImg addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchUser)]];
}

- (void)touchUser {
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.dataModel.user_id];
}


- (void)qyFunc_playVoice {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    if (self.qyParm_playVoiceHandler) {
        self.qyParm_playVoiceHandler();
    }
}

- (void)qyFunc_changgeVoiceViewPlaying:(BOOL)isPlaying{
    [self.qyParm_voiceView qyFunc_pauseVoice];
}


- (void)setDataModel:(QYCLA_SkillNewMarketModel *)dataModel{
    _dataModel = dataModel;
    
    [self.qyParm_headImg qyFunc_setImageUserWithUrl:dataModel.user_avatar];
    [self.qyParm_nameLab setText:dataModel.user_nickname];

    _qyParm_sexImg.image = kIMAGEMake([dataModel.user_gender qyFunc_returnSexImageNamedWithUserGender]);

    
    UIColor *color1 = kPinkColor;
    
    if ([dataModel.user_gender isEqualToString:kMale]) {

        color1 = kColor(0x3EC6FF);
    }
    _qyParm_sexImg.superview.backgroundColor = [color1 colorWithAlphaComponent:0.1];
    
    NSMutableAttributedString *at1t = [NSMutableAttributedString new];
    NSString *age = [dataModel.user_birth qyFunc_returnAgeWithUserBirth];
    if (age.integerValue < 10) {
        [at1t yy_appendString:@" "];

    }
    [at1t appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:age color:color1 font:kGlobelRegularFont(10)]];
    
    
    if (dataModel.user_sound_type.isNotBlank) {
        [at1t appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kHMD("   |   ") color:kBackgroundColor font:kGlobelRegularFont(10)]];

        [at1t appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:dataModel.user_sound_type color:color1 font:kGlobelRegularFont(10)]];
    }
    [self.qyParm_sexLab setAttributedText:at1t];
    
    self.qyParm_contentLab.text = dataModel.market_user_desc;
    
    if (dataModel.market_user_voice_url.isNotBlank) {
        self.qyParm_voiceView.hidden = false;
        [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:dataModel.market_user_voice_url voiceDuration:dataModel.market_user_duration isPlaying:false];
        
        self.skillView.whc_TopSpaceToView(kMargin16, self.qyParm_voiceView.superview);
    }else{
        self.qyParm_voiceView.hidden = true;
        
        self.skillView.whc_TopSpaceToView(kMargin16, self.qyParm_contentLab);
    }
    
    [self.skillView removeAllSubviews];
    if (!dataModel.skillView && dataModel.skillView.count == 0) {
        NSMutableArray *aarrr1 = [NSMutableArray new];
        for (int i =0; i < dataModel.skill_list.count; i++) {
            NewMarketSkillList *modle = dataModel.skill_list[i];
            UIView *view1 = [UIView new];
            view1.backgroundColor = kBackgroundColor;
            view1.layer.cornerRadius = kScaleWidth(11);
            [aarrr1 addObject:view1];
            
            
            UIButton *but1 = [UIButton newBtnByPram:kWhiteColor font:kGlobelRegularFont(11) title:@"下单"];
            but1.tag = i;
            [view1 addSubview:but1];
            but1.backgroundColor = kThemeColor;
            but1.layer.cornerRadius = kScaleWidth(14);
            but1.whc_Size(kScaleWidth(54), kScaleWidth(28)).whc_CenterY(0).whc_RightSpace(kMargin16);

            
            UIImageView *img1 = [UIImageView new];
            [view1 addSubview:img1];
            [img1 qyFunc_setImageWithUrl:modle.skill_icon_v2];
            img1.whc_SizeWH(kScaleWidth(40)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(8));
            [img1 qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
            
            UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
            lab1.text = modle.skill_name;
            [view1 addSubview:lab1];
            lab1.whc_LeftSpaceToView(kScaleWidth(12), img1).whc_CenterY(0);
            
            UILabel *lab2 = [UILabel newLabByColor:kRed3Color font:kGlobelRegularFont(14)];
            lab2.text = [NSString stringWithFormat:@"%@%@/%@",modle.skill_market_coin,kCoinNameTechnician,modle.skill_market_unit];
            [view1 addSubview:lab2];
            lab2.whc_LeftSpaceToView(kScaleWidth(8), lab1).whc_CenterY(0);

        }
        dataModel.skillView = aarrr1;
    }

    CGFloat y = 0;

    CGFloat heigt = kScaleWidth(56);
    for (int i = 0; i < dataModel.skillView.count; i++) {
        UIView *vie1 = dataModel.skillView[i];
        [self.skillView addSubview:vie1];
        vie1.frame = CGRectMake(0, y, kScaleWidth(343), heigt);
        y += heigt;
        if (i+1 != dataModel.skillView.count) {
            y += kScaleWidth(8);
        }
        
        UIButton *but1 = vie1.subviews[0];
        [but1 removeAllTargets];
        [but1 addTarget:self action:@selector(touchOrder:) forControlEvents:UIControlEventTouchUpInside];
    }
    self.skillView.whc_Height(y);
}

- (void)touchOrder:(UIButton *)sender {
    if (self.clickOrder) {
        self.clickOrder(self.dataModel,sender.tag);
    }
}



@end
