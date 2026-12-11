
#import "QYCLA_BubbleVoiceView.h"
#import "QYCLA_BubbleView.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_YZEUIKit.h"

@interface QYCLA_BubbleVoiceView ()
@property (nonatomic, weak) QYCLA_BubbleView *qyParm_bubbleView;
@property (nonatomic, weak) UIImageView *qyParm_voiceStatusImageView;
@property (nonatomic, weak) YYAnimatedImageView *qyParm_voiceImageView;
@property (nonatomic, weak) UILabel *qyParm_voiceLabel;
@property (nonatomic, copy) NSString *qyParm_voiceUrl;
@end

@implementation QYCLA_BubbleVoiceView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_BubbleView *qyParm_bubbleView = [[QYCLA_BubbleView alloc] init];
    [qyParm_bubbleView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_playVoice)]];
    [self addSubview:qyParm_bubbleView];
    [[qyParm_bubbleView viewWithTag:999]removeFromSuperview];
    self.qyParm_bubbleView = qyParm_bubbleView;
    
    UIImageView *qyParm_voiceStatusImageView = [[UIImageView alloc] init];
        qyParm_voiceStatusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_detail_voice_play")];

        [qyParm_bubbleView addSubview:qyParm_voiceStatusImageView];
        self.qyParm_voiceStatusImageView = qyParm_voiceStatusImageView;
        
        YYAnimatedImageView *qyParm_voiceImageView = [[YYAnimatedImageView alloc] init];
        qyParm_voiceImageView.contentMode = UIViewContentModeScaleAspectFit;
        qyParm_voiceImageView.autoPlayAnimatedImage = NO;

        
        UIImage *image = [[YYFrameImage alloc] initWithImagePaths:[[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_timeLineAudioAnimatedArray oneFrameDuration:0.04 loopCount:10000];
        qyParm_voiceImageView.image = image;
        [qyParm_bubbleView addSubview:qyParm_voiceImageView];
        self.qyParm_voiceImageView = qyParm_voiceImageView;
        
        UILabel *qyParm_voiceLabel = [[UILabel alloc] init];
    qyParm_voiceLabel.textAlignment = NSTextAlignmentRight;
        qyParm_voiceLabel.textColor = kColor(0xffffff);
        qyParm_voiceLabel.font = kGlobelRegularFont(14);
        [qyParm_bubbleView addSubview:qyParm_voiceLabel];
        self.qyParm_voiceLabel = qyParm_voiceLabel;
}

- (void)qyFunc_setViewDataWithVoiceUrl:(NSString *)qyParm_voiceUrl voiceDuration:(NSString *)voiceDuration bubbleUrl:(NSString *)bubbleUrl qyParm_gifModel:(QYCLA_BubbleGifModel *)qyParm_gifModel isPlaying:(BOOL)isPlaying {
    
    if (qyParm_voiceUrl.isNotBlank) {
       self.hidden = NO;
        [self qyFunc_setViewDataWithVoiceUrl:qyParm_voiceUrl voiceDuration:voiceDuration bubbleUrl:bubbleUrl  qyParm_gifModel:qyParm_gifModel];
        
        if (isPlaying == YES) {
            
            [self.qyParm_voiceImageView startAnimating];
            self.qyParm_voiceStatusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_detail_voice_stop")];

        } else {
            [self.qyParm_voiceImageView setCurrentAnimatedImageIndex:0];
            [self.qyParm_voiceImageView stopAnimating];
            self.qyParm_voiceStatusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_detail_voice_play")];

        }
        
    } else {
        self.hidden = YES;
        [self.qyParm_voiceImageView setCurrentAnimatedImageIndex:0];
        [self.qyParm_voiceImageView stopAnimating];
        self.qyParm_voiceStatusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_detail_voice_play")];

        
    }
    
}


- (void)qyFunc_setViewDataWithVoiceUrl:(NSString *)qyParm_voiceUrl voiceDuration:(NSString *)voiceDuration bubbleUrl:(NSString *)bubbleUrl qyParm_gifModel:(QYCLA_BubbleGifModel *)qyParm_gifModel {
    self.qyParm_voiceUrl = qyParm_voiceUrl;
    
    if (qyParm_voiceUrl.isNotBlank && voiceDuration.isNotBlank) {
     
        self.qyParm_voiceLabel.text = [NSString stringWithFormat:@"%@″",voiceDuration];
        

        [self.qyParm_bubbleView qyFunc_setViewDataWithBubbleId:@"" bubbleLocalImage:kHMD("default_bubble_voice") bubbleUrl:bubbleUrl qyParm_gifModel:qyParm_gifModel];




        
    
    }
  
}
    
- (void)qyFunc_playVoice {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
       return;
   }
   
    if (self.qyParm_playHandler) {
        self.qyParm_playHandler();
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
    
    if (isPlaying == YES) {
        self.qyParm_voiceStatusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_detail_voice_stop")];

        
        [self.qyParm_voiceImageView startAnimating];
        
    } else {
        self.qyParm_voiceStatusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_detail_voice_play")];

        
        [self.qyParm_voiceImageView setCurrentAnimatedImageIndex:0];
        [self.qyParm_voiceImageView stopAnimating];
        
    }
    
}






- (void)layoutSubviews {
    [super layoutSubviews];
    
   self.qyParm_bubbleView.frame = self.bounds;
    

   CGFloat statusImageViewW = kScaleWidth(22);
   CGFloat statusImageViewH = kScaleWidth(22);
   CGFloat statusImageViewX = kScaleWidth(17) + kScaleWidth(10);
   CGFloat statusImageViewY = (self.qyParm_bubbleView.height - statusImageViewH) * 0.5;
   self.qyParm_voiceStatusImageView.frame = CGRectMake(statusImageViewX, statusImageViewY, statusImageViewW, statusImageViewH);

   CGFloat voiceImageViewW = kScaleWidth(48);
   CGFloat voiceImageViewX = (self.qyParm_bubbleView.width - voiceImageViewW) * 0.5;
   CGFloat voiceImageViewH = kScaleWidth(20);
   CGFloat voiceImageViewY = (self.qyParm_bubbleView.height - voiceImageViewH) * 0.5;
   self.qyParm_voiceImageView.frame = CGRectMake(voiceImageViewX, voiceImageViewY, voiceImageViewW, voiceImageViewH);
   
   
   CGFloat voiceLabelY = 0;
   CGFloat voiceLabelW = kScaleWidth(60);
   CGFloat voiceLabelX = self.qyParm_bubbleView.width - voiceLabelW - kScaleWidth(15) - kScaleWidth(10);
   CGFloat voiceLabelH = self.qyParm_bubbleView.height;
   self.qyParm_voiceLabel.frame = CGRectMake(voiceLabelX, voiceLabelY, voiceLabelW, voiceLabelH);
    
}

@end
