
#import <UIKit/UIKit.h>
@class YZESkillSharingCategoryUserModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZBasePlayCell : UITableViewCell

@property (strong, nonatomic) YZESkillSharingCategoryUserModel *qyParm_userModel;

- (void)qyFunc_serarchStr:(NSString *)searchStr;

@end

NS_ASSUME_NONNULL_END
