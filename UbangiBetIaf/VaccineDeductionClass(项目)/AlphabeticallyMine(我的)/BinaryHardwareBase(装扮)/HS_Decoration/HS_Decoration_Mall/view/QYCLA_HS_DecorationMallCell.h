
#import <UIKit/UIKit.h>
#import "QYCLA_HS_DecorateConfigure.h"


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HS_DecorationMallCell : UICollectionViewCell

@property(nonatomic, strong)QYCLA_DecorationBaseModel *model;
@property(nonatomic, assign)HSDecorationCate cate;
@property(nonatomic, strong)QYCLA_NumberBaseModel *numberModel;

@end

NS_ASSUME_NONNULL_END
