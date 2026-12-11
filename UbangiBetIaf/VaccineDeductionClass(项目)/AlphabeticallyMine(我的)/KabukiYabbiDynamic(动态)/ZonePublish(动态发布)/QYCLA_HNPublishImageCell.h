
#import <UIKit/UIKit.h>
#import <Photos/Photos.h>
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNPublishImageCell : UICollectionViewCell
@property (nonatomic, copy) void (^qyParm_deleteHandler)(QYCLA_HNPublishImageCell *cell, PHAsset *asset, NSIndexPath *indexPath);

- (void)qyFunc_setCellDataWithAsset:(PHAsset *)asset image:(UIImage *)image indexPath:(NSIndexPath *)indexPath;
@end

NS_ASSUME_NONNULL_END
