//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import "QYCLA_XHLaunchAdConfiguration.h"

@implementation QYCLA_XHLaunchAdConfiguration

@end

@implementation XHLaunchImageAdConfiguration

+(XHLaunchImageAdConfiguration *)defaultConfiguration{
    XHLaunchImageAdConfiguration *configuration = [XHLaunchImageAdConfiguration new];
    configuration.duration = 5;
    configuration.frame = [UIScreen mainScreen].bounds;
    configuration.qyParm_GIFImageCycleOnce = NO;
    configuration.imageOption = XHLaunchAdImageDefault;
    configuration.contentMode = UIViewContentModeScaleToFill;
    configuration.showFinishAnimate =ShowFinishAnimateFadein;
    configuration.showFinishAnimateTime = showFinishAnimateTimeDefault;
    configuration.qyParm_skipButtonType = SkipTypeTimeText;
    configuration.showEnterForeground = NO;
    return configuration;
}

@end

@implementation XHLaunchVideoAdConfiguration
+(XHLaunchVideoAdConfiguration *)defaultConfiguration{
    XHLaunchVideoAdConfiguration *configuration = [XHLaunchVideoAdConfiguration new];
    configuration.duration = 5;
    configuration.frame = [UIScreen mainScreen].bounds;
    configuration.videoGravity = AVLayerVideoGravityResizeAspectFill;
    configuration.qyParm_videoCycleOnce = NO;
    configuration.showFinishAnimate =ShowFinishAnimateFadein;
    configuration.showFinishAnimateTime = showFinishAnimateTimeDefault;
    configuration.qyParm_skipButtonType = SkipTypeTimeText;
    configuration.showEnterForeground = NO;
    configuration.muted = NO;
    return configuration;
}
@end
