
#import <UIKit/UIKit.h>
#import "QYCLA_SkillSharingHomeModel.h"
NS_ASSUME_NONNULL_BEGIN

static NSString * const resid2 = @"QYCLA_YZESkillSharingEvaluateCell";

@interface QYCLA_YZESkillSharingEvaluateCell : UITableViewCell

- (void)setDataModel:(YZESkillSharingCategoryUserEvaluateModel *)model refreshCellBlock:(void (^)(void))block;

@end

NS_ASSUME_NONNULL_END
