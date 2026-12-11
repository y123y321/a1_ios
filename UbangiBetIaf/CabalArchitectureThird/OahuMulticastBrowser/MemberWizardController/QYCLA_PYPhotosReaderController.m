//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhotosReaderController.h"
#import "QYCLA_PYPhotosView.h"
#import "QYCLA_PYPhotoView.h"
#import "QYCLA_PYPhoto.h"
#import "QYCLA_PYPhotoCell.h"
#import "QYCLA_PYPhotoBrowserConst.h"
#import "QYCLA_PYProgressView.h"
#import <SDWebImage/SDWebImage.h>
#import "QYCLA_PYPhotoBrowseView.h"
#define PYVertical (ABS(acosf(self.window.transform.a) - M_PI_2) < 0.01 || ABS(acosf(self.window.transform.a) - M_PI_2 * 3) < 0.01)

@interface QYCLA_PYPhotosReaderController () <UICollectionViewDelegateFlowLayout>




@property (nonatomic, strong) QYCLA_PYPhotoBrowseView *window;




@property (nonatomic, strong) UIPageControl *pageControl;



@property (nonatomic, strong) UILabel *qyParm_pageLabel;




@property (nonatomic, strong) NSMutableArray *indexPaths;



@property (nonatomic, assign) UIDeviceOrientation orientation;




@property (nonatomic, assign, getter=isRotationg) BOOL qyParm_rotating;



@property (nonatomic, assign, getter=isScaling) BOOL qyParm_scaling;



@property (nonatomic, assign) BOOL qyParm_dragging;

@end

@implementation QYCLA_PYPhotosReaderController

- (UIPageControl *)pageControl
{
    if (!_pageControl) {
        UIPageControl *pageControl = [[UIPageControl alloc] init];
        _pageControl = pageControl;
        _pageControl.qyParm_py_width = self.view.qyParm_py_width;
        _pageControl.qyParm_py_y = self.view.qyParm_py_height - 30;
    }
    _pageControl.hidden = self.selectedPhotoView.qyParm_photosView.qyParm_hiddenPageControl || self.selectedPhotoView.qyParm_photosView.qyParm_pageType == PYPhotosViewPageTypeLabel || _pageControl.numberOfPages > 9 || _pageControl.numberOfPages < 2;
    self.qyParm_pageLabel.text = [NSString stringWithFormat:kHMD("%zd / %zd"), _pageControl.currentPage + 1, _pageControl.numberOfPages];

    return _pageControl;
}

- (UILabel *)qyParm_pageLabel
{
    if (!_qyParm_pageLabel) {
        UILabel *qyParm_pageLabel = [[UILabel alloc] init];
        qyParm_pageLabel.qyParm_py_height = 44;
        qyParm_pageLabel.qyParm_py_width = self.view.qyParm_py_width;
        qyParm_pageLabel.qyParm_py_y = self.view.qyParm_py_height - 54;
        qyParm_pageLabel.font = [UIFont boldSystemFontOfSize:16];
        qyParm_pageLabel.textColor = [UIColor whiteColor];
        qyParm_pageLabel.textAlignment = NSTextAlignmentCenter;
        _qyParm_pageLabel = qyParm_pageLabel;
    }
    _qyParm_pageLabel.hidden = self.selectedPhotoView.qyParm_photosView.qyParm_hiddenPageControl || (self.selectedPhotoView.qyParm_photosView.qyParm_pageType == PYPhotosViewPageTypeControll && _pageControl.numberOfPages < 10);
    return _qyParm_pageLabel;
}

- (NSMutableArray *)indexPaths
{
    if (!_indexPaths) {
        _indexPaths = [NSMutableArray array];
    }
    return _indexPaths;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self.collectionView registerClass:[QYCLA_PYPhotoCell class] forCellWithReuseIdentifier:PYPhotoCellReuseIdentifier];
    self.collectionView.pagingEnabled = YES;
    self.collectionView.qyParm_py_size = CGSizeMake(self.view.qyParm_py_width, self.view.qyParm_py_height);
    CGFloat lineSpacing = ((UICollectionViewFlowLayout *)self.collectionViewLayout).minimumLineSpacing;
    self.collectionView.qyParm_py_width += lineSpacing;
    self.collectionView.contentInset = UIEdgeInsetsMake(0, 0, 0, lineSpacing);

    self.collectionView.showsHorizontalScrollIndicator = NO;
    self.collectionView.showsVerticalScrollIndicator = NO;
    self.collectionView.contentOffset = CGPointMake(self.selectedPhotoView.tag * self.collectionView.qyParm_py_width, 0);
}

