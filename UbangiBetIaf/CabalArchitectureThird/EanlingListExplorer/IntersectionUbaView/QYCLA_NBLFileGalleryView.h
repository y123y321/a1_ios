
#import <UIKit/UIKit.h>

@protocol NBLFileGalleryViewDelegate <NSObject>

- (void)collectionViewDidSelectItemAtIndexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_NBLFileGalleryView : UIView

@property (nonatomic, weak) id<NBLFileGalleryViewDelegate> delegate;

@property (nonatomic, assign, getter=isEditing) BOOL editing;

- (void)reloadDataWithDataSource:(NSArray *)dataSource;

- (void)clearDirtyData;

@end
