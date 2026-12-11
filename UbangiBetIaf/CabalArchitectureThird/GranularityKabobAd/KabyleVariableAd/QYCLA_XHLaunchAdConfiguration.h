//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "QYCLA_XHLaunchAdButton.h"
#import <MediaPlayer/MediaPlayer.h>
#import <AVFoundation/AVFoundation.h>
#import "QYCLA_XHLaunchAdImageManager.h"
#import "QYCLA_XHLaunchAdConst.h"

NS_ASSUME_NONNULL_BEGIN




static CGFloat const showFinishAnimateTimeDefault = 0.8;




typedef NS_ENUM(NSInteger , ShowFinishAnimate) {
    


    ShowFinishAnimateNone = 1,
    


    ShowFinishAnimateFadein = 2,
    


    ShowFinishAnimateLite = 3,
    


    ShowFinishAnimateFlipFromLeft = 4,
    


    ShowFinishAnimateFlipFromBottom = 5,
    


    ShowFinishAnimateCurlUp = 6,
};

@interface QYCLA_XHLaunchAdConfiguration : NSObject




@property(nonatomic,assign)NSInteger duration;




@property(nonatomic,assign)SkipType qyParm_skipButtonType;




@property(nonatomic,assign)ShowFinishAnimate showFinishAnimate;




@property(nonatomic,assign)CGFloat showFinishAnimateTime;




@property (nonatomic,assign) CGRect frame;




@property (nonatomic,assign) BOOL showEnterForeground;




@property(nonatomic,copy)NSString *qyParm_openURLString XHLaunchAdDeprecated("请使用openModel,点击事件代理方法请对应使用xhLaunchAd:clickAndOpenModel.clickPoint:");




@property (nonatomic, strong) id qyParm_openModel;




@property(nonatomic,strong) UIView *qyParm_customSkipView;




@property(nonatomic,copy,nullable) NSArray<UIView *> *qyParm_subViews;

@end

@interface XHLaunchImageAdConfiguration : QYCLA_XHLaunchAdConfiguration


@property(nonatomic,copy)NSString *imageNameOrURLString;




@property(nonatomic,assign)UIViewContentMode contentMode;




@property(nonatomic,assign)XHLaunchAdImageOptions imageOption;




@property (nonatomic, assign) BOOL qyParm_GIFImageCycleOnce;

+(XHLaunchImageAdConfiguration *)defaultConfiguration;

@end

@interface XHLaunchVideoAdConfiguration : QYCLA_XHLaunchAdConfiguration




@property(nonatomic,copy)NSString *qyParm_videoNameOrURLString;




@property(nonatomic,assign)MPMovieScalingMode qyParm_scalingMode XHLaunchAdDeprecated("请使用videoGravity");




@property (nonatomic, copy) AVLayerVideoGravity videoGravity;




@property (nonatomic, assign) BOOL qyParm_videoCycleOnce;




@property (nonatomic, assign) BOOL muted;

+(XHLaunchVideoAdConfiguration *)defaultConfiguration;

@end

NS_ASSUME_NONNULL_END
