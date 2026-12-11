
#import "QYCLA_XZSingerGuideView.h"
#import "AppDelegate.h"

@interface QYCLA_XZSingerGuideView ()
@property (nonatomic, weak) UIView *qyParm_maskView;

@property (nonatomic, strong) CAShapeLayer *qyParm_layerOne;

@property (nonatomic, strong) UIImageView *bottomImgView;

@property (nonatomic, strong) UIButton *qyParm_rightBtn;

@property (nonatomic, strong) UIButton *qyParm_leftBtn;


@property (nonatomic, strong) UIView *qyParm_lineView;

@end

@implementation QYCLA_XZSingerGuideView

+ (instancetype)qyFunc_homeNewbieGuidanceView {
    
    BOOL status = [QYCLA_UserDefaults qyFunc_needSingerGuidanceTwo];
    if (!status) {
        return [[self alloc] initWithFrame:[UIScreen mainScreen].bounds];
    } else {
        return nil;
    }
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self jj_setUpView];
    }
    return self;
}

- (void)jj_setUpView {
    
    MJWeakSelf;
    UIView *qyParm_maskView = [[UIView alloc] init];
    qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.4);
    [self addSubview:qyParm_maskView];
    self.qyParm_maskView = qyParm_maskView;
    
    UIImageView *imgViewTwo = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_fourth_home")]];

    [self.qyParm_maskView addSubview:imgViewTwo];
    
    UIImageView *imgViewThree = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_third_home")]];

    [self.qyParm_maskView addSubview:imgViewThree];
    
    
    [imgViewTwo mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.offset(-(kScaleWidth(200) + kSafeAreaBottomHeight));
        make.left.offset(kScaleWidth(8));
    }];
    
    [imgViewThree mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(imgViewTwo);
        make.right.offset(-kScaleWidth(8));
    }];
    
    self.qyParm_leftBtn = [[UIButton alloc] init];
    [self.qyParm_leftBtn setBackgroundColor:[UIColor clearColor]];
    [self.qyParm_leftBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [QYCLA_UserDefaults qyFunc_storeTwoSingerGuidance:true];
        [QYCLA_MGJRouter openURL:kHMD("yze_/newOpenSinger")];



        [weakSelf removeFromSuperview];
    }];
    [self addSubview:self.qyParm_leftBtn];
    
    self.qyParm_rightBtn = [[UIButton alloc] init];
    [self.qyParm_rightBtn setBackgroundColor:[UIColor clearColor]];
    [self.qyParm_rightBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [QYCLA_UserDefaults qyFunc_storeTwoSingerGuidance:true];
        [QYCLA_MGJRouter openURL:kHMD("yze_/newOpenSinger") withUserInfo:@{@"type":@1} completion:nil];



        [weakSelf removeFromSuperview];
    }];
    [self addSubview:self.qyParm_rightBtn];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_maskView.frame = self.bounds;
    
    UIBezierPath *basePath = [UIBezierPath bezierPathWithRoundedRect:self.bounds cornerRadius:0];
    
    NSInteger h = !kIsiPhoneX ? kScaleWidth(34) : 0;
    
    CGFloat partyH = kScaleWidth(182);
    CGFloat partyX = kScaleWidth(15);
    CGFloat partyY = kHeight - partyH - kSafeAreaBottomHeight - kScaleWidth(9) - h;
    CGFloat partyW = kWidth - kScaleWidth(30);
    
    CGRect partyF = CGRectMake(partyX, partyY, partyW, partyH);
    
    UIBezierPath *partyPath = [[UIBezierPath bezierPathWithRoundedRect:partyF cornerRadius:kScaleWidth(8)] bezierPathByReversingPath];
    [basePath appendPath:partyPath];
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
    qyParm_shapeLayer.path = basePath.CGPath;
    _qyParm_layerOne = qyParm_shapeLayer;
    self.qyParm_maskView.layer.mask = qyParm_shapeLayer;
    self.qyParm_leftBtn.frame = CGRectMake(partyX, partyY, partyW * 0.5, partyH);
    self.qyParm_rightBtn.frame = CGRectMake(self.qyParm_leftBtn.right,partyY , partyW * 0.5, partyH);;
    
}

- (void)up{
    
    [UIView animateWithDuration:1 animations:^{
        self.bottomImgView.mj_y +=10;
    }];
    
    [UIView animateWithDuration:1 delay:1 options:UIViewAnimationOptionCurveEaseInOut animations:^{
        self.bottomImgView.mj_y -=10;
    } completion:^(BOOL finished) {
        [self up];
    }];
}


@end








@interface XZHomeNewView ()

@property (nonatomic, weak) UIView *qyParm_maskView;

@property (nonatomic, strong) CAShapeLayer *qyParm_layerOne;

@property (nonatomic, strong) UIView *qyParm_lineView;

@property (nonatomic, strong) UIButton *qyParm_goBtn;

@end

@implementation XZHomeNewView

+ (instancetype)qyFunc_homeNewbieGuidanceView {

        return nil;
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self jj_setUpView];
        AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
        [delegate.window addSubview:self];
    }
    return self;
}

