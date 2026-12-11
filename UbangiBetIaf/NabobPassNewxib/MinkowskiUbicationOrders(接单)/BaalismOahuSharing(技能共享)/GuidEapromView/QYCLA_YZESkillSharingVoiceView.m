
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_YZEUIKit.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_YZESkillSharingVoiceView ()
@property (nonatomic, strong) UIButton *qyParm_voiceStatusImageView;
@property (nonatomic, strong) YYAnimatedImageView *qyParm_voiceImageView;
@property (nonatomic, strong) UILabel *qyParm_voiceLabel;
@property (nonatomic, copy) NSString *qyParm_voiceUrl;


@property(nonatomic, strong) YYFrameImage *voiceImg1;
@property(nonatomic, strong) YYFrameImage *voiceImg2;

@property(nonatomic, strong) UIImage *bgimage1;
@property(nonatomic, strong) UIImage *bgimage2;
@end

@implementation QYCLA_YZESkillSharingVoiceView


- (instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (instancetype)initWithFrame2:(CGRect)frame byLeftSpace:(CGFloat)leftSpace{
    if (self = [super initWithFrame:frame]) {
        [self sweet_setUpView2:leftSpace];
    }
    return self;
}

- (instancetype)initWithFrame3:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self sweet_setUpView3];
    }
    return self;
}

- (instancetype)initWithFrame4:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        QYCLA_GradientView * view = [[QYCLA_GradientView alloc] init];
        view.qyParm_gradientType = YZEGradientTypeLeftToRight;
        view.qyParm_gradientColorArrays = @[kColor(0x1DE6FA),kColor(0xA7FA92)];
        [self addSubview:view];
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.offset(0);
        }];
        [self sweet_setUpView4];
    }
    return self;
}

- (instancetype)initWithFrame5:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        
        UIView *bg = [[UIView alloc]init];
        bg.tag = 99888;
        [self addSubview:bg];
        [bg whc_AutoSize:0 top:0 right:0 bottom:0];
        bg.layer.cornerRadius = frame.size.height/2;
//        bg.whc_Center(0, 0);
        bg.backgroundColor = kRGBColor(0xdadada, 0.6);
        [self sweet_setUpView5];
    }
    return self;
}

- (void)changeBG:(BOOL)isXdlm {
    UIImageView *img = [self viewWithTag:99888];
    if (isXdlm) {
        img.image = self.bgimage2;
    }else{
        img.image = self.bgimage1;
    }
}


- (void)qyFunc_setViewDataWithVoiceUrl:(NSString *)qyParm_voiceUrl voiceDuration:(NSString *)voiceDuration isPlaying:(BOOL)isPlaying {
    
    if (qyParm_voiceUrl.isNotBlank) {
        self.hidden = NO;
        self.qyParm_voiceUrl = qyParm_voiceUrl;
        if (qyParm_voiceUrl.isNotBlank && voiceDuration.isNotBlank) {
            self.qyParm_voiceLabel.text = [NSString stringWithFormat:@"%@″",voiceDuration];
        }
        self.qyParm_voiceStatusImageView.selected = isPlaying;
        if (isPlaying == YES) {
            [self.qyParm_voiceImageView startAnimating];
        } else {
            [self.qyParm_voiceImageView setCurrentAnimatedImageIndex:0];
            [self.qyParm_voiceImageView stopAnimating];
        }
        
        if ([qyParm_voiceUrl isEqualToString:kHMD("stop")]) {


            self.qyParm_voiceStatusImageView.hidden = false;
            self.qyParm_voiceImageView.hidden = true;
            self.qyParm_voiceLabel.text = @"点击录音";
            self.qyParm_voiceLabel.whc_RightSpace(kScaleWidth(12));
            self.qyParm_voiceLabel.font = kGlobelRegularFont(12);
            

        }else{
            self.qyParm_voiceImageView.hidden = false;
            [self viewWithTag:888].hidden = true;
            self.qyParm_voiceStatusImageView.hidden = false;
        }
    } else {
        self.hidden = YES;
        [self.qyParm_voiceImageView setCurrentAnimatedImageIndex:0];
        [self.qyParm_voiceImageView stopAnimating];
        self.qyParm_voiceStatusImageView.selected = false;

    }
}

    
- (void)qyFunc_playVoice {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
       return;
    }
   
    if (self.qyParm_playHandler) {
        self.qyParm_playHandler();
    }
    if ([self.qyParm_voiceUrl isEqualToString:kHMD("stop")]) {
        return;
    }
   
    if ([QYCLA_CZHAudioPlayer shareInstance].isPlaying == YES) {
        [self qyFunc_pause];
    } else {
       
        [self qyFunc_showVoicePlayingStatus:YES];
        dispatch_async(dispatch_get_global_queue(0, 0), ^{
           kWeakObj(self);
           [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:self.qyParm_voiceUrl qyParm_finishPlayingHandler:^{
               kStrongObj(self);
               [self qyFunc_pause];
           }];
       });
   }
}
    

