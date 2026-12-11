
#import "QYCLA_DefaultPageController.h"
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_DecorationBaseModel;
@interface QYCLA_DecorationBaseController : QYCLA_DefaultPageController<JXCategoryListContentViewDelegate>

- (NSString *)qyFunc_category;
@property (nonatomic, copy) NSString *qyParm_buy_category;

- (void)qyFunc_previewDecorationWithModel:(QYCLA_DecorationBaseModel *)model;

- (void)qyFunc_deselectModel;
@end

NS_ASSUME_NONNULL_END
