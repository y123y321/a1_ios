
#import "QYCLA_ZoneVoiceContentView.h"
#import "QYCLA_YZEUIKit.h"
#import "HNZoneModel.h"

@interface QYCLA_ZoneVoiceContentView ()

@property (nonatomic, weak) UIImageView * background;
@property (nonatomic, weak) UIImageView *qyParm_statusImage;
@property (nonatomic, weak) YYAnimatedImageView *qyParm_voiceImageView;
@property (nonatomic, weak) UILabel *qyParm_voiceLabel;


@end

@implementation QYCLA_ZoneVoiceContentView

- (instancetype)init {
    
    if (self = [super init]) {
        self.hidden = YES;
        
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *background = [[UIImageView alloc] init];
    background.image = [QYCLA_Image qyFunc_imageNamed:kHMD("timeline_voice_background")];

    [self addSubview:background];
    self.background = background;
    
    UIImageView *qyParm_statusImage = [[UIImageView alloc] init];
    qyParm_statusImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_detail_voice_play")];

    [self addSubview:qyParm_statusImage];
    self.qyParm_statusImage = qyParm_statusImage;
    
    YYAnimatedImageView *qyParm_voiceImageView = [[YYAnimatedImageView alloc] init];
        qyParm_voiceImageView.contentMode = UIViewContentModeScaleAspectFit;
        qyParm_voiceImageView.autoPlayAnimatedImage = NO;

        
    UIImage *image = [[YYFrameImage alloc] initWithImagePaths:[[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_timeLineAudioAnimatedArray oneFrameDuration:0.04 loopCount:10000];
    qyParm_voiceImageView.image = image;
    [self addSubview:qyParm_voiceImageView];
    self.qyParm_voiceImageView = qyParm_voiceImageView;
    
    
    UILabel *qyParm_voiceLabel = [[UILabel alloc] init];
    qyParm_voiceLabel.textAlignment = NSTextAlignmentRight;
    qyParm_voiceLabel.textColor = kPinkColor;
    qyParm_voiceLabel.font = kGlobelRegularFont(14);
    [self addSubview:qyParm_voiceLabel];
    self.qyParm_voiceLabel = qyParm_voiceLabel;
}

- (void)qyFunc_setVoiceContentViewDataWithModel:(HNZoneModel *)qyParm_zoneModel {
    
    
    self.qyParm_voiceLabel.text = [NSString stringWithFormat:@"%@″",qyParm_zoneModel.short_posts_media_duration];
    
    if (qyParm_zoneModel.isPlaying == YES) {
        self.qyParm_statusImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_detail_voice_stop")];

        [self.qyParm_voiceImageView startAnimating];
    } else {
        self.qyParm_statusImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_detail_voice_play")];

        [self.qyParm_voiceImageView setCurrentAnimatedImageIndex:0];
        [self.qyParm_voiceImageView stopAnimating];
    }
    
   
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    self.background.frame = self.bounds;
    
    CGFloat statusImageX = kScaleWidth(17);
    CGFloat statusImageW = kScaleWidth(22);
    CGFloat statusImageH = kScaleWidth(22);
    CGFloat statusImageY = (self.height - statusImageH) * 0.5;
    self.qyParm_statusImage.frame = CGRectMake(statusImageX, statusImageY, statusImageW, statusImageH);
    
    
    CGFloat voiceImageViewW = kScaleWidth(48);
    CGFloat voiceImageViewH = kScaleWidth(20);
    CGFloat voiceImageViewX = (self.width - voiceImageViewW) * 0.5;
    CGFloat voiceImageViewY = (self.height - voiceImageViewH) * 0.5;
    self.qyParm_voiceImageView.frame = CGRectMake(voiceImageViewX, voiceImageViewY, voiceImageViewW, voiceImageViewH);
    
    CGFloat voiceLabelY = 0;
    CGFloat voiceLabelW = kScaleWidth(60);
    CGFloat voiceLabelX = self.width - voiceLabelW - statusImageX;
    CGFloat voiceLabelH = self.height - voiceLabelY * 2;
    self.qyParm_voiceLabel.frame = CGRectMake(voiceLabelX, voiceLabelY, voiceLabelW, voiceLabelH);
    
}

@end