+ (instancetype)qyParm_readerController
{
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.minimumLineSpacing = PYPreviewPhotoSpacing;
    layout.minimumInteritemSpacing = 0;
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    QYCLA_PYPhotosReaderController *readerVc = [[QYCLA_PYPhotosReaderController alloc] initWithCollectionViewLayout:layout];
    readerVc.qyParm_dragging = NO;
    return readerVc;
}

- (void)showPhotosToWindow:(QYCLA_PYPhotoBrowseView *)window
{
    if ([window.delegate respondsToSelector:@selector(qyParm_photoBrowseView:willShowWithImages:index:)]) {
        [window.delegate qyParm_photoBrowseView:window willShowWithImages:window.images index:window.currentIndex];
    }
    QYCLA_PYPhotosView *qyParm_photosView = self.selectedPhotoView.qyParm_photosView;
    if ([qyParm_photosView.delegate respondsToSelector:@selector(qyParm_photosView:willShowWithPhotos:index:)]) {
        [qyParm_photosView.delegate qyParm_photosView:qyParm_photosView willShowWithPhotos:qyParm_photosView.qyParm_photos index:self.selectedPhotoView.tag];
    }
    
    self.window = window;
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(deviceOrientationDidChange) name:UIDeviceOrientationDidChangeNotification object:nil];;
    
    self.view.hidden = YES;
    window.hidden = NO;
    window.backgroundColor = [UIColor blackColor];
    
    QYCLA_PYPhotoView *copyView = [[QYCLA_PYPhotoView alloc] init];
    copyView.image = self.selectedPhotoView.image;
    copyView.frame = [[self.selectedPhotoView superview] convertRect:self.selectedPhotoView.qyParm_orignalFrame toView:window];
    if (self.window.qyParm_sourceImgageViews.count > 0) { 
        UIImageView *qyParm_imgView = self.window.qyParm_sourceImgageViews[self.window.currentIndex];
        copyView.frame = [[qyParm_imgView superview] convertRect:qyParm_imgView.frame toView:window];
    }
    
    if (self.window.showFromView) {
        copyView.frame = [[self.window.showFromView superview] convertRect:self.window.showFromView.frame toView:window];
    }
    if (!CGRectEqualToRect(self.window.qyParm_frameFormWindow, CGRectZero)) {
        copyView.frame = self.window.qyParm_frameFormWindow;
    }
    [window addSubview:copyView];
    self.qyParm_beginView = copyView;
    
    CGSize imageSize = self.selectedPhotoView.image.size;
    self.pageControl.numberOfPages = self.selectedPhotoView.qyParm_photos.count;
    self.pageControl.currentPage = self.selectedPhotoView.tag;
    
    self.collectionView.alpha = 0.0;
    
    [UIView animateWithDuration:self.selectedPhotoView.qyParm_photosView.showDuration animations:^{
        self.qyParm_scaling = YES;
        copyView.qyParm_py_width = self.collectionView.qyParm_py_width - ((UICollectionViewFlowLayout *)self.collectionViewLayout).minimumLineSpacing;
        copyView.qyParm_py_height = imageSize.width == 0 ? copyView.qyParm_py_width : (PYScreenW * imageSize.height / imageSize.width);
        copyView.center = CGPointMake(PYScreenW * 0.5, PYScreenH * 0.5);
        self.collectionView.alpha = 1.0;
    } completion:^(BOOL finished) {
        self.qyParm_scaling = NO;
        copyView.hidden = YES;
        window.backgroundColor = [UIColor clearColor];
        self.view.hidden = NO;
        [self.view addSubview:self.pageControl];
        [self.view addSubview:self.qyParm_pageLabel];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self deviceOrientationDidChange]; 
        });
        if ([self.window.delegate respondsToSelector:@selector(qyParm_photoBrowseView:didShowWithImages:index:)]) {
            [self.window.delegate qyParm_photoBrowseView:self.window didShowWithImages:self.window.images index:self.pageControl.currentPage];
        }
        if ([qyParm_photosView.delegate respondsToSelector:@selector(qyParm_photosView:didShowWithPhotos:index:)]) {
            [qyParm_photosView.delegate qyParm_photosView:qyParm_photosView didShowWithPhotos:qyParm_photosView.qyParm_photos index:self.selectedPhotoView.tag];
        }
    }];
    
    self.pageControl.hidden = self.selectedPhotoView.qyParm_photosView.qyParm_hiddenPageControl || self.pageControl.numberOfPages < 2;
}

