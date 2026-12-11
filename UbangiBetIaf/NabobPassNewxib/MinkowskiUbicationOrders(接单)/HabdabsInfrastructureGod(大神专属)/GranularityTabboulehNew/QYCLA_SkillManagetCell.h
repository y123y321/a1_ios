
#import <UIKit/UIKit.h>

@class XZOrderSkillPriceModel;
NS_ASSUME_NONNULL_BEGIN
static NSString * const resid = @"QYCLA_SkillManagetCell";

@interface QYCLA_SkillManagetCell : UITableViewCell

@property (copy, nonatomic) void(^priceAciton)(XZOrderSkillPriceModel *skillModel);
@property (copy, nonatomic) void(^otherAction)(XZOrderSkillPriceModel *skillModel);
@property (copy, nonatomic) void(^selectAction)(XZOrderSkillPriceModel *skillModel,BOOL isOn);

@property (strong, nonatomic) XZOrderSkillPriceModel *skillModel;

@end

NS_ASSUME_NONNULL_END
