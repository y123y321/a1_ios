
#import <UIKit/UIKit.h>
#import "QYCLA_AddPhotoModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PhotoCell : UICollectionViewCell

@property (copy, nonatomic) void(^delAction)(QYCLA_AddPhotoModel *editModel);

@property (strong, nonatomic) QYCLA_AddPhotoModel *photoModel;

@property (strong, nonatomic) UIImageView *delImgV;

@end

NS_ASSUME_NONNULL_END
