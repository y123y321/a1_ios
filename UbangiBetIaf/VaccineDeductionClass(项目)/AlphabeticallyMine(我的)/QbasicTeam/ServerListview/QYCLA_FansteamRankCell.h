
#import <UIKit/UIKit.h>
#import "QYCLA_FansteamPeopleView.h"

NS_ASSUME_NONNULL_BEGIN
@class WQWFansListModel;

@interface QYCLA_FansteamRankCell : UITableViewCell

@property(nonatomic, strong) QYCLA_FansteamPeopleView *mainView;

- (void)cellSetDataModel:(WQWFansListModel *)model withIndex:(NSInteger)index;
@end

NS_ASSUME_NONNULL_END
