
#import "QYCLA_TabBarBaseController.h"
#import "JXCategoryView.h"

NS_ASSUME_NONNULL_BEGIN

@interface WQWLiveCategoryTypeModel : NSObject

@property (nonatomic, copy) NSString *category_id;
@property (nonatomic, copy) NSString *category_name;
@end


@interface QYCLA_WQWLiveMainVC2 : QYCLA_TabBarBaseController <JXCategoryListContentViewDelegate>

@end

NS_ASSUME_NONNULL_END
