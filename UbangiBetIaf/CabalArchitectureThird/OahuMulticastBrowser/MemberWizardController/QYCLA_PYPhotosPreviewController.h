//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhotosReaderController.h"
@class QYCLA_PYPhotosPreviewController;

@protocol PYPhotosPreviewControllerDelegate <NSObject>
@optional



- (void)qyParm_photosPreviewController:(QYCLA_PYPhotosPreviewController *)qyParm_previewController didImagesChanged:(NSMutableArray *)images;

@end

@interface QYCLA_PYPhotosPreviewController : QYCLA_PYPhotosReaderController




@property (nonatomic, weak) id<PYPhotosPreviewControllerDelegate> delegate;




+ (instancetype)qyParm_previewController;



- (void)qyParm_deleteImage;



- (void)close;

@end
