
#import <UIKit/UIKit.h>
@class XZTechnicianTaskRankModel;

NS_ASSUME_NONNULL_BEGIN

@interface WSkillTaskRankCell : UITableViewCell
@property(nonatomic, assign) NSInteger index;
@property(nonatomic, assign) BOOL qyParm_isMy;
@property (strong, nonatomic) XZTechnicianTaskRankModel *qyParm_infoModel;

@end

NS_ASSUME_NONNULL_END


