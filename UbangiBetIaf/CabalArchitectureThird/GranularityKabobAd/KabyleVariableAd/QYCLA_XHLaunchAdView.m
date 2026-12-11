//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import "QYCLA_XHLaunchAdView.h"
#import "QYCLA_XHLaunchAdConst.h"
#import "QYCLA_XHLaunchImageView.h"

static NSString *const VideoPlayStatus = @"status";

@interface XHLaunchAdImageView ()

@end

@implementation XHLaunchAdImageView

- (id)init{
    self = [super init];
    if (self) {
        self.userInteractionEnabled = YES;
        self.frame = [UIScreen mainScreen].bounds;
        self.layer.masksToBounds = YES;
        UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tap:)];
        [self addGestureRecognizer:tapGesture];
    }
    return self;
}

-(void)tap:(UIGestureRecognizer *)gestureRecognizer{
    CGPoint point = [gestureRecognizer locationInView:self];
    if(self.qyParm_click) self.qyParm_click(point);
}

@end

@interface XHLaunchAdVideoView ()<UIGestureRecognizerDelegate>
@property (nonatomic, strong) AVPlayerItem *qyParm_playerItem;
@end

@implementation XHLaunchAdVideoView

-(void)dealloc{
    [self.qyParm_playerItem removeObserver:self forKeyPath:VideoPlayStatus];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init{
    self = [super init];
    if (self) {
        self.userInteractionEnabled = YES;
        self.backgroundColor = [UIColor clearColor];
        self.frame = [UIScreen mainScreen].bounds;
        [self addSubview:self.qyParm_videoPlayer.view];
        UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tap:)];
        tapGesture.delegate = self;
        [self addGestureRecognizer:tapGesture];
    }
    return self;
}

-(void)tap:(UIGestureRecognizer *)gestureRecognizer{
    CGPoint point = [gestureRecognizer locationInView:self];
    if(self.qyParm_click) self.qyParm_click(point);
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer{
    return YES;
}

-(void)stopVideoPlayer{
    if(_qyParm_videoPlayer==nil) return;
    [_qyParm_videoPlayer.player pause];
    [_qyParm_videoPlayer.view removeFromSuperview];
    _qyParm_videoPlayer = nil;
    
    


    [[AVAudioSession sharedInstance] setActive:NO withOptions:AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation error:nil];
}

- (void)runLoopTheMovie:(NSNotification *)notification{
    if(!_qyParm_videoCycleOnce){
        [(AVPlayerItem *)[notification object] seekToTime:kCMTimeZero];
        [_qyParm_videoPlayer.player play];
    }
}

-(void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary<NSKeyValueChangeKey,id> *)change context:(void *)context {
    if([keyPath isEqualToString:VideoPlayStatus]){
        NSInteger newStatus = ((NSNumber *)change[kHMD("new")]).integerValue;

        if (newStatus == AVPlayerItemStatusFailed) {
            [[NSNotificationCenter defaultCenter] postNotificationName:XHLaunchAdVideoPlayFailedNotification object:nil userInfo:@{kHMD("videoNameOrURLString"):_qyParm_contentURL.absoluteString}];

        }
    }
}

-(AVPlayerViewController *)qyParm_videoPlayer{
    if(_qyParm_videoPlayer==nil){
        _qyParm_videoPlayer = [[AVPlayerViewController alloc] init];
        _qyParm_videoPlayer.showsPlaybackControls = NO;
        _qyParm_videoPlayer.videoGravity = AVLayerVideoGravityResizeAspectFill;
        _qyParm_videoPlayer.view.frame = [UIScreen mainScreen].bounds;
        _qyParm_videoPlayer.view.backgroundColor = [UIColor clearColor];
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(runLoopTheMovie:) name:AVPlayerItemDidPlayToEndTimeNotification object:nil];
        
        


        [[AVAudioSession sharedInstance] setCategory:AVAudioSessionCategoryPlayback error:nil];
        [[AVAudioSession sharedInstance] setActive:YES error:nil];
    }
    return _qyParm_videoPlayer;
}

-(void)setFrame:(CGRect)frame{
    [super setFrame:frame];
    _qyParm_videoPlayer.view.frame = self.frame;
}

- (void)setQyParm_contentURL:(NSURL *)qyParm_contentURL {
    _qyParm_contentURL = qyParm_contentURL;
    AVAsset *movieAsset = [AVURLAsset URLAssetWithURL:qyParm_contentURL options:nil];
    self.qyParm_playerItem = [AVPlayerItem playerItemWithAsset:movieAsset];
    _qyParm_videoPlayer.player = [AVPlayer playerWithPlayerItem:self.qyParm_playerItem];
    [self.qyParm_playerItem addObserver:self forKeyPath:VideoPlayStatus options:NSKeyValueObservingOptionNew context:nil];
}
-(void)setVideoGravity:(AVLayerVideoGravity)videoGravity{
    _videoGravity = videoGravity;
    _qyParm_videoPlayer.videoGravity = videoGravity;
}
-(void)setMuted:(BOOL)muted{
    _muted = muted;
    _qyParm_videoPlayer.player.muted = muted;
}
-(void)setQyParm_videoScalingMode:(MPMovieScalingMode)qyParm_videoScalingMode{
    _qyParm_videoScalingMode = qyParm_videoScalingMode;
    switch (_qyParm_videoScalingMode) {
        case MPMovieScalingModeNone:{
            _qyParm_videoPlayer.videoGravity = AVLayerVideoGravityResizeAspect;
        }
            break;
        case MPMovieScalingModeAspectFit:{
            _qyParm_videoPlayer.videoGravity = AVLayerVideoGravityResizeAspect;
        }
            break;
        case MPMovieScalingModeAspectFill:{
            _qyParm_videoPlayer.videoGravity = AVLayerVideoGravityResizeAspectFill;
        }
            break;
        case MPMovieScalingModeFill:{
            _qyParm_videoPlayer.videoGravity = AVLayerVideoGravityResize;
        }
            break;
        default:
            break;
    }
}

@end