- (void)jj_setUpView {
    MJWeakSelf;
    UIView *qyParm_maskView = [[UIView alloc] init];
    qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.7);
    [self addSubview:qyParm_maskView];
    self.qyParm_maskView = qyParm_maskView;
    
    UIImageView *imgViewOne = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("new_home_one")]];


    [self.qyParm_maskView addSubview:imgViewOne];
    
    UIImageView *imgViewTwo = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("new_home_two")]];


    [self.qyParm_maskView addSubview:imgViewTwo];
    


    
    [self.qyParm_maskView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.offset(kHeight);
    }];
    
    [imgViewTwo mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(11+kStatusBarHeight);
        make.left.offset(kScaleWidth(133));
    }];
    
    [imgViewOne mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(+kNoStatusNavigationBarHeight+kStatusBarHeight+15 + kScaleWidth(310));
        make.right.offset(-(kScaleWidth(44)));
    }];
    
    
    self.qyParm_goBtn = [[UIButton alloc] init];
    [self.qyParm_goBtn setImage:[UIImage imageNamed:kHMD("iknow_app_new")] forState:(UIControlStateNormal)];

    [self.qyParm_goBtn setBackgroundColor:[UIColor clearColor]];
    [self.qyParm_goBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [QYCLA_UserDefaults qyFunc_storeHomeGuidance:true];
        [weakSelf removeFromSuperview];
    }];
    [self.qyParm_maskView addSubview:self.qyParm_goBtn];
    
    
    [self.qyParm_goBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_maskView);
        make.bottom.offset(-(kSafeAreaBottomHeight + kScaleWidth(50)));
    }];
    
    
    
    
    UIBezierPath *basePath = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(0, 0, kWidth, kHeight) cornerRadius:0];
    
    
    CGFloat bottomW = self.width - kScaleWidth(26);
    CGFloat bottomH = kScaleWidth(90);
    CGFloat bottomX = kScaleWidth(13);;
    CGFloat bottomY = kNoStatusNavigationBarHeight+kStatusBarHeight+15;
    CGRect bottomRect = CGRectMake(bottomX, bottomY, bottomW, bottomH);
    
    UIBezierPath *partyPath1 = [[UIBezierPath bezierPathWithRoundedRect:bottomRect cornerRadius:kScaleWidth(9)] bezierPathByReversingPath];
    
    [basePath appendPath:partyPath1];
    
    CGFloat partyX1 = kScaleWidth(13);
    CGFloat partyY1 = bottomY + bottomH + kScaleWidth(20);
    CGFloat partyW1 = self.width - kScaleWidth(26);
    CGFloat partyH1 = kScaleWidth(190);
    CGRect partyF1 = CGRectMake(partyX1, partyY1, partyW1, partyH1);
    UIBezierPath *partyPath2 = [[UIBezierPath bezierPathWithRoundedRect:partyF1 cornerRadius:kScaleWidth(9)] bezierPathByReversingPath];
    [basePath appendPath:partyPath2];
    
    
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
    qyParm_shapeLayer.path = basePath.CGPath;
    _qyParm_layerOne = qyParm_shapeLayer;
    self.qyParm_maskView.layer.mask = qyParm_shapeLayer;
    
}


@end


@interface XZSingerRoomGameView ()

@property (nonatomic, weak) UIView *qyParm_maskView;

@property (nonatomic, weak) UIView *bottomView;

@property (nonatomic, strong) CAShapeLayer *qyParm_layerOne;

@property (nonatomic, strong) UIView *qyParm_lineView;

@property (nonatomic, strong) UIButton *qyParm_goBtn;

@end

@implementation XZSingerRoomGameView

+ (instancetype)qyFunc_homeNewbieGuidanceView {
    
    BOOL status = [QYCLA_UserDefaults qyFunc_needSingerGuidance];
    if (!status) {
        return [[self alloc] initWithFrame:[UIScreen mainScreen].bounds];
    } else {
        return nil;
    }
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self jj_setUpView];
        AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
        [delegate.window addSubview:self];
    }
    return self;
}

