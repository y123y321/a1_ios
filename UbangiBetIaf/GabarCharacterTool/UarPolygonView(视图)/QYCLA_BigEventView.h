
#import <UIKit/UIKit.h>
#import "QYCLA_MarqueeView.h"
#import "WHC_AutoLayout.h"

typedef NS_ENUM(NSInteger, YZEShowGiftType) {
    YZEShowGiftHitEgg = 1,
    YZEShowGiftSuperGift,
    YZEShowGiftOpenTreasure
};
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BigEventView : UIView
@property(nonatomic, weak) UIView *qyParm_bgView;

@property (nonatomic, weak) QYCLA_MarqueeView *qyParm_marqueeView;

@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, strong) NSMutableArray *qyParm_animationArray;
//@property (nonatomic, weak) UIImageView *qyParm_avatar;


@property (nonatomic, assign) BOOL isAnimating;

- (void)qyFunc_setUpView;

@end

NS_ASSUME_NONNULL_END
