//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhotosPreviewController.h"
#import "QYCLA_PYPhotoView.h"
#import "QYCLA_PYPhotosView.h"
#import "QYCLA_PYPhotoCell.h"
#import "QYCLA_PYPhoto.h"
#import "QYCLA_PYPhotoBrowserConst.h"
#import <SDWebImage/SDWebImage.h>

@interface QYCLA_PYPhotosPreviewController ()<UIActionSheetDelegate, UICollectionViewDelegateFlowLayout>




@property (nonatomic, assign) BOOL qyParm_isFirst;




@property (nonatomic, assign, getter=isStatusBarHidden) BOOL qyParm_statusBarHidden;

@end

@implementation QYCLA_PYPhotosPreviewController

- (instancetype)initWithCollectionViewLayout:(UICollectionViewLayout *)layout
{
    if (self = [super initWithCollectionViewLayout:layout]) {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    return self;
}

+ (instancetype)qyParm_previewController
{
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.minimumLineSpacing = PYPreviewPhotoSpacing;
    layout.minimumInteritemSpacing = 0;
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    QYCLA_PYPhotosPreviewController *readerVc = [[QYCLA_PYPhotosPreviewController alloc] initWithCollectionViewLayout:layout];
    
    readerVc.gk_navLeftBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"返回" style:UIBarButtonItemStylePlain target:readerVc action:@selector(backAction)];
    readerVc.gk_navBackgroundColor = [UIColor blackColor];
    readerVc.gk_navRightBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemTrash target:readerVc action:@selector(trashDidClicked)];
    
    return readerVc;
}

- (void)viewDidLayoutSubviews
{
    [super viewDidLayoutSubviews];
    if (self.qyParm_isFirst) {
        self.collectionView.contentOffset = CGPointMake(self.selectedPhotoView.tag * self.collectionView.qyParm_py_width, 0);
        self.qyParm_isFirst = NO;
    }
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    NSString *title = [NSString stringWithFormat:kHMD("%zd/%zd"), self.selectedPhotoView.tag + 1, self.selectedPhotoView.images.count];

    self.gk_navTitle = title;
    self.qyParm_isFirst = YES;
    
    NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
    [center addObserver:self selector:@selector(changeNavBarState) name:PYChangeNavgationBarStateNotification object:nil];
}




- (UIStatusBarStyle)preferredStatusBarStyle
{
    return UIStatusBarStyleLightContent;
}


- (UIStatusBarAnimation)preferredStatusBarUpdateAnimation
{
    return UIStatusBarAnimationSlide;
}


- (BOOL)prefersStatusBarHidden
{
    return self.isStatusBarHidden;
}


- (void)changeNavBarState
{
    self.qyParm_statusBarHidden = !self.navigationController.isNavigationBarHidden;
    [self.navigationController setNavigationBarHidden:self.qyParm_statusBarHidden animated:true];
}




- (void)close
{
    [self backAction];
}




- (void)backAction
{
    self.selectedPhotoView.qyParm_photosView.images = self.selectedPhotoView.images;
    if ([self.delegate respondsToSelector:@selector(qyParm_photosPreviewController:didImagesChanged:)]) {
        [self.delegate qyParm_photosPreviewController:self didImagesChanged:self.selectedPhotoView.qyParm_photosView.images];
    }
    [self dismissViewControllerAnimated:YES completion:nil];
}




- (void)trashDidClicked
{
    UIActionSheet *sheet = [[UIActionSheet alloc] initWithTitle:@"要删除这张照片么" delegate:self cancelButtonTitle:@"取消" destructiveButtonTitle:@"删除" otherButtonTitles:nil, nil];
    [sheet showInView:self.view];
}

- (void)qyParm_deleteImage
{
    NSInteger page = self.collectionView.contentOffset.x / self.collectionView.qyParm_py_width + 0.5;
    NSIndexPath *qyParm_currentIndexPath = [NSIndexPath indexPathForItem:page inSection:0];
    QYCLA_PYPhotoCell *currentCell = (QYCLA_PYPhotoCell *)[self.collectionView cellForItemAtIndexPath:qyParm_currentIndexPath];
    
    [self.selectedPhotoView.qyParm_photosView.images removeObjectAtIndex:page];
    [self.selectedPhotoView.qyParm_photosView qyParm_refreshContentSizeWithPhotoCount:self.selectedPhotoView.qyParm_photosView.images.count];
    [currentCell removeFromSuperview];
    [self.collectionView reloadData];
    
    NSUInteger currentPage = self.selectedPhotoView.tag;
    currentPage = self.selectedPhotoView.tag <= 1 ? 1 : self.selectedPhotoView.tag;
    self.collectionView.contentOffset = CGPointMake((currentPage - 1) * self.collectionView.qyParm_py_width, 0);
    self.title = [NSString stringWithFormat:kHMD("%zd/%zd"), currentPage,self.selectedPhotoView.qyParm_photosView.images.count];

    
    if (self.selectedPhotoView.qyParm_photosView.images.count == 0) {
        [self backAction];
    };
    
    if ([self.selectedPhotoView.qyParm_photosView.delegate respondsToSelector:@selector(qyParm_photosView:didDeleteImageIndex:)]) { 
        [self.selectedPhotoView.qyParm_photosView.delegate qyParm_photosView:self.selectedPhotoView.qyParm_photosView didDeleteImageIndex:page];
    }
}

- (void)qyParm_actionSheet:(UIActionSheet *)qyParm_actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if (buttonIndex == 0) { 
        [QYCLA_MBProgressHUD qyParm_showSuccess:@"已删除" toView:self.view];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ 
            [self qyParm_deleteImage];
        });
    }
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.selectedPhotoView.images.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_PYPhotoCell *cell  = [QYCLA_PYPhotoCell cellWithCollectionView:collectionView indexPath:indexPath];
    id image = self.selectedPhotoView.images[indexPath.item];
    if ([image isKindOfClass:[UIImage class]]) {
        cell.image = image;
    } else if ([image isKindOfClass:[QYCLA_PYPhoto class]]) {
        cell.photo = (QYCLA_PYPhoto*)image;
    } else if ([image isKindOfClass:[NSString class]]) {
        [cell.qyParm_photoView sd_setImageWithURL:[NSURL URLWithString:image] placeholderImage:PYPlaceholderImage];
    }
    
    cell.qyParm_photoView.qyParm_isPreview = YES;
    return cell;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    [super scrollViewDidScroll:scrollView];
    



    if (!self.isStatusBarHidden) [self changeNavBarState];
    self.title = [NSString stringWithFormat:kHMD("%zd/%zd"), self.selectedPhotoView.tag + 1, self.selectedPhotoView.qyParm_photosView.images.count];

}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    return PYScreenSize;
}

- (UIEdgeInsets)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout insetForSectionAtIndex:(NSInteger)section
{
    return UIEdgeInsetsZero;
}

@end
