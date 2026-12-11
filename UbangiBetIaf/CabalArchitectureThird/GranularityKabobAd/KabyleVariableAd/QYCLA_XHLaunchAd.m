//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import "QYCLA_XHLaunchAd.h"
#import "QYCLA_XHLaunchAdView.h"
#import "XHLaunchAdImageView+QYCLA_XHLaunchAdCache.h"
#import "QYCLA_XHLaunchAdDownloader.h"
#import "QYCLA_XHLaunchAdCache.h"
#import "QYCLA_FLAnimatedImage.h"
#import "QYCLA_XHLaunchAdController.h"

typedef NS_ENUM(NSInteger, XHLaunchAdType) {
    XHLaunchAdTypeImage,
    XHLaunchAdTypeVideo
};

static NSInteger defaultWaitDataDuration = 3;
static  SourceType _sourceType = SourceTypeLaunchScreen;
@interface QYCLA_XHLaunchAd()

@property(nonatomic,assign)XHLaunchAdType qyParm_launchAdType;
@property(nonatomic,assign)NSInteger qyParm_waitDataDuration;
@property(nonatomic,strong)XHLaunchImageAdConfiguration * imageAdConfiguration;
@property(nonatomic,strong)XHLaunchVideoAdConfiguration * qyParm_videoAdConfiguration;
@property(nonatomic,strong)QYCLA_XHLaunchAdButton * qyParm_skipButton;
@property(nonatomic,strong)XHLaunchAdVideoView * qyParm_adVideoView;
@property(nonatomic,strong)UIWindow * window;
@property(nonatomic,copy)dispatch_source_t qyParm_waitDataTimer;
@property(nonatomic,copy)dispatch_source_t qyParm_skipTimer;
@property (nonatomic, assign) BOOL qyParm_detailPageShowing;
@property(nonatomic,assign) CGPoint qyParm_clickPoint;
@end

@implementation QYCLA_XHLaunchAd
+(void)setLaunchSourceType:(SourceType)sourceType{
    _sourceType = sourceType;
}
+(void)setQyParm_waitDataDuration:(NSInteger )qyParm_waitDataDuration{
    QYCLA_XHLaunchAd *launchAd = [QYCLA_XHLaunchAd shareLaunchAd];
    launchAd.qyParm_waitDataDuration = qyParm_waitDataDuration;
}
+(QYCLA_XHLaunchAd *)imageAdWithImageAdConfiguration:(XHLaunchImageAdConfiguration *)imageAdconfiguration{
    return [QYCLA_XHLaunchAd imageAdWithImageAdConfiguration:imageAdconfiguration delegate:nil];
}

+(QYCLA_XHLaunchAd *)imageAdWithImageAdConfiguration:(XHLaunchImageAdConfiguration *)imageAdconfiguration delegate:(id)delegate{
    QYCLA_XHLaunchAd *launchAd = [QYCLA_XHLaunchAd shareLaunchAd];
    if(delegate) launchAd.delegate = delegate;
    launchAd.imageAdConfiguration = imageAdconfiguration;
    return launchAd;
}

+(QYCLA_XHLaunchAd *)videoAdWithVideoAdConfiguration:(XHLaunchVideoAdConfiguration *)videoAdconfiguration{
    return [QYCLA_XHLaunchAd videoAdWithVideoAdConfiguration:videoAdconfiguration delegate:nil];
}

+(QYCLA_XHLaunchAd *)videoAdWithVideoAdConfiguration:(XHLaunchVideoAdConfiguration *)videoAdconfiguration delegate:(nullable id)delegate{
    QYCLA_XHLaunchAd *launchAd = [QYCLA_XHLaunchAd shareLaunchAd];
    if(delegate) launchAd.delegate = delegate;
    launchAd.qyParm_videoAdConfiguration = videoAdconfiguration;
    return launchAd;
}

+(void)downLoadImageAndCacheWithURLArray:(NSArray <NSURL *> * )urlArray{
    [self downLoadImageAndCacheWithURLArray:urlArray completed:nil];
}

+ (void)downLoadImageAndCacheWithURLArray:(NSArray <NSURL *> * )urlArray completed:(nullable XHLaunchAdBatchDownLoadAndCacheCompletedBlock)qyParm_completedBlock{
    if(urlArray.count==0) return;
    [[QYCLA_XHLaunchAdDownloader sharedDownloader] downLoadImageAndCacheWithURLArray:urlArray completed:qyParm_completedBlock];
}

