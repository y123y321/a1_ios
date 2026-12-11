
#import <UIKit/UIKit.h>
#import "JPSuspensionEntranceProtocol.h"
@class QYCLA_JPSuspensionView;

typedef void (^JPSuspensionViewPanBegan)(UIPanGestureRecognizer *qyParm_panGR);
typedef void (^JPSuspensionViewPanChanged)(UIPanGestureRecognizer *qyParm_panGR);
typedef BOOL (^JPSuspensionViewPanEnded)(QYCLA_JPSuspensionView *targetSuspensionView, UIPanGestureRecognizer *qyParm_panGR);

@interface QYCLA_JPSuspensionView : UIView




+ (QYCLA_JPSuspensionView *)suspensionViewWithViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC qyParm_isSuspensionState:(BOOL)qyParm_isSuspensionState;




+ (QYCLA_JPSuspensionView *)suspensionViewWithViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC;




@property (nonatomic, assign, readonly) BOOL qyParm_isSuspensionState;




@property (nonatomic, strong) UIViewController<JPSuspensionEntranceProtocol> *qyParm_targetVC;


@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) UIView *qyParm_lineView;
@property (nonatomic, weak) UIButton *qyParm_voiceButton;



@property (nonatomic, weak) UIImageView *qyParm_logoView;




@property (nonatomic, weak) UITapGestureRecognizer *qyParm_tapGR;



@property (nonatomic, weak) UIPanGestureRecognizer *qyParm_panGR;



@property (nonatomic, copy) JPSuspensionViewPanBegan qyParm_panBegan;
@property (nonatomic, copy) JPSuspensionViewPanChanged qyParm_panChanged;
@property (nonatomic, copy) JPSuspensionViewPanEnded qyParm_panEnded;




@property (nonatomic, copy) void (^qyParm_suspensionFrameDidChanged)(CGRect qyParm_suspensionFrame);




- (void)shrinkSuspensionViewAnimationWithComplete:(void(^)(void))complete;




- (void)updateSuspensionFrame:(CGRect)qyParm_suspensionFrame animated:(BOOL)animated;

@end
