
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIScrollView (Adjustment)

- (void)qyFunc_contentInsetAdjustmentBehavior;


- (void)qyFunc_scrollToVerticalPageIndex:(NSUInteger)pageIndex animated:(BOOL)animated;
- (void)qyFunc_scrollToHorizontalPageIndex:(NSUInteger)pageIndex animated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END