+(void)downLoadVideoAndCacheWithURLArray:(NSArray <NSURL *> * )urlArray{
    [self downLoadVideoAndCacheWithURLArray:urlArray completed:nil];
}

+(void)downLoadVideoAndCacheWithURLArray:(NSArray <NSURL *> * )urlArray completed:(nullable XHLaunchAdBatchDownLoadAndCacheCompletedBlock)qyParm_completedBlock{
    if(urlArray.count==0) return;
    [[QYCLA_XHLaunchAdDownloader sharedDownloader] downLoadVideoAndCacheWithURLArray:urlArray completed:qyParm_completedBlock];
}
+(void)removeAndAnimated:(BOOL)animated{
    [[QYCLA_XHLaunchAd shareLaunchAd] removeAndAnimated:animated];
}

+(BOOL)checkImageInCacheWithURL:(NSURL *)url{
    return [QYCLA_XHLaunchAdCache checkImageInCacheWithURL:url];
}

+(BOOL)checkVideoInCacheWithURL:(NSURL *)url{
    return [QYCLA_XHLaunchAdCache checkVideoInCacheWithURL:url];
}
+(void)clearDiskCache{
    [QYCLA_XHLaunchAdCache clearDiskCache];
}

+(void)clearDiskCacheWithImageUrlArray:(NSArray<NSURL *> *)imageUrlArray{
    [QYCLA_XHLaunchAdCache clearDiskCacheWithImageUrlArray:imageUrlArray];
}

+(void)clearDiskCacheExceptImageUrlArray:(NSArray<NSURL *> *)exceptImageUrlArray{
    [QYCLA_XHLaunchAdCache clearDiskCacheExceptImageUrlArray:exceptImageUrlArray];
}

+(void)clearDiskCacheWithVideoUrlArray:(NSArray<NSURL *> *)videoUrlArray{
    [QYCLA_XHLaunchAdCache clearDiskCacheWithVideoUrlArray:videoUrlArray];
}

+(void)clearDiskCacheExceptVideoUrlArray:(NSArray<NSURL *> *)exceptVideoUrlArray{
    [QYCLA_XHLaunchAdCache clearDiskCacheExceptVideoUrlArray:exceptVideoUrlArray];
}

+(float)diskCacheSize{
    return [QYCLA_XHLaunchAdCache diskCacheSize];
}

+(NSString *)xhLaunchAdCachePath{
    return [QYCLA_XHLaunchAdCache xhLaunchAdCachePath];
}

+(NSString *)cacheImageURLString{
    return [QYCLA_XHLaunchAdCache getCacheImageUrl];
}

+(NSString *)cacheVideoURLString{
    return [QYCLA_XHLaunchAdCache getCacheVideoUrl];
}




+(void)skipAction{
    [[QYCLA_XHLaunchAd shareLaunchAd] removeAndAnimated:YES];
}



+(void)setLaunchImagesSource:(LaunchImagesSource)launchImagesSource{
    switch (launchImagesSource) {
        case LaunchImagesSourceLaunchImage:
            _sourceType = SourceTypeLaunchImage;
            break;
        case LaunchImagesSourceLaunchScreen:
            _sourceType = SourceTypeLaunchScreen;
            break;
        default:
            break;
    }
}

+(QYCLA_XHLaunchAd *)shareLaunchAd{
    static QYCLA_XHLaunchAd *instance = nil;
    static dispatch_once_t oneToken;
    dispatch_once(&oneToken,^{
        instance = [[QYCLA_XHLaunchAd alloc] init];
    });
    return instance;
}

- (instancetype)init{
    self = [super init];
    if (self) {
        XHWeakSelf
        [self setupLaunchAd];
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationWillEnterForegroundNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull note) {
            [self setupLaunchAdEnterForeground];
        }];
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull note) {
            [self removeOnly];
        }];
        [[NSNotificationCenter defaultCenter] addObserverForName:XHLaunchAdDetailPageWillShowNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull note) {
            weakSelf.qyParm_detailPageShowing = YES;
        }];
        [[NSNotificationCenter defaultCenter] addObserverForName:XHLaunchAdDetailPageShowFinishNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull note) {
            weakSelf.qyParm_detailPageShowing = NO;
        }];
    }
    return self;
}

