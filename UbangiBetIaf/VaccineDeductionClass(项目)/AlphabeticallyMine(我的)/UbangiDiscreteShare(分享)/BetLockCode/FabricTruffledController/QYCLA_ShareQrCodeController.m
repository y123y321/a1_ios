
#import "QYCLA_ShareQrCodeController.h"
#import "QYCLA_GradientView.h"
#import "QYCLA_GradientButton.h"
@interface QYCLA_ShareQrCodeController ()
@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) UIImageView *qyParm_qrContainerImageView;
@property (nonatomic, weak) UILabel *qyParm_qrTitleLabel;
@property (nonatomic, weak) UIView *qyParm_qrContainerView;
@property (nonatomic, weak) UIImageView *qyParm_qrImageView;
@property (nonatomic, weak) UIImageView *qyParm_logoImageView;
@property (nonatomic, weak) UILabel *qyParm_sloganLabel;
@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@property (nonatomic, weak) UIButton *qyParm_saveButton;
@end

@implementation QYCLA_ShareQrCodeController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.gk_navTitle = @"邀请好友";
    
    [self qyFunc_setUpView];
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
    qyParm_backgroundImageView.image = [kHMD("share_qr_background") qyFunc_defaultCapInsetsResizableImage];

    [self.view addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    

    UIImageView *qyParm_qrContainerImageView = [[UIImageView alloc] init];
    qyParm_qrContainerImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_share_qr_container")];

    [qyParm_backgroundImageView addSubview:qyParm_qrContainerImageView];
    self.qyParm_qrContainerImageView = qyParm_qrContainerImageView;
    
    UILabel *qyParm_qrTitleLabel = [[UILabel alloc] init];
    qyParm_qrTitleLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_qrTitleLabel.textColor = kTitleColor222;
    qyParm_qrTitleLabel.font = kGlobelMediumFont(18);
    qyParm_qrTitleLabel.text = @"邀请二维码";
    [qyParm_qrContainerImageView addSubview:qyParm_qrTitleLabel];
    self.qyParm_qrTitleLabel = qyParm_qrTitleLabel;
    
    UIImageView *qyParm_qrImageView = [[UIImageView alloc] init];
    qyParm_qrImageView.image = [QYCLA_YZEGlobalTool qyFunc_createQrCodeImageWithUrl:self.qyParm_share_url withSize:kScaleWidth(161)];
    [qyParm_qrContainerImageView addSubview:qyParm_qrImageView];
    self.qyParm_qrImageView = qyParm_qrImageView;
    
    
    UIImageView *qyParm_logoImageView = [[UIImageView alloc] init];
    qyParm_logoImageView.image = [UIImage imageNamed:kHMD("screen_one_icon")];

    qyParm_logoImageView.layer.cornerRadius = kScaleWidth(5);
    qyParm_logoImageView.layer.borderWidth = 3;
    qyParm_logoImageView.layer.borderColor = kColor(0xffffff).CGColor;
    qyParm_logoImageView.layer.masksToBounds = YES;
    [qyParm_qrContainerImageView addSubview:qyParm_logoImageView];
    self.qyParm_logoImageView = qyParm_logoImageView;
    
    UILabel *qyParm_sloganLabel = [[UILabel alloc] init];
    qyParm_sloganLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_sloganLabel.textColor = kThemeColor;
    qyParm_sloganLabel.font = kGlobelRegularFont(13);
    qyParm_sloganLabel.text = @"暖心陪伴你的每一刻";
    [qyParm_qrContainerImageView addSubview:qyParm_sloganLabel];
    self.qyParm_sloganLabel = qyParm_sloganLabel;
    
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_tipsLabel.textColor = kTitleColor999;
    qyParm_tipsLabel.font = kGlobelRegularFont(11);
    qyParm_tipsLabel.text = @"长按此图，识别图中二维码";
    [qyParm_qrContainerImageView addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    
    UIButton *qyParm_saveButton = [[UIButton alloc] init];
    [qyParm_saveButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_share_qr_save")] forState:UIControlStateNormal];

    [qyParm_saveButton setTitle:@"保存图片" forState:UIControlStateNormal];
    [qyParm_saveButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    qyParm_saveButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_saveButton addTarget:self action:@selector(qyFunc_saveQrCode) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_saveButton];
    self.qyParm_saveButton = qyParm_saveButton;
    
  
}


- (void)qyFunc_saveQrCode {
    
    UIImage *image = [self qyFunc_needSaveIamge];
    
    UIImageWriteToSavedPhotosAlbum(image, self, @selector(image:didFinishSavingWithError:contextInfo:), NULL);
}

- (void)image:(UIImage *)image didFinishSavingWithError:(NSError *)error contextInfo:(void *)contextInfo;
{
    if (error) {
        [Toast showTipsViewWithString:@"二维码保存到相册失败"];
    } else {
        [Toast showTipsViewWithString:@"二维码保存到相册成功"];
    }
    
}



- (UIImage *)qyFunc_needSaveIamge
{
    
    CGSize s = CGSizeMake(self.qyParm_backgroundImageView.width , self.qyParm_backgroundImageView.height);
    
    
    UIGraphicsBeginImageContextWithOptions(s, NO, [UIScreen mainScreen].scale);
    
    [self.qyParm_backgroundImageView.layer renderInContext:UIGraphicsGetCurrentContext()];
    
    UIImage*image = UIGraphicsGetImageFromCurrentImageContext();
    
    UIGraphicsEndImageContext();

    
    return image;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    self.qyParm_backgroundImageView.frame = self.view.bounds;
    

    CGFloat qrContainerImageViewH = kScaleWidth(371);
    CGFloat qrSaveMargin = kScaleWidth(11);
    CGFloat saveButtonH = kScaleWidth(59);
  
    

    CGFloat qrContainerImageViewY = (self.view.height - qrContainerImageViewH - qrSaveMargin - saveButtonH) * 0.5;
    CGFloat qrContainerImageViewW = kScaleWidth(287);
    CGFloat qrContainerImageViewX = (self.view.width - qrContainerImageViewW) * 0.5;
    self.qyParm_qrContainerImageView.frame = CGRectMake(qrContainerImageViewX, qrContainerImageViewY, qrContainerImageViewW, qrContainerImageViewH);
    
    
    CGFloat saveButtonW = kScaleWidth(143);
    CGFloat saveButtonX = (self.view.width - saveButtonW) * 0.5;
    CGFloat saveButtonY = self.qyParm_qrContainerImageView.bottom + qrSaveMargin;
    self.qyParm_saveButton.frame = CGRectMake(saveButtonX, saveButtonY, saveButtonW, saveButtonH);
    [self.qyParm_saveButton qyFunc_cornerAllCornersWithCornerRadius:saveButtonH * 0.5];
    
    
    CGFloat qrTitleLabelX = 0;
    CGFloat qrTitleLabelY = kScaleWidth(27);
    CGFloat qrTitleLabelW = qrContainerImageViewW - qrTitleLabelX * 2;
    CGFloat qrTitleLabelH = kScaleWidth(21);
    self.qyParm_qrTitleLabel.frame = CGRectMake(qrTitleLabelX, qrTitleLabelY, qrTitleLabelW, qrTitleLabelH);
    
    
    CGFloat qrImageViewW = kScaleWidth(161);
    CGFloat qrImageViewH = kScaleWidth(161);
    CGFloat qrImageViewX = (qrContainerImageViewW - qrImageViewW) * 0.5;
    CGFloat qrImageViewY = kScaleWidth(89);
    self.qyParm_qrImageView.frame = CGRectMake(qrImageViewX, qrImageViewY, qrImageViewW, qrImageViewH);
    
    CGFloat logoImageViewW = kScaleWidth(44);
    CGFloat logoImageViewH = kScaleWidth(44);
    CGFloat logoImageViewX = (qrContainerImageViewW - logoImageViewW) * 0.5;
    CGFloat logoImageViewY = qrImageViewY + (qrImageViewH - logoImageViewH) * 0.5;
    self.qyParm_logoImageView.frame = CGRectMake(logoImageViewX, logoImageViewY, logoImageViewW, logoImageViewH);
    
    
    CGFloat sloganLabelX = 0;
    CGFloat sloganLabelY = self.qyParm_qrImageView.bottom + kScaleWidth(15);
    CGFloat sloganLabelW = qrContainerImageViewW - sloganLabelX * 2;
    CGFloat sloganLabelH = kScaleWidth(15);
    self.qyParm_sloganLabel.frame = CGRectMake(sloganLabelX, sloganLabelY, sloganLabelW, sloganLabelH);
    
    CGFloat tipsLabelH = kScaleWidth(13);
    CGFloat tipsLabelX = 0;
    CGFloat tipsLabelY = qrContainerImageViewH - tipsLabelH - kScaleWidth(20);
    CGFloat tipsLabelW =  qrContainerImageViewW - tipsLabelX * 2;
    self.qyParm_tipsLabel.frame = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
}

@end
