//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import <UIKit/UIKit.h>




typedef NS_ENUM(NSInteger,SkipType) {
    SkipTypeNone      = 1,
    


    SkipTypeTime      = 2,
    SkipTypeText      = 3,
    SkipTypeTimeText  = 4,
    


    SkipTypeRoundTime = 5,
    SkipTypeRoundText = 6,
    SkipTypeRoundProgressTime = 7,
    SkipTypeRoundProgressText = 8,
};

@interface QYCLA_XHLaunchAdButton : UIButton

- (instancetype)initWithSkipType:(SkipType)qyParm_skipType;
- (void)startRoundDispathTimerWithDuration:(CGFloat )duration;
- (void)setTitleWithSkipType:(SkipType)qyParm_skipType duration:(NSInteger)duration;

@end
