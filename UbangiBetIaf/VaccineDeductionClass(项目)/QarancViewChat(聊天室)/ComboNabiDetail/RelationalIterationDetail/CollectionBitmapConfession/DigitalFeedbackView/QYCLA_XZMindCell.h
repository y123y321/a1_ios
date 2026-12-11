
#import <UIKit/UIKit.h>
@class QYCLA_MindModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZMindCell : UITableViewCell

@property (strong, nonatomic) QYCLA_MindModel *model;

@property (copy, nonatomic) void(^qyParm_iconUserAction)(NSString *userId);

@property (strong, nonatomic) UIImageView *qyParm_bgImg;

@end

NS_ASSUME_NONNULL_END
