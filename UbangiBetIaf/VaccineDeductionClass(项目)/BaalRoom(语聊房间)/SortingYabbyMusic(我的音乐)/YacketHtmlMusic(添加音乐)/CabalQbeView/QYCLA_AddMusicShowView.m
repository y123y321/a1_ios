
#import "QYCLA_AddMusicShowView.h"
#import "WHC_AutoLayout.h"
#import "LEEAlert.h"




@interface QYCLA_AddMusicShowView ()<UIAlertViewDelegate>

@property (nonatomic, weak) UILabel *qyParm_ipAddressLab;

@end

@implementation QYCLA_AddMusicShowView

- (instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self setupView];
    }
    return self;
}
- (void)layoutSubviews{
    [super layoutSubviews];
    [self qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(15)];
}

- (void)setupView {
    [self setBackgroundColor:[UIColor whiteColor]];
    
    UIImageView *imgV = [[UIImageView alloc]init];
    [self addSubview:imgV];
    imgV.whc_LeftSpace(0).whc_TopSpace(0).whc_RightSpace(0).whc_HeightWidthRatio(0.5);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        imgV.image = [UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
            graColor.fromColor = kThemeColor2;
            graColor.toColor = kThemeColor3;
            graColor.type = QQGradualChangeTypeUpToDown;
        } size:imgV.bounds.size cornerRadius:QQRadiusMake(kScaleWidth(15), kScaleWidth(15), 0,0)];
    });
    UILabel *topl2 = [UILabel new];
    [topl2 setFont:kGlobelMediumFont(18)];
    [topl2 setText:@"添加本地歌曲"];
    topl2.textColor = [UIColor whiteColor];
    [self addSubview:topl2];
    topl2.whc_CenterX(0).whc_TopSpace(kScaleWidth(30));

    UIImageView *img1 = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("uploadMusicPhone")]];

    [self addSubview:img1];
    UIImageView *img2 = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("uploadMusicWifi")]];

    [self addSubview:img2];
    UIImageView *img3 = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("uploadMusicCom")]];

    [self addSubview:img3];
    img2.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(30), topl2);
    img1.whc_CenterYToView(0, img2).whc_RightSpaceToView(kScaleWidth(40), img2);
    img3.whc_CenterYToView(0, img2).whc_LeftSpaceToView(kScaleWidth(40), img2);;

    UILabel *topl = [UILabel new];
    [self addSubview:topl];
    [topl setFont:kGlobelMediumFont(18)];
    [topl setText:@"请在电脑浏览器输入"];
    topl.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(26), imgV);
    
    UILabel *ipLab = [UILabel new];
    [ipLab setFont:kGlobelMediumFont(18)];
    [ipLab setTextColor:kRedColor];
    [self addSubview:ipLab];
    ipLab.whc_CenterX(0).whc_TopSpaceToView(3, topl);
    self.qyParm_ipAddressLab = ipLab;
    
    UILabel *qyParm_tipLab = [UILabel new];
    qyParm_tipLab.text = @"请保持手机和电脑在同一局域网，在打开的界面上直接导入或删除音乐";
    qyParm_tipLab.numberOfLines = 0;
    qyParm_tipLab.font = kGlobelRegularFont(14);
    qyParm_tipLab.textColor = kTitleColor222;
    [self addSubview:qyParm_tipLab];
    qyParm_tipLab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(26), ipLab).whc_Width(kScaleWidth(225));
    
    
    UILabel *bLab = [UILabel new];
    bLab.textColor = kTitleColor999;
    bLab.font = kGlobelRegularFont(12);
    bLab.text = @"推荐使用最新版本的Chrome浏览器";
    [self addSubview:bLab];
    bLab.whc_CenterX(0)
    .whc_BottomSpace(kScaleWidth(20));
    
    
    UIButton *but = [UIButton new];
    [but setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:@"white_close"] forState:UIControlStateNormal];
    
    [but addTarget:self action:@selector(close) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:but];
    but.whc_RightSpace(20).whc_TopSpace(20);
    [but setEnlargeEdgeWithTop:15 right:15 bottom:15 left:15];

}

- (void)setQyParm_ipAddress:(NSString *)qyParm_ipAddress{
    _qyParm_ipAddress = qyParm_ipAddress;
    self.qyParm_ipAddressLab.text = qyParm_ipAddress;
}


- (void)close {
    [self showOkayCancelAlert];
}

- (void)showOkayCancelAlert {
    NSString *title = @"温馨提示";
    NSString *message = @"关闭页面将会中断音乐传输，确认要关闭吗？";
    NSString *cancelButtonTitle = @"取消";
    NSString *otherButtonTitle = @"确认";

    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:title message:message preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:cancelButtonTitle style:UIAlertActionStyleCancel handler:^(UIAlertAction *action) {
        kLog(@"The \"Okay/Cancel\" alert's cancel action occured.");
    }];
    
    UIAlertAction *otherAction = [UIAlertAction actionWithTitle:otherButtonTitle style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        kLog(@"The \"Okay/Cancel\" alert's other action occured.");
        [LEEAlert closeWithCompletionBlock:nil];
    }];
    
    [alertController addAction:cancelAction];
    [alertController addAction:otherAction];
    
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentViewController:alertController animated:YES completion:nil];
}






@end
