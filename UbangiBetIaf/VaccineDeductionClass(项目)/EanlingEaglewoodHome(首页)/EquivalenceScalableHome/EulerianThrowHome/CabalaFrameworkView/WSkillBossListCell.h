
#import <UIKit/UIKit.h>
#import "WSkillHomeModel.h"

NS_ASSUME_NONNULL_BEGIN
@class WSkillTechnicianUserModel,YZESkillSharingCategoryUserModel;
@interface WSkillBossListCell : UITableViewCell


@property (nonatomic,strong) WSkillTechnicianUserModel * skillModel;

@property (nonatomic,copy) void(^sayClick)(void);
@end

NS_ASSUME_NONNULL_END
