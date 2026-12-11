#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_PublicHeadlineModel;
@interface QYCLA_PublicHotChatHeadlineView : UIView

- (void)qyFunc_setViewDataWithModel:(QYCLA_PublicHeadlineModel *)model;
- (void)qyFunc_hideView;
- (void)qyFunc_deallocView;

@end

NS_ASSUME_NONNULL_END

