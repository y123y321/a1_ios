//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import <UIKit/UIKit.h>

@class QYCLA_PYPhotoView, QYCLA_PYPhotosView, QYCLA_PYPhotoBrowseView;

@interface QYCLA_PYPhotosReaderController : UICollectionViewController




+ (instancetype)qyParm_readerController;




- (void)showPhotosToWindow:(QYCLA_PYPhotoBrowseView *)window;



- (void)qyParm_hiddenPhoto;




@property (nonatomic, weak) QYCLA_PYPhotoView *selectedPhotoView;



@property (nonatomic, weak) QYCLA_PYPhotoView *qyParm_beginView;

@end
