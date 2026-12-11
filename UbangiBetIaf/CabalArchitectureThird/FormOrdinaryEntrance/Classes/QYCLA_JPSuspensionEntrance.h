
#import <UIKit/UIKit.h>
#import "JPSuspensionEntranceProtocol.h"
#import "QYCLA_JPSuspensionView.h"
#import "QYCLA_JPSuspensionDecideView.h"

#define JPSEInstance [QYCLA_JPSuspensionEntrance sharedInstance]

@interface QYCLA_JPSuspensionEntrance : NSObject




+ (instancetype)sharedInstance;




- (void)setupSuspensionViewWithTargetVC:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC suspensionXY:(CGPoint)suspensionXY;




- (void)insertTransitionView:(UIView *)transitionView;




- (void)playSoundForSpread:(BOOL)isSpread delay:(NSTimeInterval)delay;




- (void)pushViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC;




- (void)suspensionPushViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC toViewController:(UIViewController *)qyParm_toVC;




- (void)popViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC;





@property (nonatomic, strong) UIWindow *window;




@property (nonatomic, strong) UINavigationController *qyParm_navCtr;




@property (nonatomic, assign) BOOL qyParm_isHideNavBar;




@property (nonatomic, strong) QYCLA_JPSuspensionView *qyParm_suspensionView;




@property (nonatomic, strong) QYCLA_JPSuspensionDecideView *qyParm_decideView;
@property (nonatomic, copy) NSString *qyParm_currentSuspensionId;
@property (nonatomic, copy) NSString *qyParm_gameId;
@property(nonatomic, assign) BOOL inVoice;




@property (nonatomic, assign, readonly) CGFloat qyParm_suspensionViewW;



@property (nonatomic, assign, readonly) CGFloat qyParm_suspensionViewH;



@property (nonatomic, assign, readonly) CGFloat qyParm_suspensionLogoMargin;



@property (nonatomic, assign, readonly) UIEdgeInsets qyParm_suspensionScreenEdgeInsets;



@property (nonatomic, assign, readonly) CGRect qyParm_suspensionFrame;




@property (nonatomic, copy) NSString *qyParm_suspensiconIconPath;



@property (nonatomic, copy) NSString *qyParm_confimSuspensionIconPath;



@property (nonatomic, copy) NSString *qyParm_removeSuspensionIconPath;


@property (nonatomic, assign) BOOL qyParm_canPlaySound;

@property (nonatomic, assign) BOOL qyParm_canPush;



@property (nonatomic, copy) void (^qyParm_playSpreadSoundBlock)(void); 
@property (nonatomic, copy) void (^qyParm_playShrinkSoundBlock)(void); 




@property (nonatomic, copy) void (^qyParm_willSpreadSuspensionViewControllerBlock)(UIViewController<JPSuspensionEntranceProtocol> *qyParm_targetVC);




@property (nonatomic, copy) void (^qyParm_cacheMsgBlock)(NSString *cacheMsg);




@property (nonatomic, copy) void (^qyParm_cacheSuspensionFrameBlock)(CGRect qyParm_suspensionFrame);

@end
