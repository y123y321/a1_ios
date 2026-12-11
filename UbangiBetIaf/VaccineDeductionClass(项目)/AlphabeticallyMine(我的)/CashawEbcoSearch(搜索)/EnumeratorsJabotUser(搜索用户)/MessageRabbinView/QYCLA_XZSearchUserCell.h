
#import <UIKit/UIKit.h>

@class QYCLA_UserRelationBaseModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSearchUserCell : UITableViewCell

@property (nonatomic, strong) QYCLA_UserRelationBaseModel *qyParm_baseModel;

- (void)qyFunc_serarchStr:(NSString *)searchStr;

- (void)initUI;

@end

NS_ASSUME_NONNULL_END
