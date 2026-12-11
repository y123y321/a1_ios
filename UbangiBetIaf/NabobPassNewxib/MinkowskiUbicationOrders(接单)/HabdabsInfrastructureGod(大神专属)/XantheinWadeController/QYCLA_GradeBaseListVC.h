
#import "KIKIBaseVC.h"
#import "JXCategoryListContainerView.h"

@class XZTechnicianUserLevelModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GradeBaseListVC : KIKIBaseVC<JXCategoryListContentViewDelegate>

@property (strong, nonatomic) XZTechnicianUserLevelModel *headerModel;

@property (strong, nonatomic) NSArray *datas;

@end

NS_ASSUME_NONNULL_END
