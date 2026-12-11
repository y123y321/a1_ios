
#import <UIKit/UIKit.h>
#import "QYCLA_AddPhotoModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_AddPhotoCell : UICollectionViewCell

@property (nonatomic, copy) void (^qyParm_deleteHandler)(void);

- (void)qyFunc_setCellDataWithModel:(QYCLA_AddPhotoModel *)model;
@end

NS_ASSUME_NONNULL_END