-(void)setupLaunchAdEnterForeground{
    switch (_qyParm_launchAdType) {
        case XHLaunchAdTypeImage:{
            if(!_imageAdConfiguration.showEnterForeground || _qyParm_detailPageShowing) return;
            [self setupLaunchAd];
            [self setupImageAdForConfiguration:_imageAdConfiguration];
        }
            break;
        case XHLaunchAdTypeVideo:{
            if(!_qyParm_videoAdConfiguration.showEnterForeground || _qyParm_detailPageShowing) return;
            [self setupLaunchAd];
            [self setupVideoAdForConfiguration:_qyParm_videoAdConfiguration];
        }
            break;
        default:
            break;
    }
}

-(void)setupLaunchAd{
    UIWindow *window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    window.rootViewController = [QYCLA_XHLaunchAdController new];
    window.rootViewController.view.backgroundColor = [UIColor clearColor];
    window.rootViewController.view.userInteractionEnabled = NO;
    window.windowLevel = UIWindowLevelStatusBar + 1;
    window.hidden = NO;
    window.alpha = 1;
    _window = window;
    


    [_window addSubview:[[QYCLA_XHLaunchImageView alloc] initWithSourceType:_sourceType]];
}




-(void)setupImageAdForConfiguration:(XHLaunchImageAdConfiguration *)configuration{
    if(_window == nil) return;
    [self removeSubViewsExceptLaunchAdImageView];
    XHLaunchAdImageView *adImageView = [[XHLaunchAdImageView alloc] init];
    [_window addSubview:adImageView];
    


    if(configuration.frame.size.width>0 && configuration.frame.size.height>0) adImageView.frame = configuration.frame;
    if(configuration.contentMode) adImageView.contentMode = configuration.contentMode;
    


    if(configuration.imageNameOrURLString.length && XHISURLString(configuration.imageNameOrURLString)){
        [QYCLA_XHLaunchAdCache async_saveImageUrl:configuration.imageNameOrURLString];
        


        if ([self.delegate respondsToSelector:@selector(xhLaunchAd:launchAdImageView:URL:)]) {
            [self.delegate xhLaunchAd:self launchAdImageView:adImageView URL:[NSURL URLWithString:configuration.imageNameOrURLString]];
        }else{
            if(!configuration.imageOption) configuration.imageOption = XHLaunchAdImageDefault;
            XHWeakSelf
            [adImageView xh_setImageWithURL:[NSURL URLWithString:configuration.imageNameOrURLString] placeholderImage:nil qyParm_GIFImageCycleOnce:configuration.qyParm_GIFImageCycleOnce options:configuration.imageOption GIFImageCycleOnceFinish:^{
                [[NSNotificationCenter defaultCenter] postNotificationName:XHLaunchAdGIFImageCycleOnceFinishNotification object:nil userInfo:@{kHMD("imageNameOrURLString"):configuration.imageNameOrURLString}];

                
            } completed:^(UIImage *image,NSData *imageData,NSError *error,NSURL *url){
                if(!error){
                    if ([weakSelf.delegate respondsToSelector:@selector(xhLaunchAd:imageDownLoadFinish:)]) {
                        [weakSelf.delegate xhLaunchAd:self imageDownLoadFinish:image];
                    }
                    if ([weakSelf.delegate respondsToSelector:@selector(xhLaunchAd:imageDownLoadFinish:imageData:)]) {
                        [weakSelf.delegate xhLaunchAd:self imageDownLoadFinish:image imageData:imageData];
                    }
                }
            }];
            if(configuration.imageOption == XHLaunchAdImageCacheInBackground){
                


                if(![QYCLA_XHLaunchAdCache checkImageInCacheWithURL:[NSURL URLWithString:configuration.imageNameOrURLString]]){
                    [self removeAndAnimateDefault]; return; 


                }
            }
        }
    }else{
        if(configuration.imageNameOrURLString.length){
            NSData *data = XHDataWithFileName(configuration.imageNameOrURLString);
            if(XHISGIFTypeWithData(data)){
                QYCLA_FLAnimatedImage *image = [QYCLA_FLAnimatedImage animatedImageWithGIFData:data];
                adImageView.animatedImage = image;
                adImageView.image = nil;
                __weak typeof(adImageView) w_adImageView = adImageView;
                adImageView.qyParm_loopCompletionBlock = ^(NSUInteger loopCountRemaining) {
                    if(configuration.qyParm_GIFImageCycleOnce){
                        [w_adImageView stopAnimating];
                        XHLaunchAdLog(@"GIF不循环,播放完成");
                        [[NSNotificationCenter defaultCenter] postNotificationName:XHLaunchAdGIFImageCycleOnceFinishNotification object:@{kHMD("imageNameOrURLString"):configuration.imageNameOrURLString}];

                    }
                };
            }else{
                adImageView.animatedImage = nil;
                adImageView.image = [UIImage imageWithData:data];
            }
            if ([self.delegate respondsToSelector:@selector(xhLaunchAd:imageDownLoadFinish:)]) {
                [self.delegate xhLaunchAd:self imageDownLoadFinish:[UIImage imageWithData:data]];
            }
        }else{
            XHLaunchAdLog(@"未设置广告图片");
        }
    }
    


    [self addSkipButtonForConfiguration:configuration];
    [self startSkipDispathTimer];
    


    if(configuration.qyParm_subViews.count>0)  [self addSubViews:configuration.qyParm_subViews];
    XHWeakSelf
    adImageView.qyParm_click = ^(CGPoint point) {
        [weakSelf clickAndPoint:point];
    };
}

