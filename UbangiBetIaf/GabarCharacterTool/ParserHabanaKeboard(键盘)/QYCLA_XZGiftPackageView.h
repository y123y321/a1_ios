
#import <UIKit/UIKit.h>
#import "QYCLA_GiftClassModel.h"
NS_ASSUME_NONNULL_BEGIN

@protocol XZGiftPackageViewDelegate <NSObject>

- (void)qyFunc_didSeletedModel:(XZGiftItemBaseModel *)model;

@end

@interface XZGiftBaseCell : UICollectionViewCell

@property (strong, nonatomic) QYCLA_BUserBoxImageView *animatedImgView;

@property (strong, nonatomic) UILabel *qyParm_infoLabel;

@property (strong, nonatomic) XZGiftItemBaseModel *qyParm_baseModel;

@end


@interface QYCLA_XZGiftPackageView : UIView

@property (strong, nonatomic) QYCLA_GiftClassModel *qyParm_classModel;

@property (nonatomic, weak) id<XZGiftPackageViewDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
