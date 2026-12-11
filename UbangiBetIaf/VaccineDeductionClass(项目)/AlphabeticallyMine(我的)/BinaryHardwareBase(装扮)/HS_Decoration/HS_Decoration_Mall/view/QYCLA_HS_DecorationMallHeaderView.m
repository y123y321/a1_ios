

#import "QYCLA_HS_DecorationMallHeaderView.h"
#import "QYCLA_AvatarView.h"
#import "QYCLA_SVGPas.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_HS_DecorationMallHeaderView ()
@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) CALayer *qyParm_containerLayer;

@property (nonatomic, strong) QYCLA_BUserImageView *avatarView;
@property (nonatomic, strong) QYCLA_BUserBoxImageView *decorationView;
@property(nonatomic, strong) SVGAPlayer *svgpaly;


@property (nonatomic, strong) SVGAPlayer *player;

@end

@implementation QYCLA_HS_DecorationMallHeaderView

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
    
    
    [qyParm_backgroundImageView addSubview:self.player];
    
    CALayer *qyParm_containerLayer = [[CALayer alloc] init];
    qyParm_containerLayer.backgroundColor = kRGBColor(0xffffff, 0.2).CGColor;
    qyParm_containerLayer.masksToBounds = YES;
    qyParm_containerLayer.cornerRadius = kScaleWidth(33);
    [self.qyParm_backgroundImageView.layer addSublayer:qyParm_containerLayer];
    self.qyParm_containerLayer = qyParm_containerLayer;
    
    
    QYCLA_BUserImageView *avaterView = [QYCLA_BUserImageView new];
    avaterView.size = CGSizeMake(kScaleWidth(60.0), kScaleWidth(60.0));
    avaterView.backgroundColor = [UIColor clearColor];
    avaterView.contentMode = UIViewContentModeScaleAspectFill;
    [avaterView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(30.0)];
    [self.qyParm_backgroundImageView addSubview: avaterView];
    self.avatarView = avaterView;
    
    QYCLA_BUserBoxImageView *decorationView = [QYCLA_BUserBoxImageView new];
    decorationView.backgroundColor = [UIColor clearColor];
    [self.qyParm_backgroundImageView addSubview:decorationView];
    self.decorationView = decorationView;
    
    
    
    self.player.whc_SizeWH(kScaleWidth(92)).whc_CenterToView(CGPointZero, decorationView);
    
    SVGAPlayer *svgapl = [SVGAPlayer new];
    [qyParm_backgroundImageView addSubview:svgapl];
    self.svgpaly = svgapl;
    svgapl.userInteractionEnabled = false;
    svgapl.contentMode = UIViewContentModeScaleAspectFit;
    svgapl.whc_SizeEqualView(decorationView).whc_CenterToView(CGPointZero, decorationView);

}

- (void)qyFunc_updateUserInfo {
    
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    [self.avatarView qyFunc_setImageUserWithUrl:qyParm_userModel.user_avatar];
    if ([qyParm_userModel.user_frame_source isNotBlank]) {
        [self.decorationView qyFunc_setImageWithUrl:qyParm_userModel.user_frame_source];
    }
    
}

-(void)previewWith:(QYCLA_DecorationBaseModel *)model category:(HSDecorationCate)cate{
    switch (cate) {
        case HSDecorationCateAvatar:
            [self showDecoration:model];
            break;
        case HSDecorationCateLightWave:
            [self previewWaveWithModel:model];
            break;
        case HSDecorationCateScore:
            if ([model.ornament_category isEqualToString:kHMD("avatar_frame")] ||
                [model.ornament_category isEqualToString:kHMD("host_seat")]) {
                [self showDecoration:model];
            }else if ([model.ornament_category isEqualToString:kHMD("sound_wave")]){
                [self previewWaveWithModel:model];
            }
            break;
        default:
            break;
    }
    
}

- (void)showDecoration:(QYCLA_DecorationBaseModel *)model{
    self.player.hidden = YES;
    
//    [self.decorationView qyFunc_setImageWithUrl:model.ornament_source];
    
    if (model.ornament_svga_source.isNotBlank) {
        self.decorationView.hidden = true;
        self.svgpaly.hidden = false;
        MJWeakSelf
        [KKPSVG parseUrl:kstrForMat(KLocalUserDefault.vipModel.ornament_source_prefix, model.ornament_svga_source) completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            weakSelf.svgpaly.videoItem = videoItem;
            [weakSelf.svgpaly startAnimation];
        } failureBlock:^(NSError * _Nullable error) {
            weakSelf.decorationView.hidden = false;
            [weakSelf.decorationView qyFunc_setImageWithUrl:model.ornament_source];
        }];
    }else{
        self.svgpaly.hidden = true;
        self.decorationView.hidden = false;
        [self.decorationView qyFunc_setImageWithUrl:model.ornament_source];
    }

}

- (void)previewWaveWithModel:(QYCLA_DecorationBaseModel *)model{
    
    self.player.hidden = NO;
    if (model.ornament_source != nil) {
        kWeakObj(self);
        [KKPSVG parseUrl:model.ornament_source completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            kStrongObj(self);
            if (videoItem != nil) {
                self.player.videoItem = videoItem;
                [self.player startAnimation];
            }
        } failureBlock:^(NSError * _Nullable error) {
        }];
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat backImageX = kScaleWidth(10.0);
    CGFloat backImageY = kScaleWidth(8.0) + kNavigationBarHeight;
    CGFloat backImageW = kScaleWidth(355.0);
    CGFloat backImageH = kScaleWidth(178.0);
    
    self.qyParm_backgroundImageView.frame = CGRectMake(backImageX, backImageY, backImageW, backImageH);
    
    CGFloat containerLayerW = kScaleWidth(66);
    CGFloat containerLayerH = kScaleWidth(66);
    CGFloat containerLayerX = (backImageW - containerLayerW) * 0.5;
    CGFloat containerLayerY = kScaleWidth(45.0);
    self.qyParm_containerLayer.frame = CGRectMake(containerLayerX, containerLayerY, containerLayerW, containerLayerH);
    

    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat playerW = kScaleWidth(60) * scale;
    CGFloat playerH = kScaleWidth(60) * scale;
    self.decorationView.frame = CGRectMake(0, 0, playerW, playerH);
    self.decorationView.center = self.qyParm_containerLayer.center;
    
    CGFloat avatarW = kScaleWidth(60);
    CGFloat avatarH = kScaleWidth(60);
    self.avatarView.frame = CGRectMake(0.0, 0.0, avatarW, avatarH);
    self.avatarView.center = self.decorationView.center;
    
}

- (SVGAPlayer *)player {
    
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectZero];
    }
    return _player;
}


@end