-(void)addSkipButtonForConfiguration:(QYCLA_XHLaunchAdConfiguration *)configuration{
    if(!configuration.duration) configuration.duration = 5;
    if(!configuration.qyParm_skipButtonType) configuration.qyParm_skipButtonType = SkipTypeTimeText;
    if(configuration.qyParm_customSkipView){
        [_window addSubview:configuration.qyParm_customSkipView];
    }else{
        if(_qyParm_skipButton == nil){
            _qyParm_skipButton = [[QYCLA_XHLaunchAdButton alloc] initWithSkipType:configuration.qyParm_skipButtonType];
            _qyParm_skipButton.hidden = YES;
            [_qyParm_skipButton addTarget:self action:@selector(skipButtonClick:) forControlEvents:UIControlEventTouchUpInside];
        }
        [_window addSubview:_qyParm_skipButton];
        [_qyParm_skipButton setTitleWithSkipType:configuration.qyParm_skipButtonType duration:configuration.duration];
    }
}




-(void)setupVideoAdForConfiguration:(XHLaunchVideoAdConfiguration *)configuration{
    if(_window ==nil) return;
    [self removeSubViewsExceptLaunchAdImageView];
    if(!_qyParm_adVideoView){
        _qyParm_adVideoView = [[XHLaunchAdVideoView alloc] init];
    }
    [_window addSubview:_qyParm_adVideoView];
    


    if(configuration.frame.size.width>0&&configuration.frame.size.height>0) _qyParm_adVideoView.frame = configuration.frame;
    if(configuration.qyParm_scalingMode) _qyParm_adVideoView.qyParm_videoScalingMode = configuration.qyParm_scalingMode;
    if(configuration.videoGravity) _qyParm_adVideoView.videoGravity = configuration.videoGravity;
    _qyParm_adVideoView.qyParm_videoCycleOnce = configuration.qyParm_videoCycleOnce;
    if(configuration.qyParm_videoCycleOnce){
        [[NSNotificationCenter defaultCenter] addObserverForName:AVPlayerItemDidPlayToEndTimeNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull note) {
            XHLaunchAdLog(@"video不循环,播放完成");
            [[NSNotificationCenter defaultCenter] postNotificationName:XHLaunchAdVideoCycleOnceFinishNotification object:nil userInfo:@{kHMD("videoNameOrURLString"):configuration.qyParm_videoNameOrURLString}];

        }];
    }
    


    if(configuration.qyParm_videoNameOrURLString.length && XHISURLString(configuration.qyParm_videoNameOrURLString)){
        [QYCLA_XHLaunchAdCache async_saveVideoUrl:configuration.qyParm_videoNameOrURLString];
        NSURL *pathURL = [QYCLA_XHLaunchAdCache getCacheVideoWithURL:[NSURL URLWithString:configuration.qyParm_videoNameOrURLString]];
        if(pathURL){
            if ([self.delegate respondsToSelector:@selector(xhLaunchAd:videoDownLoadFinish:)]) {
                [self.delegate xhLaunchAd:self videoDownLoadFinish:pathURL];
            }
            _qyParm_adVideoView.qyParm_contentURL = pathURL;
            _qyParm_adVideoView.muted = configuration.muted;
            [_qyParm_adVideoView.qyParm_videoPlayer.player play];
        }else{
            XHWeakSelf
            [[QYCLA_XHLaunchAdDownloader sharedDownloader] downloadVideoWithURL:[NSURL URLWithString:configuration.qyParm_videoNameOrURLString] progress:^(unsigned long long total, unsigned long long current) {
                if ([weakSelf.delegate respondsToSelector:@selector(xhLaunchAd:videoDownLoadProgress:total:current:)]) {
                    [weakSelf.delegate xhLaunchAd:self videoDownLoadProgress:current/(float)total total:total current:current];
                }
            }  completed:^(NSURL * _Nullable location, NSError * _Nullable error){
                if(!error){
                    if ([weakSelf.delegate respondsToSelector:@selector(xhLaunchAd:videoDownLoadFinish:)]){
                        [weakSelf.delegate xhLaunchAd:self videoDownLoadFinish:location];
                    }
                }
            }];
            

            [self removeAndAnimateDefault]; return;
        }
    }else{
        if(configuration.qyParm_videoNameOrURLString.length){
            NSURL *pathURL = nil;
            NSURL *cachePathURL = [[NSURL alloc] initFileURLWithPath:[QYCLA_XHLaunchAdCache videoPathWithFileName:configuration.qyParm_videoNameOrURLString]];
            if (![QYCLA_XHLaunchAdCache checkVideoInCacheWithFileName:configuration.qyParm_videoNameOrURLString]) {
                

                NSURL *bundleURL = [[NSBundle mainBundle] URLForResource:configuration.qyParm_videoNameOrURLString withExtension:nil];
                dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
                    [[NSFileManager defaultManager] copyItemAtURL:bundleURL toURL:cachePathURL error:nil];
                });
                pathURL = bundleURL;
            }else{
                pathURL = cachePathURL;
            }
            
            if(pathURL){
                if ([self.delegate respondsToSelector:@selector(xhLaunchAd:videoDownLoadFinish:)]) {
                    [self.delegate xhLaunchAd:self videoDownLoadFinish:pathURL];
                }
                _qyParm_adVideoView.qyParm_contentURL = pathURL;
                _qyParm_adVideoView.muted = configuration.muted;
                [_qyParm_adVideoView.qyParm_videoPlayer.player play];
                
            }else{
                XHLaunchAdLog(@"Error:广告视频未找到,请检查名称是否有误!");
            }
        }else{
            XHLaunchAdLog(@"未设置广告视频");
        }
    }
    


    [self addSkipButtonForConfiguration:configuration];
    [self startSkipDispathTimer];
    


    if(configuration.qyParm_subViews.count>0) [self addSubViews:configuration.qyParm_subViews];
    XHWeakSelf
    _qyParm_adVideoView.qyParm_click = ^(CGPoint point) {
        [weakSelf clickAndPoint:point];
    };
}

