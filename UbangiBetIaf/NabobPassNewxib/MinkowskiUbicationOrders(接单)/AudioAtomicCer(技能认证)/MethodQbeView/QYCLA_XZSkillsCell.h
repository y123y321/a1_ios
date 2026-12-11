
#import <UIKit/UIKit.h>
@class QYCLA_SkillModel;
@class XZSkillDetailModel;

NS_ASSUME_NONNULL_BEGIN
static NSString * const resid = @"QYCLA_XZSkillsCell";

@interface QYCLA_XZSkillsCell : UITableViewCell

@property(strong, nonatomic) QYCLA_SkillModel *model;


@property(copy, nonatomic) void(^qyParm_cilkAction)(XZSkillDetailModel *model);



@end

NS_ASSUME_NONNULL_END
