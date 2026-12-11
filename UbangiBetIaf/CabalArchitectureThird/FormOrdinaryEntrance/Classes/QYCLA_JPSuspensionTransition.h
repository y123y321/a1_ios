
#import <UIKit/UIKit.h>
#import "UIViewController+NewTT_JPExtension.h"
@class QYCLA_JPSuspensionView;

typedef NS_ENUM(NSUInteger, JPSuspensionTransitionType) {
    JPBasicPopTransitionType,               
    JPSpreadSuspensionViewTransitionType,   
    JPShrinkSuspensionViewTransitionType    
};

@interface QYCLA_JPSuspensionTransition : NSObject <UIViewControllerAnimatedTransitioning>

@property (nonatomic, assign, readonly) JPSuspensionTransitionType qyParm_transitionType;

@property (nonatomic, weak) QYCLA_JPSuspensionView *qyParm_suspensionView;

@property (nonatomic, assign) BOOL qyParm_isShrinkSuspension; 

- (void)transitionCompletion;

+ (QYCLA_JPSuspensionTransition *)basicPopTransitionWithIsInteraction:(BOOL)qyParm_isInteraction;

+ (QYCLA_JPSuspensionTransition *)spreadTransitionWithSuspensionView:(QYCLA_JPSuspensionView *)qyParm_suspensionView;

+ (QYCLA_JPSuspensionTransition *)shrinkTransitionWithSuspensionView:(QYCLA_JPSuspensionView *)qyParm_suspensionView;

- (instancetype)initWithTransitionType:(JPSuspensionTransitionType)qyParm_transitionType;

@end