-(void)addSubViews:(NSArray *)qyParm_subViews{
    [qyParm_subViews enumerateObjectsUsingBlock:^(UIView *view, NSUInteger idx, BOOL *stop) {
        [_window addSubview:view];
    }];
}

-(void)setImageAdConfiguration:(XHLaunchImageAdConfiguration *)imageAdConfiguration{
    _imageAdConfiguration = imageAdConfiguration;
    _qyParm_launchAdType = XHLaunchAdTypeImage;
    [self setupImageAdForConfiguration:imageAdConfiguration];
}

-(void)setQyParm_videoAdConfiguration:(XHLaunchVideoAdConfiguration *)qyParm_videoAdConfiguration{
    _qyParm_videoAdConfiguration = qyParm_videoAdConfiguration;
    _qyParm_launchAdType = XHLaunchAdTypeVideo;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(CGFLOAT_MIN * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self setupVideoAdForConfiguration:qyParm_videoAdConfiguration];
    });
}

-(void)setQyParm_waitDataDuration:(NSInteger)qyParm_waitDataDuration{
    _qyParm_waitDataDuration = qyParm_waitDataDuration;
    


    [self startWaitDataDispathTiemr];
}

-(void)skipButtonClick:(QYCLA_XHLaunchAdButton *)button{
    if ([self.delegate respondsToSelector:@selector(xhLaunchAd:clickSkipButton:)]) {
        [self.delegate xhLaunchAd:self clickSkipButton:button];
    }
    [self removeAndAnimated:YES];
}

