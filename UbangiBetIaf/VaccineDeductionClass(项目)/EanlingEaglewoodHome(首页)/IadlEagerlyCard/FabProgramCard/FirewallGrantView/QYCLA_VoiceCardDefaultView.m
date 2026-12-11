
#import "QYCLA_VoiceCardDefaultView.h"
#import "QYCLA_GradientButton.h"
@interface QYCLA_VoiceCardDefaultView ()
@property (nonatomic, weak) UIImageView *qyParm_bgImageView;
@property (nonatomic, weak) CALayer *qyParm_whiteLayer;
@property (nonatomic, weak) UILabel *qyParm_defaultLabel;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_defaultButton;
@property (nonatomic, weak) QYCLA_GradientButton *reloadButton;
@property (nonatomic, copy) void (^reloadHandler)(void);
@property (nonatomic, copy) void (^qyParm_goHandler)(void);
@end

@implementation QYCLA_VoiceCardDefaultView

- (instancetype)init {
    
    if (self = [super init]) {
    
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_bgImageView = [[UIImageView alloc] init];
    qyParm_bgImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_card_cell_bg")];

    [self addSubview:qyParm_bgImageView];
    self.qyParm_bgImageView = qyParm_bgImageView;
    
    CALayer *qyParm_whiteLayer = [[CALayer alloc] init];
    qyParm_whiteLayer.backgroundColor = kRGBColor(0xffffff, 0.66).CGColor;
    [qyParm_bgImageView.layer addSublayer:qyParm_whiteLayer];
    self.qyParm_whiteLayer = qyParm_whiteLayer;
    
    UILabel *qyParm_defaultLabel = [[UILabel alloc] init];
    qyParm_defaultLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_defaultLabel.font = kGlobelRegularFont(14);
    qyParm_defaultLabel.textColor = kTitleColor222;
    qyParm_defaultLabel.text = @"都没有喜欢的，去聊天室逛逛~";
    [self addSubview:qyParm_defaultLabel];
    self.qyParm_defaultLabel = qyParm_defaultLabel;
    
    QYCLA_GradientButton *qyParm_defaultButton = [[QYCLA_GradientButton alloc] init];
    qyParm_defaultButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_defaultButton.qyParm_gradientColorArrays = @[kPinkColor, kThemeColor2];
    [qyParm_defaultButton setTitle:@"GO" forState:UIControlStateNormal];




    [qyParm_defaultButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_defaultButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_defaultButton addTarget:self action:@selector(qyFunc_go) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_defaultButton];
    self.qyParm_defaultButton = qyParm_defaultButton;
    
    QYCLA_GradientButton *reloadButton = [[QYCLA_GradientButton alloc] init];
    reloadButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    reloadButton.qyParm_gradientColorArrays = @[kPinkColor, kThemeColor2];
    [reloadButton setTitle:@"重新加载" forState:UIControlStateNormal];
    [reloadButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    reloadButton.titleLabel.font = kGlobelRegularFont(14);
    [reloadButton addTarget:self action:@selector(qyFunc_reload) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:reloadButton];
    self.reloadButton = reloadButton;
}

- (void)qyFunc_voiceCardDefaultViewWithReloadHandler:(void (^)(void))reloadHandler {
    
    self.reloadHandler = reloadHandler;
    
}

- (void)qyFunc_voiceCardDefaultViewWithGoHandler:(void (^)(void))qyParm_goHandler {
    
    self.qyParm_goHandler = qyParm_goHandler;
    
}

- (void)qyFunc_go {
    if (self.qyParm_goHandler) {
        self.qyParm_goHandler();
    }
}

- (void)qyFunc_reload {
    
    if (self.reloadHandler) {
        self.reloadHandler();
    }
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_bgImageView.frame = self.bounds;
    
    CGFloat whiteLayerW = kScaleWidth(290);
    CGFloat whiteLayerH = kScaleWidth(414);
    CGFloat whiteLayerX = (self.qyParm_bgImageView.width - whiteLayerW) * 0.5;
    CGFloat whiteLayerY = (self.qyParm_bgImageView.height - whiteLayerH) * 0.5;
    self.qyParm_whiteLayer.frame = CGRectMake(whiteLayerX, whiteLayerY, whiteLayerW, whiteLayerH);
    
    CGFloat defaultLabelH = kScaleWidth(16);
    
    CGFloat defaultButtonH = kScaleWidth(30);
    
    CGFloat margin = kScaleWidth(20);

    CGFloat reloadButtonH = defaultButtonH;
    
    CGFloat defaultLabelX = 0;
    CGFloat defaultLabelY = (self.height - defaultLabelH - defaultButtonH - margin - reloadButtonH - margin) * 0.5;
    CGFloat defaultLabelW = self.width - defaultLabelX * 2;
    self.qyParm_defaultLabel.frame = CGRectMake(defaultLabelX, defaultLabelY, defaultLabelW, defaultLabelH);
    
    
    CGFloat defaultButtonW = kScaleWidth(100);
    CGFloat defaultButtonX = (self.width - defaultButtonW) * 0.5;
    CGFloat defaultButtonY = self.qyParm_defaultLabel.bottom + margin;
    self.qyParm_defaultButton.frame = CGRectMake(defaultButtonX, defaultButtonY, defaultButtonW, defaultButtonH);
    [self.qyParm_defaultButton qyFunc_cornerAllCornersWithCornerRadius:defaultButtonH * 0.5];
    
    CGFloat reloadButtonX = defaultButtonX;
    CGFloat reloadButtonY = self.qyParm_defaultButton.bottom + margin;
    CGFloat reloadButtonW = defaultButtonW;
    self.reloadButton.frame = CGRectMake(reloadButtonX, reloadButtonY, reloadButtonW, reloadButtonH);
    [self.reloadButton qyFunc_cornerAllCornersWithCornerRadius:reloadButtonH * 0.5];
    
}

@end