- (void)dealloc
{
    [self.window.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    
    if (self.selectedPhotoView.qyParm_photosView.qyParm_photosState == PYPhotosViewStateDidCompose) {
        for (QYCLA_PYPhotoView *qyParm_photoView in self.selectedPhotoView.qyParm_photosView.subviews) {
            qyParm_photoView.qyParm_windowView = nil; 
        }
        self.selectedPhotoView.qyParm_windowView = nil;
    }
}

- (void)qyParm_hiddenPhoto
{
    
    if ([self.window.delegate respondsToSelector:@selector(qyParm_photoBrowseView:willHiddenWithImages:index:)]) {
        [self.window.delegate qyParm_photoBrowseView:self.window willHiddenWithImages:self.window.images index:self.pageControl.currentPage];
    }
    QYCLA_PYPhotosView *qyParm_photosView = self.selectedPhotoView.qyParm_photosView;
    if ([qyParm_photosView.delegate respondsToSelector:@selector(qyParm_photosView:willHiddenWithPhotos:index:)]) {
        [qyParm_photosView.delegate qyParm_photosView:qyParm_photosView willHiddenWithPhotos:qyParm_photosView.qyParm_photos index:self.pageControl.currentPage];
    }
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    self.pageControl.hidden = YES;
    self.qyParm_beginView.hidden = NO;
    self.qyParm_pageLabel.hidden = YES;
    
    self.selectedPhotoView.qyParm_windowView.frame = [self.selectedPhotoView.qyParm_windowView convertRect:self.selectedPhotoView.qyParm_windowView.bounds toView:self.window];
    
    [self.qyParm_beginView removeFromSuperview];
    
    if (self.selectedPhotoView.qyParm_windowView) { 
        self.qyParm_beginView = self.selectedPhotoView.qyParm_windowView;
    }
    [self.window addSubview:self.qyParm_beginView];
    CGRect beginFrame = [[self.selectedPhotoView superview] convertRect:self.selectedPhotoView.qyParm_orignalFrame toView:self.window];
    if (self.window.qyParm_sourceImgageViews.count > 0) { 
        UIImageView *imageView = self.window.qyParm_sourceImgageViews[self.pageControl.currentPage];
        beginFrame = [[imageView superview] convertRect:imageView.frame toView:self.window];
    }
    if (self.window.qyParm_hiddenToView) {
        beginFrame = [[self.window.qyParm_hiddenToView superview] convertRect:self.window.qyParm_hiddenToView.frame  toView:self.window];
    }
    if (!CGRectEqualToRect(self.window.qyParm_frameToWindow, CGRectZero)) {
        beginFrame = self.window.qyParm_frameToWindow;
    }

    [self.collectionView.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    
    [self.qyParm_beginView.qyParm_photosView setQyParm_photos:self.selectedPhotoView.qyParm_photosView.qyParm_photos];
    
    [UIView animateWithDuration:self.selectedPhotoView.qyParm_photosView.qyParm_hiddenDuration animations:^{
        self.qyParm_scaling = YES;
        self.collectionView.alpha = 0.0;
        self.qyParm_beginView.transform = CGAffineTransformIdentity;
        self.qyParm_beginView.frame = beginFrame;
        if (!CGRectIntersectsRect(beginFrame, [UIScreen mainScreen].bounds)) { 
            self.qyParm_beginView.hidden = YES;
        }
    } completion:^(BOOL finished) {
        self.qyParm_scaling = NO;
        self.qyParm_beginView.hidden = YES;
        self.collectionView.hidden = YES;
        if ([self.window.delegate respondsToSelector:@selector(qyParm_photoBrowseView:didHiddenWithImages:index:)]) {
            [self.window.delegate qyParm_photoBrowseView:self.window didHiddenWithImages:self.window.images index:self.pageControl.currentPage];
        }
        if ([qyParm_photosView.delegate respondsToSelector:@selector(qyParm_photosView:didHiddenWithPhotos:index:)]) {
            [qyParm_photosView.delegate qyParm_photosView:qyParm_photosView didHiddenWithPhotos:qyParm_photosView.qyParm_photos index:self.selectedPhotoView.tag];
        }
        self.window.rootViewController = nil;
        self.window.hidden = YES;
        self.window.qyParm_photosView = nil;
    }];
}




- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}
-(BOOL)qyParm_shouldAutorotate
{
    return NO;
}
- (UIInterfaceOrientationMask)supportedInterfaceOrientations
{
    return UIInterfaceOrientationMaskPortrait;
}

- (void)deviceOrientationDidChange
{
    UIDevice *currentDevice = [UIDevice currentDevice];
    if (currentDevice.orientation == UIDeviceOrientationUnknown ||
        currentDevice.orientation == UIDeviceOrientationFaceUp ||
        currentDevice.orientation == UIDeviceOrientationFaceDown ||
        currentDevice.orientation == self.orientation ||
        self.isRotationg ||
        self.window.qyParm_autoRotateImage == NO ||
        self.selectedPhotoView.qyParm_photosView.qyParm_autoRotateImage == NO) return;
    
    CGFloat rotateAngle = 0;
    CGFloat width = PYScreenW;
    CGFloat height = PYScreenH;
    self.orientation = currentDevice.orientation;
    switch (currentDevice.orientation) { 
        case UIDeviceOrientationPortraitUpsideDown: 
            rotateAngle = M_PI;
            break;
        case UIDeviceOrientationPortrait: 
            rotateAngle = 0;
            break;
        case UIDeviceOrientationLandscapeLeft: 
            rotateAngle = M_PI_2;
            width = PYScreenH;
            height= PYScreenW;
            break;
        case UIDeviceOrientationLandscapeRight: 
            rotateAngle = -M_PI_2;
            width = PYScreenH;
            height= PYScreenW;
            break;
        default:
            break;
    }
    
    __block UIWindow *tempWindow = [[UIWindow alloc] initWithFrame:CGRectMake(-6000, -6000, 12000, 12000)];
    tempWindow.windowLevel = UIWindowLevelStatusBar;
    self.collectionView.autoresizingMask = UIViewAutoresizingFlexibleHeight;
    self.collectionView.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    tempWindow.backgroundColor = [UIColor blackColor];
    QYCLA_PYPhotoView *qyParm_windowView = self.selectedPhotoView.qyParm_windowView;
    CGAffineTransform temp = CGAffineTransformScale(qyParm_windowView.transform, 1 / qyParm_windowView.scale, 1 / qyParm_windowView.scale);
    CGFloat originalAngle = acosf(temp.a);
    if (ABS(asinf(qyParm_windowView.transform.b) + M_PI_2) < 0.01) { 
        originalAngle += M_PI;
    }
    qyParm_windowView.transform = CGAffineTransformScale(qyParm_windowView.transform, 1 / qyParm_windowView.scale, 1 / qyParm_windowView.scale);
    UIRotationGestureRecognizer *rotateGR = [[UIRotationGestureRecognizer alloc] init];
    [rotateGR setValue:@(UIGestureRecognizerStateBegan) forKeyPath:kHMD("state")];

    rotateGR.rotation = -originalAngle;
    [self.selectedPhotoView.qyParm_windowView qyParm_photoDidRotation:rotateGR];
    qyParm_windowView.qyParm_rotationGesture = NO;
    qyParm_windowView.scale = 1.0;
    [UIView animateWithDuration:0.5 animations:^{
        self.qyParm_rotating = YES;
        self.window.userInteractionEnabled = NO;
        tempWindow.hidden = NO;
        self.window.transform = CGAffineTransformMakeRotation(rotateAngle);
        self.window.qyParm_py_width = PYScreenW;
        self.window.qyParm_py_height = PYScreenH;
        self.window.center = CGPointMake(PYScreenW * 0.5 , PYScreenH * 0.5);
        self.view.frame = self.window.bounds;
        self.pageControl.qyParm_py_centerX = width * 0.5;
        self.pageControl.qyParm_py_y = height - 30;
        self.qyParm_pageLabel.qyParm_py_centerX = width * 0.5;
        self.qyParm_pageLabel.qyParm_py_y = height - 54;
        [self.collectionView reloadData];
        NSInteger photosCount = self.selectedPhotoView.qyParm_photos.count;
        self.collectionView.contentSize = CGSizeMake(self.collectionView.qyParm_py_width * photosCount, self.collectionView.qyParm_py_height);
        self.collectionView.contentOffset = CGPointMake(self.selectedPhotoView.tag * self.collectionView.qyParm_py_width, 0);
    } completion:^(BOOL finished) {
        self.qyParm_rotating = NO;
        self.window.userInteractionEnabled = YES;
        tempWindow.hidden = YES;
    }];
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.selectedPhotoView.qyParm_photos.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_PYPhotoCell *cell = [QYCLA_PYPhotoCell cellWithCollectionView:collectionView indexPath:indexPath];
    QYCLA_PYPhoto *photo = self.selectedPhotoView.qyParm_photosView.qyParm_photos[indexPath.item];
    cell.qyParm_photoView.qyParm_photosView = self.selectedPhotoView.qyParm_photosView;
    cell.photo = photo;
    self.selectedPhotoView.qyParm_windowView = cell.qyParm_photoView;
    cell.qyParm_photoView.delegate = self.window;
    return cell;
}


- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView
{
    self.qyParm_dragging = YES;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    if (scrollView.contentOffset.x != self.selectedPhotoView.tag * self.collectionView.qyParm_py_width && PYIOS8 && !self.qyParm_dragging) { 
        scrollView.contentOffset = CGPointMake(self.selectedPhotoView.tag * self.collectionView.qyParm_py_width, 0);
    }

    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    userInfo[PYCollectionViewDidScrollNotification] = scrollView;
    [[NSNotificationCenter defaultCenter] postNotificationName:PYCollectionViewDidScrollNotification object:nil userInfo:userInfo];
    if (scrollView.contentOffset.x >= scrollView.contentSize.width || scrollView.contentOffset.x <= 0 || self.qyParm_rotating) return;
    NSInteger page = self.collectionView.contentOffset.x / self.collectionView.qyParm_py_width + 0.5;
    self.pageControl.currentPage = page >= self.pageControl.numberOfPages ? self.pageControl.numberOfPages - 1 : page;
    self.window.currentIndex = self.pageControl.currentPage;
    QYCLA_PYPhotosView *qyParm_photosView = self.selectedPhotoView.qyParm_photosView;
    if (page <= (qyParm_photosView.subviews.count - 1))
        self.selectedPhotoView = qyParm_photosView.subviews[page];
    
    NSIndexPath *qyParm_currentIndexPath = [NSIndexPath indexPathForItem:page inSection:0];
    QYCLA_PYPhotoCell *currentCell = (QYCLA_PYPhotoCell *)[self.collectionView cellForItemAtIndexPath:qyParm_currentIndexPath];
    self.selectedPhotoView.qyParm_windowView = currentCell.qyParm_photoView;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat qyParm_itemHeight = PYVertical ? PYScreenW : PYScreenH;
    self.collectionView.qyParm_py_height = qyParm_itemHeight;
    return CGSizeMake(collectionView.qyParm_py_width - ((UICollectionViewFlowLayout *)collectionView.collectionViewLayout).minimumLineSpacing, qyParm_itemHeight);
}

- (UIEdgeInsets)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout insetForSectionAtIndex:(NSInteger)section
{
    return UIEdgeInsetsZero;
}

@end
