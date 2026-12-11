
#import <UIKit/UIKit.h>
@class QYCLA_JPSuspensionView;

@interface QYCLA_JPSuspensionDecideView : UIView

+ (instancetype)suspensionDecideView;

@property (nonatomic, assign, readonly) BOOL qyParm_isShowing;
@property (nonatomic, assign, readonly) BOOL qyParm_isTouch;

@property (nonatomic, assign) BOOL qyParm_isDecideDelete;

@property (nonatomic, assign) CGPoint qyParm_touchPoint;
@property (nonatomic, assign) CGFloat showPersent;

- (void)show;
- (void)hideWithSuspensionView:(QYCLA_JPSuspensionView *)qyParm_suspensionView;

@end
