
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class YZERoomTopicModel;
@interface QYCLA_LiveRoomTopicDetailView : UIView
- (void)roomSetAdmin:(BOOL)qyParm_isAdmin WithRoomId:(NSString *)roomId;
- (void)roomSetDataModel1:(YZERoomTopicModel *)model;
- (void)roomSetWaitCount:(NSString *)count;
@end

NS_ASSUME_NONNULL_END
