
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class WQWFansListModel;
@interface WQWFansteamRankHeadSubView : UIView
@property(nonatomic, copy) NSString *userId;

- (instancetype)initWithIndex:(NSInteger)index;


- (void)viewsetDataModel:(WQWFansListModel *)model;
@end

NS_ASSUME_NONNULL_END
