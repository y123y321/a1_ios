
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_HomeCategoryModel;
@class YZELiveRecommendModel,WQWHomeFollowRoomModel;
static NSString * const resid = @"QYCLA_YZEHomePartyCollectionCell";

@interface QYCLA_YZEHomePartyCollectionCell : UICollectionViewCell

- (void)qyFunc_setCellDataWithModel:(QYCLA_HomeCategoryModel *)model;
- (void)qyFunc_setCellDataWithModel2:(YZELiveRecommendModel *)model;
- (void)qyFunc_setCellDataWithModel3:(WQWHomeFollowRoomModel *)model;

@end

NS_ASSUME_NONNULL_END
