
#import "QYCLA_SignInPopView.h"
#import "QYCLA_SignInBaseView.h"
#import "QYCLA_SigninBaseModel.h"
#import "AppDelegate.h"
#import "QYCLA_TeanagerTipsView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_SignInPopView ()

@property (nonatomic, weak) QYCLA_SignInBaseView *qyParm_signinView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, strong) QYCLA_SigninBaseModel *qyParm_signinModel;
@end

@implementation QYCLA_SignInPopView

+ (instancetype)qyFunc_signinPopViewWithDic:(NSDictionary *)dic {
    QYCLA_SignInPopView *view = [[QYCLA_SignInPopView alloc] initWithFrame:[UIScreen mainScreen].bounds dic:dic];
    return view;
}

- (instancetype)initWithFrame:(CGRect)frame dic:(NSDictionary *)dic {
    if (self = [super initWithFrame:frame]) {
        self.qyParm_signinModel = [QYCLA_SigninBaseModel qyFunc_modelWithJson:dic];
        [self qyFunc_setUpView];
        [self qyFunc_showView];
    }
    return self;
}

- (void)qyFunc_addGesture {
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView)];
    [self addGestureRecognizer:tap];
}

- (void)qyFunc_setUpView {
    
    CGFloat signinViewW = kScaleWidth(305);
    CGFloat signinViewH = kScaleWidth(480);
    CGFloat signinViewX = (self.width - signinViewW) * 0.5;
    CGFloat signinViewY = (self.height - signinViewH) * 0.5 - kScaleWidth(80);
    CGRect signinViewF = CGRectMake(signinViewX, signinViewY, signinViewW, signinViewH);
    
    QYCLA_SignInBaseView *qyParm_signinView = [[QYCLA_SignInBaseView alloc] initWithFrame:signinViewF qyParm_insetWidth:kScaleWidth(16)];
    [qyParm_signinView qyFunc_setViewDataWithSigninModel:self.qyParm_signinModel];
    [self addSubview:qyParm_signinView];
    self.qyParm_signinView = qyParm_signinView;
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:@"sign_white_close"] forState:UIControlStateNormal];
    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    [qyParm_closeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(20));
        make.top.equalTo(qyParm_signinView.mas_bottom);
        make.centerX.offset(0);
    }];
    
    NSString *scrol = [QYCLA_UserDefaults qyFunc_getUserModel].user_score;
    kWeakObj(self);
    qyParm_signinView.qyParm_signinHandler = ^(NSString * _Nonnull user_score) {
        kStrongObj(self);
        [self qyFunc_addGesture];
        qyParm_closeButton.hidden = true;
        self.qyParm_signinView.hidden = true;
        
        UIImageView *qyParm_shineImage = [[UIImageView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(184), kScaleWidth(184))];
        qyParm_shineImage.center = self.center;
        qyParm_shineImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("signin_mask_shining")];
        [self addSubview:qyParm_shineImage];

        UIImageView *qyParm_iconImage = [UIImageView qyFunc_markImageByName:kHMD("sign_suc")];
        [self addSubview:qyParm_iconImage];
        [qyParm_iconImage mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.offset(0);
            make.width.height.offset(kScaleWidth(184));
        }];
        
        [qyParm_shineImage.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimation] forKey:kHMD("213")];

        UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(16)];
        lab1.text = @"签到成功";
        [self addSubview:lab1];
        
        lab1.whc_CenterX(0).whc_BottomSpaceEqualViewOffset(qyParm_iconImage, kScaleWidth(15));
        UILabel *lab12 = [UILabel newLabByColor:kColor(0xFFD63E) font:kGlobelRegularFont(14)];
        lab12.text = kstrForMat(@(user_score.integerValue - scrol.integerValue), @"积分");
        [self addSubview:lab12];
        lab12.whc_TopSpaceToView(10, lab1).whc_CenterX(0);
    };

    
}

- (void)qyFunc_showView {
    
    
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    QYCLA_TeanagerTipsView *qyParm_tipsView;
    for (UIView *subView in delegate.window.subviews) {
        if ([subView isKindOfClass:[QYCLA_TeanagerTipsView class]]) {
            qyParm_tipsView = (QYCLA_TeanagerTipsView *)subView;
        }
    }
    
    if (qyParm_tipsView) {
        [delegate.window insertSubview:self belowSubview:qyParm_tipsView];
    } else {
        [delegate.window addSubview:self];
    }
    
    self.backgroundColor = [UIColor clearColor];
    self.qyParm_signinView.bottom = self.top;
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        self.qyParm_signinView.centerY = self.centerY;
    }];
    
    
}

- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = [UIColor clearColor];
        self.qyParm_signinView.top = self.height;
        self.qyParm_closeButton.hidden = YES;
        self.alpha = 0;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

@end