-(void)removeAndAnimated:(BOOL)animated{
    if(animated){
        [self removeAndAnimate];
    }else{
        [self remove];
    }
}

-(void)clickAndPoint:(CGPoint)point{
    self.qyParm_clickPoint = point;
    QYCLA_XHLaunchAdConfiguration * configuration = [self commonConfiguration];
    if ([self.delegate respondsToSelector:@selector(xhLaunchAd:clickAndOpenURLString:)]) {
        [self.delegate xhLaunchAd:self clickAndOpenURLString:configuration.qyParm_openURLString];
        [self removeAndAnimateDefault];
    }
    if ([self.delegate respondsToSelector:@selector(xhLaunchAd:clickAndOpenURLString:qyParm_clickPoint:)]) {
        [self.delegate xhLaunchAd:self clickAndOpenURLString:configuration.qyParm_openURLString qyParm_clickPoint:point];
        [self removeAndAnimateDefault];
    }
    if ([self.delegate respondsToSelector:@selector(xhLaunchAd:clickAndOpenModel:clickPoint:)]) {
        [self.delegate xhLaunchAd:self clickAndOpenModel:configuration.qyParm_openModel clickPoint:point];
        [self removeAndAnimateDefault];
    }
}

-(QYCLA_XHLaunchAdConfiguration *)commonConfiguration{
    QYCLA_XHLaunchAdConfiguration *configuration = nil;
    switch (_qyParm_launchAdType) {
        case XHLaunchAdTypeVideo:
            configuration = _qyParm_videoAdConfiguration;
            break;
        case XHLaunchAdTypeImage:
            configuration = _imageAdConfiguration;
            break;
        default:
            break;
    }
    return configuration;
}

-(void)startWaitDataDispathTiemr{
    __block NSInteger duration = defaultWaitDataDuration;
    if(_qyParm_waitDataDuration) duration = _qyParm_waitDataDuration;
    _qyParm_waitDataTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0));
    NSTimeInterval period = 1.0;
    dispatch_source_set_timer(_qyParm_waitDataTimer, dispatch_walltime(NULL, 0), period * NSEC_PER_SEC, 0);
    dispatch_source_set_event_handler(_qyParm_waitDataTimer, ^{
        if(duration==0){
            DISPATCH_SOURCE_CANCEL_SAFE(_qyParm_waitDataTimer);
            dispatch_async(dispatch_get_main_queue(), ^{
                [[NSNotificationCenter defaultCenter] postNotificationName:XHLaunchAdWaitDataDurationArriveNotification object:nil];
                [self remove];
                return ;
            });
        }
        duration--;
    });
    dispatch_resume(_qyParm_waitDataTimer);
}

-(void)startSkipDispathTimer{
    QYCLA_XHLaunchAdConfiguration * configuration = [self commonConfiguration];
    DISPATCH_SOURCE_CANCEL_SAFE(_qyParm_waitDataTimer);
    if(!configuration.qyParm_skipButtonType) configuration.qyParm_skipButtonType = SkipTypeTimeText;
    __block NSInteger duration = 5;
    if(configuration.duration) duration = configuration.duration;
    if(configuration.qyParm_skipButtonType == SkipTypeRoundProgressTime || configuration.qyParm_skipButtonType == SkipTypeRoundProgressText){
        [_qyParm_skipButton startRoundDispathTimerWithDuration:duration];
    }
    NSTimeInterval period = 1.0;
    _qyParm_skipTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0));
    dispatch_source_set_timer(_qyParm_skipTimer, dispatch_walltime(NULL, 0), period * NSEC_PER_SEC, 0);
    dispatch_source_set_event_handler(_qyParm_skipTimer, ^{
        dispatch_async(dispatch_get_main_queue(), ^{
            if ([self.delegate respondsToSelector:@selector(xhLaunchAd:qyParm_customSkipView:duration:)]) {
                [self.delegate xhLaunchAd:self qyParm_customSkipView:configuration.qyParm_customSkipView duration:duration];
            }
            if(!configuration.qyParm_customSkipView){
                [_qyParm_skipButton setTitleWithSkipType:configuration.qyParm_skipButtonType duration:duration];
            }
            if(duration==0){
                DISPATCH_SOURCE_CANCEL_SAFE(_qyParm_skipTimer);
                [self removeAndAnimate]; return ;
            }
            duration--;
        });
    });
    dispatch_resume(_qyParm_skipTimer);
}

