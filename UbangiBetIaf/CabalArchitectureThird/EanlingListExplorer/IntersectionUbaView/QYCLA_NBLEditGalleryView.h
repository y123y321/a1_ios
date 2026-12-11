
#import <UIKit/UIKit.h>
#import "QYCLA_NBLEditInfo.h"

@protocol NBLEditGalleryViewDelegate <NSObject>

- (void)editCollectionViewDidSelectEditInfo:(QYCLA_NBLEditInfo *)editInfo;

@end


@interface QYCLA_NBLEditGalleryView : UIView

@property (nonatomic, weak) id<NBLEditGalleryViewDelegate> delegate;

- (void)showFromView:(UIView *)view;

- (void)dismiss;

@end
