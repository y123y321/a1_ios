
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_EditAlbumModel;
@interface QYCLA_EditAlbumCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *qyParm_photoImageView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_EditAlbumModel *)model;

@end

NS_ASSUME_NONNULL_END
