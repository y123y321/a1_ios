
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class WQWFansteamSignListModel;
@interface QYCLA_LiveFansteamSignCell : UICollectionViewCell
@property(nonatomic, weak) UIImageView *qyParm_bgImageView;
- (void)cellsetModel:(WQWFansteamSignListModel *)model :(NSString *)todayIndex;
@end

NS_ASSUME_NONNULL_END
