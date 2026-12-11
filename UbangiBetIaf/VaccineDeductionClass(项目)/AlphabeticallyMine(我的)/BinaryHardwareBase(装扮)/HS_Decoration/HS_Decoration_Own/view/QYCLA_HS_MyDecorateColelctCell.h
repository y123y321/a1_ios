
#import <UIKit/UIKit.h>
#import "QYCLA_HS_DecorateConfigure.h"
#import "QYCLA_MyDecorationDetailModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HS_MyDecorateColelctCell : UICollectionViewCell

@property(nonatomic, strong)QYCLA_MyDecorationDetailModel *model;

@property(nonatomic, copy)NSString *currentDecorationId;

@property(nonatomic, copy)DecorationEffectiveConfirmBlock effectiveConfirm;

@end

NS_ASSUME_NONNULL_END
