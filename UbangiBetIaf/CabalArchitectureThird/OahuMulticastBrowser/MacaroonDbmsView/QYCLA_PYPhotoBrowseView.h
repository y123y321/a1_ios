//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import <UIKit/UIKit.h>
@class QYCLA_PYPhotoBrowseView;
#import "QYCLA_PYPhotoView.h"

@protocol PYPhotoBrowseViewDelegate <NSObject>

@optional




- (void)qyParm_photoBrowseView:(QYCLA_PYPhotoBrowseView *)qyParm_photoBrowseView willShowWithImages:(NSArray *)images index:(NSInteger)index;



- (void)qyParm_photoBrowseView:(QYCLA_PYPhotoBrowseView *)qyParm_photoBrowseView didShowWithImages:(NSArray *)images index:(NSInteger)index;



- (void)qyParm_photoBrowseView:(QYCLA_PYPhotoBrowseView *)qyParm_photoBrowseView willHiddenWithImages:(NSArray *)images index:(NSInteger)index;



- (void)qyParm_photoBrowseView:(QYCLA_PYPhotoBrowseView *)qyParm_photoBrowseView didHiddenWithImages:(NSArray *)images index:(NSInteger)index;



- (void)qyParm_photoBrowseView:(QYCLA_PYPhotoBrowseView *)qyParm_photoBrowseView didSingleClickedImage:(UIImage *)image index:(NSInteger)index;



- (void)qyParm_photoBrowseView:(QYCLA_PYPhotoBrowseView *)qyParm_photoBrowseView didLongPressImage:(UIImage *)image index:(NSInteger)index;

@end

@protocol PYPhotoBrowseViewDataSource <NSObject>

@optional



- (NSArray<UIImage *> *)imagesForBrowse;


- (NSArray<NSString *> *)imagesURLForBrowse;




- (NSInteger)currentIndex;




- (CGRect)qyParm_frameFormWindow;




- (CGRect)qyParm_frameToWindow;

@end


@interface QYCLA_PYPhotoBrowseView  : UIWindow <PYPhotoViewDelegate>




@property (nonatomic, weak) id<PYPhotoBrowseViewDelegate> delegate;



@property (nonatomic, weak) id<PYPhotoBrowseViewDataSource> dataSource;




@property (nonatomic, copy) NSArray<UIImage *> *images;




@property (nonatomic, copy) NSArray<NSString *> *imagesURL;



@property (nonatomic, copy) NSArray<NSString *> *qyParm_thumbnailImagesURL;




@property (nonatomic, copy) NSArray<UIImageView *> *qyParm_sourceImgageViews;




@property (nonatomic, strong) UIImage *placeholderImage;



@property (nonatomic, assign) BOOL qyParm_hiddenPageControl;




@property (nonatomic, assign) NSInteger currentIndex;




@property (nonatomic, assign) CGRect qyParm_frameFormWindow;



@property (nonatomic, strong) UIView *showFromView;




@property (nonatomic, assign) CGRect qyParm_frameToWindow;



@property (nonatomic, strong) UIView *qyParm_hiddenToView;




@property (nonatomic, assign) CGFloat showDuration;



@property (nonatomic, assign) CGFloat qyParm_hiddenDuration;




@property (nonatomic, assign) BOOL qyParm_autoRotateImage;




@property (nonatomic, strong) QYCLA_PYPhotosView *qyParm_photosView;




- (void)show;




- (void)hidden;

@end