- (void)jj_setUpView {
    MJWeakSelf;
    UIView *qyParm_maskView = [[UIView alloc] init];
    qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.4);
    [self addSubview:qyParm_maskView];
    self.qyParm_maskView = qyParm_maskView;
    
    UIImageView *imgViewOne = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_new_singer_01")]];

    [self.qyParm_maskView addSubview:imgViewOne];
    
    UIImageView *imgViewTwo = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_new_singer_02")]];

    [self.qyParm_maskView addSubview:imgViewTwo];
    
 
    
    [self.qyParm_maskView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    [imgViewOne mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kNavigationBarHeight + kScaleWidth(5));
        make.left.offset(kScaleWidth(65));
    }];
    
    [imgViewTwo mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kNavigationBarHeight);
        make.left.equalTo(imgViewOne.mas_right).offset(kScaleWidth(20));
    }];
    

    self.qyParm_goBtn = [[UIButton alloc] init];
    [self.qyParm_goBtn setImage:[UIImage imageNamed:kHMD("iknow_app_new")] forState:(UIControlStateNormal)];

    [self.qyParm_goBtn setBackgroundColor:[UIColor clearColor]];
    [self.qyParm_goBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [QYCLA_UserDefaults qyFunc_storeSingerGuidance:true];
        [weakSelf removeFromSuperview];
    }];
    [self.qyParm_maskView addSubview:self.qyParm_goBtn];
    
    
    [self.qyParm_goBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_maskView);
        make.centerY.equalTo(self.qyParm_maskView);
    }];
    
    UIBezierPath *basePath = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(0, 0, kWidth, kHeight) cornerRadius:0];
    
    CGFloat partyH = kScaleWidth(30);
    CGFloat partyX = kScaleWidth(113);
    CGFloat partyY = kStatusBarHeight + kScaleWidth(15);
    CGFloat partyW = kScaleWidth(35);
    
    CGRect partyF = CGRectMake(partyX, partyY, partyW, partyH);
    
    UIBezierPath *partyPath = [[UIBezierPath bezierPathWithRoundedRect:partyF cornerRadius:kScaleWidth(3)] bezierPathByReversingPath];
    [basePath appendPath:partyPath];
    
    CGFloat btnW = kScaleWidth(30);
    CGFloat btnH = kScaleWidth(25);
    CGFloat btnX = kWidth - kScaleWidth(43) - btnW;
    CGFloat btnY = kStatusBarHeight + kScaleWidth(10);
    CGRect bottomsRect = CGRectMake(btnX, btnY, btnW, btnH);
    
    UIBezierPath *partyPath2 = [[UIBezierPath bezierPathWithRoundedRect:bottomsRect cornerRadius:kScaleWidth(8)] bezierPathByReversingPath];
    [basePath appendPath:partyPath2];
    
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
    qyParm_shapeLayer.path = basePath.CGPath;
    _qyParm_layerOne = qyParm_shapeLayer;
    self.qyParm_maskView.layer.mask = qyParm_shapeLayer;
    
}

@end


@interface XZPKRoomGameView ()

@property (nonatomic, weak) UIView *qyParm_maskView;

@property (nonatomic, weak) UIView *bottomView;

@property (nonatomic, strong) CAShapeLayer *qyParm_layerOne;

@property (nonatomic, strong) UIView *qyParm_lineView;

@property (nonatomic, strong) UIButton *qyParm_goBtn;

@end

@implementation XZPKRoomGameView

+ (instancetype)qyFunc_homeNewbieGuidanceView {
    
    BOOL status = [QYCLA_UserDefaults qyFunc_needPKGuidanceTwo];
    if (!status) {
        return [[self alloc] initWithFrame:[UIScreen mainScreen].bounds];
    } else {
        return nil;
    }
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self jj_setUpView];
        AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
        [delegate.window addSubview:self];
    }
    return self;
}

- (void)jj_setUpView {
    MJWeakSelf;
    UIView *qyParm_maskView = [[UIView alloc] init];
    qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.4);
    [self addSubview:qyParm_maskView];
    self.qyParm_maskView = qyParm_maskView;
    
    UIImageView *imgViewOne = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("pk_zy"))];

    [self.qyParm_maskView addSubview:imgViewOne];
    
    [self.qyParm_maskView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    [imgViewOne mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.offset(-(kSafeAreaBottomHeight + kScaleWidth(50)));
        make.left.offset(kScaleWidth(142 +45));
    }];
    

    self.qyParm_goBtn = [[UIButton alloc] init];
    [self.qyParm_goBtn setBackgroundColor:[UIColor clearColor]];
    [self.qyParm_goBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [QYCLA_UserDefaults qyFunc_storePKGuidance:true];
        [weakSelf removeFromSuperview];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            
            [QYCLA_MGJRouter openURL:kHMD("xz_/openMore-Pk")];


        });
        
    }];
    [self.qyParm_maskView addSubview:self.qyParm_goBtn];
    

    
    UIBezierPath *basePath = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(0, 0, kWidth, kHeight) cornerRadius:kScaleWidth(18)];
    
    CGFloat partyH = kScaleWidth(36);
    CGFloat partyX = kScaleWidth(152 +40);
    CGFloat partyY = kHeight - kSafeAreaBottomHeight - kScaleWidth(50);
    CGFloat partyW = kScaleWidth(36);
    
    CGRect partyF = CGRectMake(partyX, partyY, partyW, partyH);
    
    self.qyParm_goBtn.frame = partyF;
    
    UIBezierPath *partyPath = [[UIBezierPath bezierPathWithRoundedRect:partyF cornerRadius:kScaleWidth(3)] bezierPathByReversingPath];
    [basePath appendPath:partyPath];
    
    
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
    qyParm_shapeLayer.path = basePath.CGPath;
    _qyParm_layerOne = qyParm_shapeLayer;
    self.qyParm_maskView.layer.mask = qyParm_shapeLayer;
    
}

@end
