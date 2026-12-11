
#import "QYCLA_DefaultPageController.h"
#import "JXCategoryListContainerView.h"
NS_ASSUME_NONNULL_BEGIN

@class QYCLA_NumberBaseModel;
@interface QYCLA_NumberBaseController : QYCLA_DefaultPageController<JXCategoryListContentViewDelegate>

- (NSString *)qyFunc_category;

- (void)qyFunc_buyNumerWithModel:(QYCLA_NumberBaseModel *)model;

- (void)qyFunc_deselectModel;
@end

NS_ASSUME_NONNULL_END
