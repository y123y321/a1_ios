
#import "QYCLA_FansteamPeopleView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_FansTeamLevelView.h"
#import "QYCLA_FansteamModel.h"


@interface QYCLA_FansteamPeopleView()

@property(nonatomic, strong) QYCLA_BUserImageView *userImg;

@property(nonatomic, strong) UILabel *loveLab;


@property(nonatomic, strong) UIButton *rightBtn;

@end

@implementation QYCLA_FansteamPeopleView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;

    self.userImg = img;
    UILabel *lab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    self.userLab = lab;
    QYCLA_FansTeamLevelView *img2 = [QYCLA_FansTeamLevelView new];
    self.levelView = img2;
    
    UIImageView *img6 = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("fansteam_love"))];

    UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    lab2.text = @"0";


    self.loveLab = lab2;
    UILabel *rankLab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(16)];
    self.rankLab = rankLab;
    UIImageView *rankImg = [UIImageView new];
    self.rankImg = rankImg;
    
    UIButton *hidbtn = [UIButton new];
    [hidbtn setImage:kIMAGEMake(kHMD("fansteam_inhide")) forState:UIControlStateNormal];

    self.hidestatusBtn = hidbtn;
    hidbtn.hidden = true;
    
    UIButton *righbtNT = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(11) title:@"加入粉丝团"];
    self.rightBtn = righbtNT;
    [righbtNT addTarget:self action:@selector(touchJoin) forControlEvents:UIControlEventTouchUpInside];
    righbtNT.hidden = true;
    righbtNT.backgroundColor = kThemeColor;
    
    
    [self addSubview:img];
    [self addSubview:lab];
    [self addSubview:img2];
    [self addSubview:img6];
    [self addSubview:lab2];
    [self addSubview:rankLab];
    [self addSubview:rankImg];
    [self addSubview:hidbtn];
    [self addSubview:righbtNT];

    
    kCornerViewBorderRadius(img, kScaleWidth(24), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(righbtNT, kScaleWidth(14), 0, [UIColor clearColor]);

    [rankImg setImage:kIMAGEMake(kHMD("fansteam_rank1"))];

    rankImg.whc_LeftSpace(kMargin16).whc_CenterY(0).whc_Size(kScaleWidth(24), kScaleWidth(24));
    rankLab.whc_CenterToView(CGPointZero, rankImg);
    
    img.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(56));
    lab.whc_LeftSpaceToView(8, img).whc_TopSpaceEqualViewOffset(img, 3);
    hidbtn.whc_LeftSpaceToView(3, lab).whc_CenterYToView(0, lab);
    
    img6.whc_LeftSpaceEqualView(lab).whc_BottomSpaceEqualViewOffset(img, 3);
    lab2.whc_LeftSpaceToView(2, img6).whc_CenterYToView(0, img6);
    
    img2.whc_RightSpace(kMargin16).whc_CenterY(0);
    righbtNT.whc_RightSpace(kMargin16).whc_CenterY(0).whc_Size(kScaleWidth(87), kScaleWidth(28));
}

- (void)viewsetDataModel:(WQWFansListModel *)model{
    [self.userImg qyFunc_setImageWithUrl:model.user_avatar];
    self.userLab.text = model.user_nickname;
    self.loveLab.text = model.fans_value;
    
    self.levelView.groupName = model.group_name;
    [self.levelView userSetLevel:model.user_group_level];
}


- (void)viewsetMyDataModel:(WQWFansteamRankModel *)model{
    self.rankLab.textColor = kTitleColor999;
    self.userLab.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
    [self.userImg qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];

    
    self.rightBtn.hidden = false;
    self.levelView.hidden = true;
    self.rankImg.image = [UIImage new];
    self.rankLab.text = @"-";



    if (model == nil) {
        return;
    }
    if ([model.my_exists_flg isEqualToString:@"Y"]) {


        self.rightBtn.hidden = true;
        self.levelView.hidden = false;
        self.loveLab.text = model.my_value;
        self.hidestatusBtn.hidden = [model.my_show isEqualToString:@"Y"];


        self.rankLab.text = model.my_rank;
        
        [self.levelView userSetLevel:model.my_level];
    }
}

- (void)touchJoin {
    if (self.clickRight) {
        self.clickRight();
    }
}

@end
