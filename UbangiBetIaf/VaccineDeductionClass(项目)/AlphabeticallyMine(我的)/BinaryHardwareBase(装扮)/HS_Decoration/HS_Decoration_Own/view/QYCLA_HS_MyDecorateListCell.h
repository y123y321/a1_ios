
#import <UIKit/UIKit.h>
#import "QYCLA_MyDecorationDetailModel.h"
#import "QYCLA_HS_DecorateConfigure.h"

NS_ASSUME_NONNULL_BEGIN



@interface QYCLA_HS_MyDecorateListCell : UITableViewCell

@property(nonatomic, strong)QYCLA_MyDecorationDetailModel *model;

@property(nonatomic, copy)NSString *currentDecorationId;

@property(nonatomic, copy)DecorationEffectiveConfirmBlock effectiveConfirm;



@end

NS_ASSUME_NONNULL_END
