
#import "KIKIBaseVC.h"
#import "JXCategoryListContainerView.h"
@class WSkillHomeCategoryModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BaseWebVC : KIKIBaseVC<JXCategoryListContentViewDelegate>

@property (strong, nonatomic) WSkillHomeCategoryModel *model;

@end

NS_ASSUME_NONNULL_END
