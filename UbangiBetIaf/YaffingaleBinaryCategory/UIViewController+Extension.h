


#import <UIKit/UIKit.h>
#import "QYCLA_WebBaseController.h"


NS_ASSUME_NONNULL_BEGIN
@class QYCLA_WebBaseController;

@interface UIViewController (Extension)

- (CGFloat)qyFunc_getHeight;

- (void)qyFunc_removeViewControllerFromNavigationController:(NSArray <UIViewController *>*)removeViewControllers;

- (void)qyFunc_addViewControllerFromNavigationController:(NSArray <UIViewController *>*)addViewControllers;

- (void)qyFunc_gotoTargetWithTargetType:(YZEAppTargetType)qyParm_targetType targetUrl:(NSString *)targetUrl targetID:(NSString *)targetID shareFlg:(NSString *)shareFlg webCategory:(YZEWebTargetCategory)webCategory;

@end

NS_ASSUME_NONNULL_END