- (void)qyFunc_pause {
    [self qyFunc_showVoicePlayingStatus:NO];
    [QYCLA_CZHAvRelationTool czh_stopAudio];
}

- (void)qyFunc_pauseVoice {
    [self qyFunc_pause];
}


- (void)qyFunc_showVoicePlayingStatus:(BOOL)isPlaying {
    self.isPlaying = isPlaying;
    self.qyParm_voiceStatusImageView.selected = isPlaying;

    if (isPlaying == YES) {
        [self.qyParm_voiceImageView startAnimating];
    } else {
        [self.qyParm_voiceImageView setCurrentAnimatedImageIndex:0];
        [self.qyParm_voiceImageView stopAnimating];
    }
}

- (void)sweet_setUpView5 {
    
    [self initVoice];
    self.qyParm_voiceLabel.textColor = kWhiteColor;
    self.qyParm_voiceLabel.font = kGlobelRegularFont(14);
    [self addSubview:self.qyParm_voiceLabel];

    self.qyParm_voiceStatusImageView.whc_Size(kScaleWidth(14), kScaleWidth(14)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(6));
    
    self.qyParm_voiceImageView.whc_Center(-3, 0).whc_Width(kScaleWidth(19)).whc_Height(kScaleWidth(11));
    self.qyParm_voiceLabel.whc_CenterY(0).whc_RightSpace(kScaleWidth(6)).whc_LeftSpaceToView(2, self.qyParm_voiceImageView);

    
    
    self.qyParm_voiceLabel.text = [NSString stringWithFormat:@"%@″",@"0"];

}


