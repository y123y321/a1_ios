
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_CompanyCategoryCell;
@interface WPushTransition : NSObject<UIViewControllerAnimatedTransitioning>

- (instancetype)initWithTransitionType:(UINavigationControllerOperation)opeartion cell:(QYCLA_CompanyCategoryCell *)cell;



@end

NS_ASSUME_NONNULL_END
