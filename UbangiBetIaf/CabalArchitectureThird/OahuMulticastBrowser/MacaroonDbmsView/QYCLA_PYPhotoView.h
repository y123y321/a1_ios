//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import <UIKit/UIKit.h>
#import "UIView+NewTT_PYExtension.h"

#if __has_include(<FLAnimatedImage/QYCLA_FLAnimatedImageView.h>)
#import <FLAnimatedImage/QYCLA_FLAnimatedImageView.h>
#else
#import "QYCLA_FLAnimatedImageView.h"
#endif

@class QYCLA_PYPhoto, QYCLA_PYPhotoCell, QYCLA_PYPhotosView, QYCLA_PYProgressView, QYCLA_PYPhotoView;

@protocol PYPhotoViewDelegate <NSObject>

@optional
- (void)qyParm_didSingleClick:(QYCLA_PYPhotoView *)qyParm_photoView; 
- (void)qyParm_didLongPress:(QYCLA_PYPhotoView *)qyParm_photoView;   
- (void)qyParm_didDeletePhotoView:(QYCLA_PYPhotoView *)qyParm_photoView; 

@end

@interface QYCLA_PYPhotoView : QYCLA_FLAnimatedImageView

@property (nonatomic, weak) id<PYPhotoViewDelegate> delegate;




@property (nonatomic, strong) QYCLA_PYPhoto *photo;



@property (nonatomic, copy) NSArray<QYCLA_PYPhoto *> *qyParm_photos;



@property (nonatomic, strong) NSMutableArray<UIImage *> *images;




@property (nonatomic, assign) BOOL qyParm_isBig;



@property (nonatomic, assign) BOOL qyParm_isPreview;



@property (nonatomic, assign) CGRect qyParm_orignalFrame;



@property (nonatomic, assign) CGFloat scale;



@property (nonatomic, assign, getter=isRotationGesture) BOOL qyParm_rotationGesture;




@property (nonatomic, strong) QYCLA_PYPhotoView *qyParm_windowView;



@property (nonatomic, weak) QYCLA_PYPhotosView *qyParm_photosView;



@property (nonatomic, weak) QYCLA_PYPhotoCell *qyParm_photoCell;



@property (weak, nonatomic) QYCLA_PYProgressView *progressView;



@property (nonatomic, weak) UIImageView *qyParm_loadFailureView;



@property (nonatomic, assign) BOOL qyParm_hideDeleteView;

- (void)imageDidPinch:(UIPinchGestureRecognizer *)pinch;
- (void)qyParm_photoDidRotation:(UIRotationGestureRecognizer *)qyParm_rotation;
- (void)imageDidClicked:(UITapGestureRecognizer *)sender;

@end
