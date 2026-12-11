//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhotoBrowseView.h"
#import "QYCLA_PYPhotosView.h"
#import "QYCLA_PYPhoto.h"
#import "QYCLA_PYPhotoView.h"
#import "QYCLA_PYProgressView.h"
#import "QYCLA_FLAnimatedImage.h"


@interface QYCLA_PYPhotoBrowseView ()

@end

@implementation QYCLA_PYPhotoBrowseView

- (instancetype)init
{
    if (self = [super init]) {
        self.showDuration = 0.5;
        self.qyParm_hiddenDuration = 0.5;
        self.qyParm_autoRotateImage = YES;
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    if (self = [super initWithFrame:frame]) {
        self.showDuration = 0.5;
        self.qyParm_hiddenDuration = 0.5;
        self.qyParm_autoRotateImage = YES;
    }
    return self;
}

- (void)setDelegate:(id<PYPhotoBrowseViewDelegate>)delegate
{
    if (!_delegate) { 
        _delegate = delegate;
    }
}

- (void)show
{
    if ([self.dataSource respondsToSelector:@selector(imagesForBrowse)]) {
        self.images = [self.dataSource imagesForBrowse];
    } else if ([self.dataSource respondsToSelector:@selector(imagesURLForBrowse)]) {
        self.imagesURL = [self.dataSource imagesURLForBrowse];
    }
    if ([self.dataSource respondsToSelector:@selector(qyParm_frameFormWindow)]) {
        self.qyParm_frameFormWindow = [self.dataSource qyParm_frameFormWindow];
    }
    if ([self.dataSource respondsToSelector:@selector(currentIndex)]) {
        self.currentIndex = [self.dataSource currentIndex];
    }
    
    QYCLA_PYPhotosView *qyParm_photosView = [QYCLA_PYPhotosView qyParm_photosView];
    self.qyParm_photosView = qyParm_photosView;
    qyParm_photosView.showDuration = self.showDuration;
    qyParm_photosView.qyParm_hiddenDuration = self.qyParm_hiddenDuration;
    qyParm_photosView.placeholderImage = self.placeholderImage;
    qyParm_photosView.qyParm_hiddenPageControl = self.qyParm_hiddenPageControl;
    
    NSMutableArray *photosM = [NSMutableArray array];
    NSInteger imagesCount = self.images.count > 0 ? self.images.count : self.imagesURL.count;
    for (int i = 0; i < imagesCount; i++)
    {
        QYCLA_PYPhoto *photo = [[QYCLA_PYPhoto alloc] init];
        if (self.images.count > 0) { 
            photo.qyParm_originalImage = self.images[i];
            photo.qyParm_originalSize = CGSizeMake(PYScreenW, PYScreenW * photo.qyParm_originalImage.size.height / photo.qyParm_originalImage.size.width);
        } else { 
            photo.qyParm_thumbnail_pic = self.qyParm_thumbnailImagesURL[i];
            photo.qyParm_original_pic = self.imagesURL[i];
        }
        [photosM addObject:photo];
    }
    qyParm_photosView.qyParm_photos = photosM;
    
    QYCLA_PYPhotoView *selectedPhotoView = qyParm_photosView.subviews[self.currentIndex];
    NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    for (QYCLA_PYPhotoView *qyParm_photoView in self.qyParm_photosView.subviews) {
        qyParm_photoView.qyParm_orignalFrame = qyParm_photoView.frame;
    }
    userInfo[PYBigImageDidClikedNotification] = selectedPhotoView;
    userInfo[PYPhotoBrowseViewKey] = self;
    NSNotification *notification = [[NSNotification alloc] initWithName:PYBigImageDidClikedNotification object:self.qyParm_photosView userInfo:userInfo];
    [center postNotification:notification];
}

- (void)setQyParm_sourceImgageViews:(NSArray<UIImageView *> *)qyParm_sourceImgageViews
{
    _qyParm_sourceImgageViews = [qyParm_sourceImgageViews copy];
    NSMutableArray *images = [NSMutableArray array];
    for (UIImageView *qyParm_imgView in qyParm_sourceImgageViews) {
        [images addObject:qyParm_imgView.image];
    }
    self.images = images;
}

- (void)hidden
{
    if ([self.dataSource respondsToSelector:@selector(qyParm_frameToWindow)]) {
        self.qyParm_frameToWindow = [self.dataSource qyParm_frameToWindow];
    }
    QYCLA_PYPhotoView *selectedPhotoView = self.qyParm_photosView.subviews[self.currentIndex];
    NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    userInfo[PYSmallgImageDidClikedNotification] = selectedPhotoView;
    NSNotification *notification = [[NSNotification alloc] initWithName:PYSmallgImageDidClikedNotification object:self.qyParm_photosView userInfo:userInfo];
    [center postNotification:notification];
}

- (void)qyParm_didSingleClick:(QYCLA_PYPhotoView *)qyParm_photoView
{
    if ([self.delegate respondsToSelector:@selector(qyParm_photoBrowseView:didSingleClickedImage:index:)]) {
        [self.delegate qyParm_photoBrowseView:self didSingleClickedImage:qyParm_photoView.image index:qyParm_photoView.tag];
        return;
    }
    
    NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    userInfo[PYSmallgImageDidClikedNotification] = qyParm_photoView;
    NSNotification *notification = [[NSNotification alloc] initWithName:PYSmallgImageDidClikedNotification object:self.qyParm_photosView userInfo:userInfo];
    [center postNotification:notification];
    
    qyParm_photoView.qyParm_loadFailureView.hidden = YES;
    [qyParm_photoView.progressView removeFromSuperview];
}

- (void)qyParm_didLongPress:(QYCLA_PYPhotoView *)qyParm_photoView
{
    if ([self.delegate respondsToSelector:@selector(qyParm_photoBrowseView:didLongPressImage:index:)]) {
        [self.delegate qyParm_photoBrowseView:self didLongPressImage:qyParm_photoView.image index:qyParm_photoView.tag];
    }
}

@end
