
#import "QYCLA_GetUserTitleShowView.h"
#import "WHC_AutoLayout.h"
#import "LEEAlert.h"

#import "QYCLA_AvatarTitleDetailController.h"



@interface QYCLA_GetUserTitleShowView()

@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_titleImageView;

@end
@implementation QYCLA_GetUserTitleShowView


- (instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self setupView];
    }
    return self;
}

- (void)setupView {

    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("user_get_title_bg_light")]];

    UIImageView *img2 = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("user_get_title_bg")]];


    UIButton *but = [UIButton new];
    [but setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_rule_canle")] forState:UIControlStateNormal];

    [but addTarget:self action:@selector(close) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_img];
    [self addSubview:img2];
    [self addSubview:but];
    qyParm_img.whc_Size(kScaleWidth(290), kScaleWidth(290)).whc_Center(0, 0);
    img2.whc_Size(kScaleWidth(250), kScaleWidth(210)).whc_Center(0, 0);
    but.whc_TopSpaceToView(30, img2).whc_CenterX(0);

    self.qyParm_bgImgView = qyParm_img;

    

    UIButton *settingBtn = [UIButton new];
    [settingBtn setTitle:@"去设置" forState:UIControlStateNormal];
    [settingBtn.titleLabel setFont:kGlobelRegularFont(16)];
    [settingBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [settingBtn setBackgroundColor:kThemeColor];
    [self addSubview:settingBtn];
    settingBtn.whc_Size(kScaleWidth(116), kScaleWidth(40)).whc_BottomSpaceEqualViewOffset(img2, kScaleWidth(20)).whc_CenterX(0);
    [settingBtn addTarget:self action:@selector(pushSetting) forControlEvents:UIControlEventTouchUpInside];
    settingBtn.layer.masksToBounds = true;
    settingBtn.layer.cornerRadius = kScaleWidth(20);
    
    
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:qyParm_decorationImageView];
    self.qyParm_titleImageView = qyParm_decorationImageView;
    qyParm_decorationImageView.whc_Center(0, 0);
}

- (void)setGiftSource:(NSString *)source{
    [self.qyParm_titleImageView qyFunc_setImageWithUrl:source];
}
- (void)close {
    [LEEAlert closeWithCompletionBlock:nil];
}
- (void)pushSetting {
    MJWeakSelf
    [LEEAlert closeWithCompletionBlock:^{
        QYCLA_AvatarTitleDetailController *avatar = [[QYCLA_AvatarTitleDetailController alloc] init];
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:avatar animated:YES];
    }];
}
@end
