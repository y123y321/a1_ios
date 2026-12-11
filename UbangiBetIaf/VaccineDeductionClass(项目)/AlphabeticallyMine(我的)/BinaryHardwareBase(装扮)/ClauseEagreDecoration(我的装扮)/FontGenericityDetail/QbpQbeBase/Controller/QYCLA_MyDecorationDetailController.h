
#import "QYCLA_ImagePickerController.h"
#import "QYCLA_MyDecorationHeaderView.h"
#import "QYCLA_MyDecorationDetailModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyDecorationDetailController : QYCLA_ImagePickerController

@property (nonatomic, weak) QYCLA_MyDecorationHeaderView *qyParm_headerView;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) UIButton *qyParm_cancleButton;
@property (nonatomic, copy) void (^qyParm_updateHandler)(void);

- (NSString *)qyFunc_category;

- (void)qyFunc_setHeaderDataWithDic:(NSDictionary *)dic;

- (void)qyFunc_getNewData;

- (void)qyFunc_previewDecorationWithModel:(QYCLA_MyDecorationDetailModel *)model;

- (void)qyParm_cancle;

- (void)qyFunc_deselectModel;
@end

NS_ASSUME_NONNULL_END
