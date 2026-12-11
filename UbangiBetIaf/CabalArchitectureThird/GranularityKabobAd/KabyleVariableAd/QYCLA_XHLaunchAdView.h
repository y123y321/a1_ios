//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>
#import <MediaPlayer/MediaPlayer.h>
#import <AVKit/AVKit.h>

#if __has_include(<FLAnimatedImage/QYCLA_FLAnimatedImage.h>)
#import <FLAnimatedImage/QYCLA_FLAnimatedImage.h>
#else
#import "QYCLA_FLAnimatedImage.h"
#endif

#if __has_include(<FLAnimatedImage/QYCLA_FLAnimatedImageView.h>)
#import <FLAnimatedImage/QYCLA_FLAnimatedImageView.h>
#else
#import "QYCLA_FLAnimatedImageView.h"
#endif


@interface XHLaunchAdImageView : QYCLA_FLAnimatedImageView

@property (nonatomic, copy) void(^qyParm_click)(CGPoint point);

@end

@interface XHLaunchAdVideoView : UIView

@property (nonatomic, copy) void(^qyParm_click)(CGPoint point);
@property (nonatomic, strong) AVPlayerViewController *qyParm_videoPlayer;
@property (nonatomic, assign) MPMovieScalingMode qyParm_videoScalingMode;
@property (nonatomic, assign) AVLayerVideoGravity videoGravity;
@property (nonatomic, assign) BOOL qyParm_videoCycleOnce;
@property (nonatomic, assign) BOOL muted;
@property (nonatomic, strong) NSURL *qyParm_contentURL;

-(void)stopVideoPlayer;

@end

