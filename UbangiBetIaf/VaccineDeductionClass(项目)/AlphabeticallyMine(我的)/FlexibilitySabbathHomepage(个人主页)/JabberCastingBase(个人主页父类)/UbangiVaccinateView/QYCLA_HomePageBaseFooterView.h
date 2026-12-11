
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_HomePageBaseModel, QYCLA_HomePageBaseFooterView;
@protocol YZEHomePageBaseFooterViewDelegate <NSObject>

- (void)qyFunc_didTouchToFollowOrUnfollowUserWithFooterView:(QYCLA_HomePageBaseFooterView *)qyParm_footerView;

- (void)qyFunc_didTouchToSendGiftWithFooterView:(QYCLA_HomePageBaseFooterView *)qyParm_footerView;

- (void)qyFunc_didTouchToPrivateChatWithFooterView:(QYCLA_HomePageBaseFooterView *)qyParm_footerView;

@end

@interface QYCLA_HomePageBaseFooterView : UIView

@property (nonatomic, weak) id<YZEHomePageBaseFooterViewDelegate> delegate;

- (void)qyFunc_setViewDataModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel;


@end

NS_ASSUME_NONNULL_END