- (void)sweet_setUpView4 {
    
   
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_playVoice)]];

    UIButton *but = [UIButton new];
    [but setImage:kIMAGEMake(@"bft_bf") forState:UIControlStateNormal];

    [but setImage:kIMAGEMake(@"bft_bf") forState:UIControlStateSelected];


    but.userInteractionEnabled = false;
    self.qyParm_voiceStatusImageView = but;
    [self addSubview:but];
    
    UIImage *image = [[YYFrameImage alloc] initWithImagePaths:[[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_timeLineAudioAnimatedArrayBySkill oneFrameDuration:0.04 loopCount:10000];
    self.qyParm_voiceImageView.image = image;
    
//    [self.qyParm_voiceImageView setImage:[YYImage imageNamed:kHMD("mx_iSpt.gif")]];
    [self addSubview:self.qyParm_voiceImageView];
        

    self.qyParm_voiceLabel.font = kGlobelSemiboldFont(14);
    self.qyParm_voiceLabel.textColor = kWhiteColor;
    [self addSubview:self.qyParm_voiceLabel];


    but.whc_Size(kScaleWidth(24), kScaleWidth(24)).whc_LeftSpace(kScaleWidth(5)).whc_CenterY(0);
    self.qyParm_voiceImageView.whc_CenterX(0).whc_CenterY(0).whc_Size(kScaleWidth(32), kScaleWidth(10));

    self.qyParm_voiceLabel.whc_CenterY(0).whc_RightSpace(kScaleWidth(7));

    kCornerViewBorderRadius(self, kScaleWidth(16), 0, UIColor.clearColor);
}


- (void)sweet_setUpView3 {
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_playVoice)]];

    UIButton *but = [UIButton new];
    [but setImage:kIMAGEMake(kHMD("homepage_icon_play")) forState:UIControlStateNormal];

    [but setImage:kIMAGEMake(kHMD("homepage_icon_stop")) forState:UIControlStateSelected];

    but.userInteractionEnabled = false;
    self.qyParm_voiceStatusImageView = but;
    [self addSubview:but];

    
    UIImage *image = [[YYFrameImage alloc] initWithImagePaths:[[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_timeLineAudioAnimatedArrayBySkill oneFrameDuration:0.04 loopCount:10000];
    self.qyParm_voiceImageView.image = image;
    [self addSubview:self.qyParm_voiceImageView];
        
    UILabel *img = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    img.text = @"录音";
    [self addSubview:img];
    img.tag = 888;
    img.hidden = true;
    img.whc_SizeEqualView(self.qyParm_voiceImageView).whc_CenterToView(CGPointZero, self.qyParm_voiceImageView);
    
    self.qyParm_voiceLabel.font = kGlobelMediumFont(12);
    self.qyParm_voiceLabel.textColor = kWhiteColor;
    [self addSubview:self.qyParm_voiceLabel];



    but.whc_Size(kScaleWidth(24), kScaleWidth(24)).whc_LeftSpace(kScaleWidth(2)).whc_CenterY(0);
    self.qyParm_voiceImageView.whc_CenterX(0).whc_CenterY(0).whc_Size(kScaleWidth(20), kScaleWidth(12));

    self.qyParm_voiceLabel.whc_CenterY(0).whc_RightSpace(kScaleWidth(3));

    kCornerViewBorderRadius(self, kScaleWidth(16), 0, UIColor.clearColor);
}




- (void)sweet_setUpView2:(CGFloat)leftSpace {
    [self initVoice];
    self.qyParm_voiceLabel.font = kGlobelMediumFont(10);
    [self addSubview:self.qyParm_voiceLabel];


    self.qyParm_voiceStatusImageView.frame = CGRectZero;
    
    self.qyParm_voiceImageView.whc_LeftSpace(leftSpace).whc_CenterY(0);
    self.qyParm_voiceLabel.whc_LeftSpaceToView(kScaleWidth(5), self.qyParm_voiceImageView).whc_CenterY(0);
    
    kCornerViewBorderRadius(self, kScaleWidth(16), 0, UIColor.clearColor);

}

- (void)initVoice {
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_playVoice)]];
    
    UIButton *but = [UIButton new];
    [but setBackgroundImage:kIMAGEMake(kHMD("skill_detail_voice_play")) forState:UIControlStateNormal];

    [but setBackgroundImage:kIMAGEMake(kHMD("skill_detail_voice_stop")) forState:UIControlStateSelected];

    but.userInteractionEnabled = false;
    self.qyParm_voiceStatusImageView = but;
    [self addSubview:but];

    
    UIImage *image = [[YYFrameImage alloc] initWithImagePaths:[[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_timeLineAudioAnimatedArrayBySkill oneFrameDuration:0.04 loopCount:10000];
    self.qyParm_voiceImageView.image = image;
    [self addSubview:self.qyParm_voiceImageView];

}


- (void)qyFunc_setStyle:(BOOL)isMale{
    if (isMale) {
        self.qyParm_voiceImageView.image = self.voiceImg2;
    }else{
        self.qyParm_voiceImageView.image = self.voiceImg1;
    }
}

- (void)qyFunc_setUpView {
    

    
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_playVoice)]];
    
    UIButton *but = [UIButton new];
    [but setImage:kIMAGEMake(kHMD("skill_detail_voice_play")) forState:UIControlStateNormal];

    [but setImage:kIMAGEMake(kHMD("skill_detail_voice_stop")) forState:UIControlStateSelected];

    but.userInteractionEnabled = false;
    self.qyParm_voiceStatusImageView = but;
    [self addSubview:but];
    

        
    UIImage *image = [[YYFrameImage alloc] initWithImagePaths:[[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_timeLineAudioAnimatedArrayBySkill oneFrameDuration:0.04 loopCount:10000];
    self.qyParm_voiceImageView.image = image;
    [self addSubview:self.qyParm_voiceImageView];
        
    self.qyParm_voiceLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_voiceLabel.textColor = kWhiteColor;
    self.qyParm_voiceLabel.font = kGlobelRegularFont(10);
    [self addSubview:self.qyParm_voiceLabel];

    
    
    UILabel *img = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    img.text = @"录音";
    [self addSubview:img];
    img.tag = 888;
    img.hidden = true;
    img.whc_Center(0, 0);

    
    CGFloat wi = self.width/4;
    self.qyParm_voiceStatusImageView.whc_Size(kScaleWidth(12), kScaleWidth(12)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(2));
    
    self.qyParm_voiceImageView.whc_Center(0, 0).whc_Width(kScaleWidth(19)).whc_Height(kScaleWidth(11));
    self.qyParm_voiceLabel.whc_CenterY(0).whc_RightSpace(kScaleWidth(2)).whc_LeftSpaceToView(2, self.qyParm_voiceImageView);

    self.layer.cornerRadius = self.height/2;

    kCornerViewBorderRadius(self, self.height/2, 0, UIColor.clearColor);
    if (self.height == kScaleWidth(16)) {
        [self.qyParm_voiceLabel setFont:kGlobelRegularFont(8)];
    }

}


- (YYAnimatedImageView *)qyParm_voiceImageView{
    if (!_qyParm_voiceImageView) {
        YYAnimatedImageView *qyParm_voiceImageView = [[YYAnimatedImageView alloc] init];
        qyParm_voiceImageView.contentMode = UIViewContentModeScaleAspectFit;
        qyParm_voiceImageView.autoPlayAnimatedImage = NO;
        _qyParm_voiceImageView = qyParm_voiceImageView;
    }
    return _qyParm_voiceImageView;
}


- (UILabel *)qyParm_voiceLabel{
    if (!_qyParm_voiceLabel) {
        UILabel *qyParm_voiceLabel = [[UILabel alloc] init];
        qyParm_voiceLabel.textAlignment = NSTextAlignmentRight;
        _qyParm_voiceLabel = qyParm_voiceLabel;
    }
    return _qyParm_voiceLabel;
}


- (YYFrameImage *)voiceImg1{
    if (!_voiceImg1) {
        NSArray *imgArr = @[kHMD("skill_voice3"),kHMD("skill_voice1"),kHMD("skill_voice2"),kHMD("skill_voice3")];

        NSMutableArray *arr = [NSMutableArray array];
        for (NSString *str in imgArr) {
            NSData *imageData = UIImagePNGRepresentation(kIMAGEMake(str));
            [arr addObject:imageData];
        }
        UIImage *image = [[YYFrameImage alloc] initWithImageDataArray:arr oneFrameDuration:0.3 loopCount:10000];
        _voiceImg1 = image;
    }
    return _voiceImg1;
}

- (YYFrameImage *)voiceImg2{
    if (!_voiceImg2) {
        NSArray *imgArr = @[kHMD("skill_voice33"),kHMD("skill_voice22"),kHMD("skill_voice11")];

        NSMutableArray *arr = [NSMutableArray array];
        for (NSString *str in imgArr) {
            NSData *imageData = UIImagePNGRepresentation(kIMAGEMake(str));
            [arr addObject:imageData];
        }
        UIImage *image = [[YYFrameImage alloc] initWithImageDataArray:arr oneFrameDuration:0.3 loopCount:10000];
        _voiceImg2 = image;
    }
    return _voiceImg2;
}


- (UIImage *)bgimage1{
    if (!_bgimage1) {
        _bgimage1 = [UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
            graColor.fromColor = kColor(0x766BFF);
            graColor.toColor = kColor(0xD86AFF);
            graColor.type = QQGradualChangeTypeLeftToRight;
        } size:self.size cornerRadius:QQRadiusMakeSame(self.height/2)];
    }
    return _bgimage1;
}

- (UIImage *)bgimage2{
    if (!_bgimage2) {
        _bgimage2 = [UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
            graColor.fromColor = kColor(0xFD7AA2);
            graColor.toColor = kColor(0xFF6D99);
            graColor.type = QQGradualChangeTypeLeftToRight;
        } size:self.size cornerRadius:QQRadiusMakeSame(self.height/2)];
    }
    return _bgimage2;
}


@end
