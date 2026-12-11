
#import <UIKit/UIKit.h>
#import "QYCLA_NBLFileInfo.h"

@protocol NBLFileGalleryItemCellDelegate <NSObject>

- (void)didSelectCellAtIndexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_NBLFileGalleryItemCell : UICollectionViewCell

@property (nonatomic, assign) BOOL qyParm_buttonHidden;

@property (nonatomic, assign) BOOL qyParm_buttonSelected;

@property (nonatomic, strong) NSIndexPath *indexPath;

@property (nonatomic, weak) id<NBLFileGalleryItemCellDelegate> delegate;

- (void)updateCellWithFileInfo:(QYCLA_NBLFileInfo *)fileInfo;

@end
