
#import "QYCLA_WQWMiningShowBtmView.h"

NS_ASSUME_NONNULL_BEGIN
@class WNewGameGiftModel;
@interface QYCLA_WQWGiftDetailCellView : UIView

@property(nonatomic, weak) QYCLA_BUserImageView *giftImg;
@property(nonatomic, weak) UILabel *leftLab;
@property(nonatomic, weak) UILabel *rightLab;

@property(nonatomic, weak) UILabel *centerLab;

- (void)qyFunc_setDataModel:(WNewGameGiftModel *)model ;
@end


@interface QYCLA_WQWMiningRuleView : QYCLA_WQWMiningShowBtmView
@property(nonatomic, copy) NSDictionary *ruleData;

@end

NS_ASSUME_NONNULL_END
