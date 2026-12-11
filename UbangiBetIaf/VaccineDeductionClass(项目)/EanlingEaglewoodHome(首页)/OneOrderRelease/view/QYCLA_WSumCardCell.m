
#import "QYCLA_WSumCardCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "QYCLA_HomePageBaseModel.h"


@interface QYCLA_WSumCardCell()

@property(nonatomic, weak) QYCLA_BUserImageView *userImg;


@property (nonatomic, weak) QYCLA_YZESkillSharingVoiceView *qyParm_voiceView;
@property(nonatomic, weak) UILabel *qyParm_userNameLab;


@property(nonatomic, weak) UIView *centView;


@property(nonatomic, strong) YZEHomePageBaseSkillListModel *model;
@end


@implementation QYCLA_WSumCardCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}
- (void)setupUI {
    self.contentView.backgroundColor = kColor(0xFCF3FF);
    self.contentView.layer.cornerRadius = kScaleWidth(12);
    
    QYCLA_BUserImageView *coverImg = [[QYCLA_BUserImageView alloc] init];
    coverImg.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:coverImg];
    self.userImg = coverImg;
    kCornerViewBorderRadius(coverImg, kScaleWidth(80), 5, kWhiteColor);
    
    UILabel *nameKab = [UILabel new];
    nameKab.textColor = kTitleColor222;
    nameKab.font = kGlobelMediumFont(18);
    [self.contentView addSubview:nameKab];
    self.qyParm_userNameLab = nameKab;

    
    UIView *centView = [UIView new];
    [self.contentView addSubview:centView];
    self.centView = centView;
    
    
    QYCLA_YZESkillSharingVoiceView *qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame4:CGRectMake(kScaleWidth(115),  0, kScaleWidth(100), kScaleWidth(32))];
    self.qyParm_voiceView = qyParm_voiceView;
    [self.contentView addSubview:qyParm_voiceView];

    kWeakObj(self);
    qyParm_voiceView.qyParm_playHandler = ^{
        kStrongObj(self);
    };

    UIButton *but1t = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"选Ta"];
    [self.contentView addSubview:but1t];
    but1t.backgroundColor = kThemeColor;
    but1t.layer.cornerRadius = 20;
    [but1t addTarget:self action:@selector(touchChoose) forControlEvents:UIControlEventTouchUpInside];

    
    
    coverImg.whc_SizeWH(kScaleWidth(160)).whc_CenterX(0).whc_TopSpace(kScaleWidth(42));
    nameKab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(24), coverImg);
    centView.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(20), nameKab).whc_Height(kScaleWidth(28));
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        qyParm_voiceView.whc_y = centView.whc_maxY  + kScaleWidth(18);
    });
    
    
    but1t.whc_Size(kScaleWidth(240), 40).whc_CenterX(0).whc_BottomSpace(40);
    
    
}


- (void)cellSetModel:(YZEHomePageBaseSkillListModel *)model{
    self.model = model;
    [self.userImg qyFunc_setImageWithUrl:model.user_avatar];
    self.qyParm_userNameLab.text = model.user_nickname;
    

    if (model.technician_voice_intro.isNotBlank) {
        [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:model.technician_voice_intro voiceDuration:model.technician_voice_duration isPlaying:false];
        self.qyParm_voiceView.hidden = false;
    }else{
        self.qyParm_voiceView.hidden = true;
    }
    
    [self.centView removeAllSubviews];
    
    
    NSArray *array;
    if ([model.user_gender isEqualToString:kFemale]) {

        array = @[kHMD("FF99DD"),kHMD("FF58A7"),kHMD("icon_gender_girl")];

    }else{
        array = @[kHMD("A5E4FF"),kHMD("3EC6FF"),kHMD("icon_gender_man")];

    }
    UIImageView *img1 = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.type = QQGradualChangeTypeLeftToRight;
        graColor.fromColor = [UIColor colorWithHexString:array[0]];
        graColor.toColor = [UIColor colorWithHexString:array[1]];
    } size:CGSizeMake(kScaleWidth(50), kScaleWidth(24)) cornerRadius:QQRadiusMakeSame(kScaleWidth(12))]];
    
    UIImageView *img2 = [[UIImageView alloc]initWithImage:kIMAGEMake(array[2])];

    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(12)];
    lab1.text = [model.user_birth qyFunc_returnAgeWithUserBirth];
    
    [self.centView addSubview:img1];
    [img1 addSubview:img2];
    [img1 addSubview:lab1];

    img1.whc_Center(0, 0).whc_Size(kScaleWidth(50), kScaleWidth(24));
    img2.whc_SizeWH(kScaleWidth(14)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(12));
    lab1.whc_CenterY(0).whc_LeftSpaceToView(3, img2);
}


- (void)touchChoose {
    if (self.chooseUser) {
        self.chooseUser(self.model.user_id);
    }
}


@end


@interface QYCLA_WSumTopCell()

@property(nonatomic, weak) QYCLA_BUserImageView *userImg;

@property(nonatomic, weak) UIImageView *userBg;

@end


@implementation QYCLA_WSumTopCell


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}
- (void)setupUI {
    self.contentView.layer.cornerRadius = kScaleWidth(18);
    
    QYCLA_BUserImageView *coverImg = [[QYCLA_BUserImageView alloc] init];
    coverImg.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:coverImg];
    self.userImg = coverImg;
    coverImg.layer.cornerRadius = kScaleWidth(16);
    coverImg.layer.masksToBounds = true;
    
    coverImg.whc_SizeWH(kScaleWidth(32)).whc_Center(0, 0);
    
    self.contentView.layer.borderWidth = 1;
    
    
    self.contentView.layer.borderColor = kColor(0x3EC6FF).CGColor;

}

- (void)cellSetModel:(YZEHomePageBaseSkillListModel *)model{
    if ([model.user_gender isEqualToString:kFemale]) {

        self.contentView.layer.borderColor = kColor(0xFF71B4).CGColor;
    }else{
        self.contentView.layer.borderColor = kColor(0x3EC6FF).CGColor;
    }
    [self.userImg qyFunc_setImageWithUrl:model.user_avatar];
}

@end