-(void)removeAndAnimate{
    
    QYCLA_XHLaunchAdConfiguration * configuration = [self commonConfiguration];
    CGFloat duration = showFinishAnimateTimeDefault;
    if(configuration.showFinishAnimateTime>0) duration = configuration.showFinishAnimateTime;
    switch (configuration.showFinishAnimate) {
        case ShowFinishAnimateNone:{
            [self remove];
        }
            break;
        case ShowFinishAnimateFadein:{
            [self removeAndAnimateDefault];
        }
            break;
        case ShowFinishAnimateLite:{
            [UIView transitionWithView:_window duration:duration options:UIViewAnimationOptionCurveEaseOut animations:^{
                _window.transform = CGAffineTransformMakeScale(1.5, 1.5);
                _window.alpha = 0;
            } completion:^(BOOL finished) {
                [self remove];
            }];
        }
            break;
        case ShowFinishAnimateFlipFromLeft:{
            [UIView transitionWithView:_window duration:duration options:UIViewAnimationOptionTransitionFlipFromLeft animations:^{
                _window.alpha = 0;
            } completion:^(BOOL finished) {
                [self remove];
            }];
        }
            break;
        case ShowFinishAnimateFlipFromBottom:{
            [UIView transitionWithView:_window duration:duration options:UIViewAnimationOptionTransitionFlipFromBottom animations:^{
                _window.alpha = 0;
            } completion:^(BOOL finished) {
                [self remove];
            }];
        }
            break;
        case ShowFinishAnimateCurlUp:{
            [UIView transitionWithView:_window duration:duration options:UIViewAnimationOptionTransitionCurlUp animations:^{
                _window.alpha = 0;
            } completion:^(BOOL finished) {
                [self remove];
            }];
        }
            break;
        default:{
            [self removeAndAnimateDefault];
        }
            break;
    }
}

-(void)removeAndAnimateDefault{
    QYCLA_XHLaunchAdConfiguration * configuration = [self commonConfiguration];
    CGFloat duration = showFinishAnimateTimeDefault;
    if(configuration.showFinishAnimateTime>0) duration = configuration.showFinishAnimateTime;
    [UIView transitionWithView:_window duration:duration options:UIViewAnimationOptionTransitionNone animations:^{
        _window.alpha = 0;
    } completion:^(BOOL finished) {
        [self remove];
    }];
}
-(void)removeOnly{
    DISPATCH_SOURCE_CANCEL_SAFE(_qyParm_waitDataTimer)
    DISPATCH_SOURCE_CANCEL_SAFE(_qyParm_skipTimer)
    REMOVE_FROM_SUPERVIEW_SAFE(_qyParm_skipButton)
    if(_qyParm_launchAdType==XHLaunchAdTypeVideo){
        if(_qyParm_adVideoView){
            [_qyParm_adVideoView stopVideoPlayer];
            REMOVE_FROM_SUPERVIEW_SAFE(_qyParm_adVideoView)
        }
    }
    if(_window){
        [_window.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            REMOVE_FROM_SUPERVIEW_SAFE(obj)
        }];
        _window.hidden = YES;
        _window = nil;
    }
}

-(void)remove{
    [self removeOnly];
    if ([self.delegate respondsToSelector:@selector(xhLaunchShowFinish:)]) {
        [self.delegate xhLaunchShowFinish:self];
    }
    if ([self.delegate respondsToSelector:@selector(xhLaunchAdShowFinish:)]) {
        [self.delegate xhLaunchAdShowFinish:self];
    }
}

-(void)removeSubViewsExceptLaunchAdImageView{
    [_window.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if(![obj isKindOfClass:[QYCLA_XHLaunchImageView class]]){
            REMOVE_FROM_SUPERVIEW_SAFE(obj)
        }
    }];
}
-(void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}
@end
