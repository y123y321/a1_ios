
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"
#import "QYCLA_TitleOfNobilityBaseModel.h"

NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_TitleOfNobilityDetailVC : UIViewController<JXCategoryListContentViewDelegate>

@property (nonatomic, strong) YZETitleOfNobilityDetailModel *dataModel;

@property (nonatomic, strong) YZETitleOfNobilityMainModel *qyParm_userNobilityModel;


@end

NS_ASSUME_NONNULL_END
