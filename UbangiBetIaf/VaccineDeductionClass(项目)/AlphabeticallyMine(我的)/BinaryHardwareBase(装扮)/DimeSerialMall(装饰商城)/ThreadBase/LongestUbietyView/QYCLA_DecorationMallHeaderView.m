
#import "QYCLA_DecorationMallHeaderView.h"
#import "QYCLA_AvatarView.h"
@interface QYCLA_DecorationMallHeaderView ()
@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) CALayer *qyParm_containerLayer;
@property (nonatomic, weak) QYCLA_AvatarView *qyParm_avatarView;

@end

@implementation QYCLA_DecorationMallHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
        
        [self qyFunc_updateUserInfo];
        kWeakObj(self);
        [QYCLA_MGJRouter registerURLPattern:qyParm_MCOBuyAvatarDecorationSuccessRouter toHandler:^(NSDictionary *routerParameters) {
            kStrongObj(self);
            [self qyFunc_updateUserInfo];
        }];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
    qyParm_backgroundImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("dress_header_back")];

    [self addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    CALayer *qyParm_containerLayer = [[CALayer alloc] init];
    qyParm_containerLayer.backgroundColor = kRGBColor(0xffffff, 0.2).CGColor;
    qyParm_containerLayer.masksToBounds = YES;
    qyParm_containerLayer.cornerRadius = kScaleWidth(50);
    [self.layer addSublayer:qyParm_containerLayer];
    self.qyParm_containerLayer = qyParm_containerLayer;
    
    
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [self addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    
}

- (void)qyFunc_updateUserInfo {
    
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    
    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:qyParm_userModel.user_avatar decorationUrl:qyParm_userModel.user_frame_source WithSvgaUrl:qyParm_userModel.user_avatar_frame_svga];
}



- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_backgroundImageView.frame = self.bounds;
    
    CGFloat containerLayerW = kScaleWidth(100);
    CGFloat containerLayerH = kScaleWidth(100);
    CGFloat containerLayerX = (self.width - containerLayerW) * 0.5;
    CGFloat containerLayerY = (self.height - containerLayerH) * 0.5;
    self.qyParm_containerLayer.frame = CGRectMake(containerLayerX, containerLayerY, containerLayerW, containerLayerH);
    

    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    
    CGFloat playerW = kScaleWidth(94) * scale;
    CGFloat playerH = kScaleWidth(94) * scale;
    CGFloat playerX = (self.width - playerW) * 0.5;
    CGFloat playerY = (self.height - playerH) * 0.5;
    self.qyParm_avatarView.frame = CGRectMake(playerX, playerY, playerW, playerH);
    
}

@end
