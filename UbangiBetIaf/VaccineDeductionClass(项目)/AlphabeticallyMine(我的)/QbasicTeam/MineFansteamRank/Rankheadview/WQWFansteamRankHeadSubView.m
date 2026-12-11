
#import "WQWFansteamRankHeadSubView.h"
#import "QYCLA_FansTeamLevelView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_FansteamModel.h"


@interface WQWFansteamRankHeadSubView()

@property(nonatomic, strong) QYCLA_BUserImageView *user_img;
@property(nonatomic, strong) QYCLA_FansTeamLevelView *levelView;

@property(nonatomic, strong) UILabel *userLab;
@property(nonatomic, strong) UILabel *loveLab;


@end

@implementation WQWFansteamRankHeadSubView



- (instancetype)initWithIndex:(NSInteger)index{
    self = [super init];
    if (self) {
        [self setupUI:index];
        self.userInteractionEnabled = true;
        [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(touchUser)]];
    }
    return self;
}

- (void)touchUser {
    if (self.userId.isNotBlank) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.userId];
    }
}

- (void)setupUI:(NSInteger)index {
    NSArray *imgNameArr = @[kHMD("fanst_top_rank_bg1"),kHMD("fanst_top_rank_bg2"),kHMD("fanst_top_rank_bg3")];

    NSArray *imgNameArr2 = @[kHMD("live_top_rank_1"),kHMD("live_top_rank_2"),kHMD("live_top_rank_3")];

    UIImageView *img = [UIImageView qyFunc_markImageByName:imgNameArr[index]];
    QYCLA_BUserImageView *userImg = [[QYCLA_BUserImageView alloc]initWithImage:kIMAGEMake(imgNameArr2[index])];
    userImg.contentMode = UIViewContentModeScaleAspectFill;

    self.user_img = userImg;
    QYCLA_FansTeamLevelView *img2 = [QYCLA_FansTeamLevelView new];
    self.levelView = img2;
    
    UILabel *lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(12)];
    lab.text = @"虚位以待";
    self.userLab = lab;

    UIImageView *img6 = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("fansteam_love"))];
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    lab2.text = @"-";

    self.loveLab = lab2;

    

    
    [self addSubview:img];
    [self addSubview:userImg];
    [self addSubview:lab];
    [self addSubview:img6];
    [self addSubview:lab2];
    [self addSubview:img2];


    if (index == 0) {
        img.whc_Size(kScaleWidth(62), kScaleWidth(112)).whc_CenterX(0).whc_TopSpace(kMargin16);
        userImg.whc_Size(kScaleWidth(60), kScaleWidth(60));
        userImg.layer.cornerRadius = kScaleWidth(30);
    }else{
        img.whc_Size(kScaleWidth(54), kScaleWidth(100)).whc_CenterX(0).whc_TopSpace(kMargin16*2);
        userImg.whc_Size(kScaleWidth(52), kScaleWidth(52));
        userImg.layer.cornerRadius = kScaleWidth(26);
    }
    userImg.layer.masksToBounds = true;
    userImg.whc_CenterToView(CGPointZero, img);
    lab.whc_CenterX(0).whc_TopSpaceToView(12, userImg);
    lab2.whc_CenterX(7).whc_TopSpaceToView(5, lab);
    img2.whc_CenterX(0).whc_TopSpaceToView(5, lab2);
    img6.whc_RightSpaceToView(3, lab2).whc_CenterYToView(0, lab2);
    
    img2.hidden = true;
}


- (void)viewsetDataModel:(WQWFansListModel *)model{
    [self.user_img qyFunc_setImageWithUrl:model.user_avatar];
    self.userLab.text = model.user_nickname;
    self.loveLab.text = model.fans_value;
    self.levelView.hidden = false;
    self.levelView.groupName = model.group_name;
    [self.levelView userSetLevel:model.user_group_level];
    
    self.userId = model.user_id;
}

@end
