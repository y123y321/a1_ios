
#import "QYCLA_AvatarView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SVGPas.h"

@interface QYCLA_AvatarView ()
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_decorationImageView;
@property(nonatomic, strong) SVGAPlayer *svgpaly;

@end

@implementation QYCLA_AvatarView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super initWithCoder:coder];
    if (self) {
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
       
       
    SVGAPlayer *svgapl = [SVGAPlayer new];
    [self addSubview:svgapl];
    self.svgpaly = svgapl;
    svgapl.userInteractionEnabled = false;
    svgapl.contentMode = UIViewContentModeScaleAspectFit;
    
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.userInteractionEnabled = YES;
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:qyParm_decorationImageView];
    self.qyParm_decorationImageView = qyParm_decorationImageView;
    

    svgapl.whc_SizeEqualView(qyParm_decorationImageView).whc_CenterToView(CGPointZero, qyParm_decorationImageView);
}


- (void)qyFunc_setViewDataWithAvatarUrl:(NSString *)qyParm_avatarUrl decorationUrl:(NSString *)decorationUrl {
    [self qyFunc_setViewDataWithAvatarUrl:qyParm_avatarUrl decorationUrl:decorationUrl WithSvgaUrl:@""];
}


///  麦位单独处理
- (void)qyFunc_setViewDataWithAvatarUrl:(NSString *)qyParm_avatarUrl decorationUrl:(NSString *)decorationUrl WithSvgaUrl:(NSString *)svgaurl{
    
    
    [self.qyParm_avatarImageView qyFunc_setImageUserWithUrl:qyParm_avatarUrl];

    if (svgaurl.isNotBlank) {
        self.qyParm_decorationImageView.hidden = true;
        self.svgpaly.hidden = false;
        
        MJWeakSelf
        [KKPSVG parseUrl:kstrForMat(KLocalUserDefault.vipModel.ornament_source_prefix, svgaurl) completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            weakSelf.svgpaly.videoItem = videoItem;
            [weakSelf.svgpaly startAnimation];
        } failureBlock:^(NSError * _Nullable error) {
            [weakSelf showDecoration:decorationUrl];
        }];
    }else{
        [self showDecoration:decorationUrl];
    }
}

- (void)showDecoration:(NSString *)decorationUrl {
    self.svgpaly.hidden = true;
    self.qyParm_decorationImageView.hidden = !decorationUrl.isNotBlank;
    [self.qyParm_decorationImageView qyFunc_setImageWithUrl:decorationUrl];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_decorationImageView.frame = self.bounds;
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat avatarImageViewW = self.qyParm_decorationImageView.width / scale;
    CGFloat avatarImageViewH = self.qyParm_decorationImageView.height / scale;
    CGFloat avatarImageViewX = (self.width - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = (self.height - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    
}

@end
