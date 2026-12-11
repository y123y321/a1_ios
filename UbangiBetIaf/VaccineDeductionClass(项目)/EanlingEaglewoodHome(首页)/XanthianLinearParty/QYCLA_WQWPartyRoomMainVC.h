
#import "QYCLA_TabBarBaseController.h"
#import "JXCategoryView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWPartyRoomMainVC : UIViewController<JXCategoryListContentViewDelegate>
@property (nonatomic,strong) JXCategoryListContainerView *listContainerView;
@property (nonatomic, strong) NSMutableArray *qyParm_categoryArr;
@property (nonatomic, copy) BlockPVoid pushToVc;
@end

NS_ASSUME_NONNULL_END
