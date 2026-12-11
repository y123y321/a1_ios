//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhotosViewController.h"
#import "QYCLA_PYPhotosReaderController.h"
#import "QYCLA_PYPhotosPreviewController.h"
#import "QYCLA_PYPhotoBrowserConst.h"
#import "QYCLA_PYPhotoView.h"
#import "QYCLA_PYPhotoCell.h"
#import "QYCLA_PYPhotosNavigationController.h"
#import "QYCLA_PYPhotoBrowseView.h"
#import "QYCLA_PYPhotosView.h"

@interface QYCLA_PYPhotosViewController ()




@property (nonatomic, strong) QYCLA_PYPhotosReaderController *qyParm_photosReader;



@property (nonatomic, strong) QYCLA_PYPhotosPreviewController *qyParm_photosPreviewController;



@property (nonatomic, strong) NSMutableArray *images;



@property (nonatomic, strong) NSMutableArray *selectedPhotos;

@end

@implementation QYCLA_PYPhotosViewController

- (instancetype)init
{
    if (self = [super init]) {
        [self setUp];
    }
    return self;
}

- (void)setUp
{
    NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
    [center addObserver:self selector:@selector(bigImageDidClicked:) name:PYBigImageDidClikedNotification object:nil];
    [center addObserver:self selector:@selector(smallImageDidClieked:) name:PYSmallgImageDidClikedNotification object:nil];
    [center addObserver:self selector:@selector(imagePageDidChanged:) name:PYImagePageDidChangedNotification object:nil];
    [center addObserver:self selector:@selector(previewImageDidClicked:) name:PYPreviewImagesDidChangedNotification object:nil];
}

- (void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)imagePageDidChanged:(NSNotification *)notification
{
    NSDictionary *userInfo = notification.userInfo;
    QYCLA_PYPhotoView *qyParm_photoView = userInfo[PYImagePageDidChangedNotification];
    self.qyParm_photosReader.selectedPhotoView = qyParm_photoView;
}

- (void)bigImageDidClicked:(NSNotification *)notification
{
    NSDictionary *userInfo = notification.userInfo;
    QYCLA_PYPhotoView *qyParm_photoView = userInfo[PYBigImageDidClikedNotification];
    QYCLA_PYPhotosReaderController *qyParm_photosReader = [QYCLA_PYPhotosReaderController qyParm_readerController];
    qyParm_photosReader.selectedPhotoView = qyParm_photoView;
    self.qyParm_photosReader = qyParm_photosReader;
    
    QYCLA_PYPhotoBrowseView *lastWindow = userInfo[PYPhotoBrowseViewKey];
    lastWindow.qyParm_autoRotateImage = qyParm_photoView.qyParm_photosView.qyParm_autoRotateImage && lastWindow.qyParm_autoRotateImage;
    if (!lastWindow) {
        lastWindow = [[QYCLA_PYPhotoBrowseView alloc] initWithFrame:CGRectMake(0, 0, PYScreenW, PYScreenH)];
    }
    
    lastWindow.rootViewController = qyParm_photosReader;
    
    lastWindow.windowLevel = UIWindowLevelAlert;
    [self.qyParm_photosReader showPhotosToWindow:lastWindow];
}

- (void)smallImageDidClieked:(NSNotification *)notification
{
    NSIndexPath *indexPath = [[self.qyParm_photosReader.collectionView indexPathsForVisibleItems] firstObject];
    QYCLA_PYPhotoCell *selectedCell = (QYCLA_PYPhotoCell *)[self.qyParm_photosReader.collectionView cellForItemAtIndexPath:indexPath];
    self.qyParm_photosReader.selectedPhotoView.qyParm_windowView = selectedCell.qyParm_photoView;
    [self.qyParm_photosReader qyParm_hiddenPhoto];
    self.qyParm_photosReader = nil;
}

- (void)previewImageDidClicked:(NSNotification *)notification
{
    NSDictionary *userInfo = notification.userInfo;
    QYCLA_PYPhotoView *qyParm_photoView = userInfo[PYPreviewImagesDidChangedNotification];
    QYCLA_PYPhotosPreviewController *photosPreviewVc = [QYCLA_PYPhotosPreviewController qyParm_previewController];
    self.qyParm_photosPreviewController = photosPreviewVc;
    photosPreviewVc.selectedPhotoView = qyParm_photoView;
    QYCLA_PYPhotosNavigationController *nav = [[QYCLA_PYPhotosNavigationController alloc] initWithRootViewController:photosPreviewVc];
    [self.navigationController pushViewController:photosPreviewVc animated:YES];
    UIViewController *presentFromVc = [UIApplication sharedApplication].keyWindow.rootViewController.presentedViewController;
    if (!presentFromVc) { 
        presentFromVc = [UIApplication sharedApplication].keyWindow.rootViewController;
    }
    [presentFromVc presentViewController:nav animated:YES completion:nil];
    
    QYCLA_PYPhotosView *qyParm_photosView = qyParm_photoView.qyParm_photosView;
    if ([qyParm_photosView.delegate respondsToSelector:@selector(qyParm_photosView:didPreviewImagesWithPreviewControlelr:)]) {
        [qyParm_photosView.delegate qyParm_photosView:qyParm_photosView didPreviewImagesWithPreviewControlelr:self.qyParm_photosPreviewController];
    }
}

@end
