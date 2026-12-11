
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class LoveWallListModel;
@interface QYCLA_DiscoveryBaseExpressionWallView : UIView

- (void)setDataArr:(NSArray<LoveWallListModel *>*)dataArr;
- (void)setWallTopClickBlock:(void(^)(void))block;

- (void)qyFunc_pauseScroll;

- (void)qyFunc_resumeScroll;

@end

NS_ASSUME_NONNULL_END
