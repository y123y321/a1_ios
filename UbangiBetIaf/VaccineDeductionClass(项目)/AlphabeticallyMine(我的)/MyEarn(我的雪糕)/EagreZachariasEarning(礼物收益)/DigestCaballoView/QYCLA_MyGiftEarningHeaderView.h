
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_MyGiftEarningHeaderView;
@protocol YZEMyGiftEarningHeaderViewDelegate <NSObject>

- (void)qyFunc_didTouchToWithdrawWithHeaderView:(QYCLA_MyGiftEarningHeaderView *)qyParm_headerView;


- (void)qyFunc_didTouchToExchangeWithHeaderView:(QYCLA_MyGiftEarningHeaderView *)qyParm_headerView;

@end


@interface QYCLA_MyGiftEarningHeaderView : UIView

@property (nonatomic, weak) id<YZEMyGiftEarningHeaderViewDelegate> delegate;

- (void)qyFunc_updateGiftEarning;

@end

NS_ASSUME_NONNULL_END
