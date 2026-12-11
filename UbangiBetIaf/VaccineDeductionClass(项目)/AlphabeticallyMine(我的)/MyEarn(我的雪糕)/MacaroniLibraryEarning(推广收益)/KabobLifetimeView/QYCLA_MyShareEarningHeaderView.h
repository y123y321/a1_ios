
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_MyShareEarningHeaderView;
@protocol YZEMyShareEarningHeaderViewDelegate <NSObject>

- (void)qyFunc_didTouchToWithdrawWithHeaderView:(QYCLA_MyShareEarningHeaderView *)qyParm_headerView;

- (void)qyFunc_didTouchToExchangeWithHeaderView:(QYCLA_MyShareEarningHeaderView *)qyParm_headerView;

@end

@interface QYCLA_MyShareEarningHeaderView : UIView

@property (nonatomic, weak) id<YZEMyShareEarningHeaderViewDelegate> delegate;

- (void)qyFunc_updateShareEarning;

@end

NS_ASSUME_NONNULL_END
