//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import <UIKit/UIKit.h>
#import "QYCLA_PYPhotoBrowserConst.h"

@class QYCLA_PYPhotoView, QYCLA_PYPhotosView, QYCLA_PYPhotosPreviewController, QYCLA_PYPhoto;

typedef NS_ENUM(NSInteger, PYPhotosViewLayoutType) { 
    PYPhotosViewLayoutTypeFlow = 0, 
    PYPhotosViewLayoutTypeLine = 1  
};

typedef NS_ENUM(NSInteger, PYPhotosViewState) { 
    PYPhotosViewStateWillCompose = 0,   
    PYPhotosViewStateDidCompose = 1     
};

typedef NS_ENUM(NSInteger, PYPhotosViewPageType) { 
    PYPhotosViewPageTypeControll = 0, 
    PYPhotosViewPageTypeLabel = 1  
};

@protocol PYPhotosViewDelegate <NSObject, UIScrollViewDelegate>

@optional



- (void)qyParm_photosView:(QYCLA_PYPhotosView *)qyParm_photosView didAddImageClickedWithImages:(NSMutableArray *)images;




- (void)qyParm_photosView:(QYCLA_PYPhotosView *)qyParm_photosView didDeleteImageIndex:(NSInteger)imageIndex;




- (void)qyParm_photosView:(QYCLA_PYPhotosView *)qyParm_photosView didPreviewImagesWithPreviewControlelr:(QYCLA_PYPhotosPreviewController *)previewControlelr;




- (void)qyParm_photosView:(QYCLA_PYPhotosView *)qyParm_photosView willShowWithPhotos:(NSArray<QYCLA_PYPhoto *> *)qyParm_photos index:(NSInteger)index;



- (void)qyParm_photosView:(QYCLA_PYPhotosView *)qyParm_photosView didShowWithPhotos:(NSArray<QYCLA_PYPhoto *> *)qyParm_photos index:(NSInteger)index;



- (void)qyParm_photosView:(QYCLA_PYPhotosView *)qyParm_photosView willHiddenWithPhotos:(NSArray<QYCLA_PYPhoto *> *)qyParm_photos index:(NSInteger)index;



- (void)qyParm_photosView:(QYCLA_PYPhotosView *)qyParm_photosView didHiddenWithPhotos:(NSArray<QYCLA_PYPhoto *> *)qyParm_photos index:(NSInteger)index;

@end

@interface QYCLA_PYPhotosView : UIScrollView




@property (nonatomic, weak) id<PYPhotosViewDelegate> delegate;




@property (nonatomic, strong) UIImage *placeholderImage;



@property (nonatomic, strong) UIImage *qyParm_addImageButtonImage;



@property (nonatomic, copy) NSArray<QYCLA_PYPhoto *> *qyParm_photos;



@property (nonatomic, copy) NSArray<NSString *> *qyParm_thumbnailUrls;



@property (nonatomic, copy) NSArray<NSString *> *qyParm_originalUrls;



@property (nonatomic, strong) NSMutableArray *images;




@property (nonatomic, assign) PYPhotosViewState qyParm_photosState;



@property (nonatomic, assign) BOOL qyParm_hideDeleteView;



@property (nonatomic, assign) PYPhotosViewLayoutType qyParm_layoutType;



@property (nonatomic, assign) PYPhotosViewPageType qyParm_pageType;



@property (nonatomic, assign) BOOL qyParm_hiddenPageControl;




@property (nonatomic, assign) CGFloat qyParm_photoMargin;



@property (nonatomic, assign) CGFloat qyParm_photoWidth;



@property (nonatomic, assign) CGFloat qyParm_photoHeight;




@property (nonatomic, assign) NSInteger qyParm_photosMaxCol;



@property (nonatomic, assign) NSInteger imagesMaxCountWhenWillCompose;



@property (nonatomic, assign) BOOL qyParm_oneImageFullFrame;



@property (nonatomic, assign) BOOL qyParm_replaceThumbnailWhenOriginalDownloaded;




@property (nonatomic, assign) BOOL qyParm_autoRotateImage;



@property (nonatomic, assign) BOOL qyParm_autoLayoutWithWeChatSytle;



@property (nonatomic, assign) BOOL qyParm_autoSetPhotoState;




@property (nonatomic, assign) CGFloat showDuration;



@property (nonatomic, assign) CGFloat qyParm_hiddenDuration;




+ (instancetype)qyParm_photosView;



+ (instancetype)qyParm_photosViewWithThumbnailUrls:(NSArray<NSString *> *)qyParm_thumbnailUrls qyParm_originalUrls:(NSArray<NSString *> *)qyParm_originalUrls;



+ (instancetype)qyParm_photosViewWithImages:(NSMutableArray<UIImage *> *)images;




+ (instancetype)qyParm_photosViewWithThumbnailUrls:(NSArray<NSString *> *)qyParm_thumbnailUrls qyParm_originalUrls:(NSArray<NSString *> *)qyParm_originalUrls qyParm_layoutType:(PYPhotosViewLayoutType)type;




+ (instancetype)qyParm_photosViewWithThumbnailUrls:(NSArray<NSString *> *)qyParm_thumbnailUrls qyParm_originalUrls:(NSArray<NSString *> *)qyParm_originalUrls qyParm_photosMaxCol:(NSInteger)maxCol;




- (CGSize)qyParm_sizeWithPhotoCount:(NSInteger)count qyParm_photosState:(NSInteger)state;




- (void)reloadDataWithImages:(NSMutableArray *)images;



- (void)qyParm_refreshContentSizeWithPhotoCount:(NSInteger)photoCount;

@end
