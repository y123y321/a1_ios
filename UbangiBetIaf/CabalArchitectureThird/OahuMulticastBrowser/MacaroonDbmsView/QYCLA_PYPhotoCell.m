//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhotoCell.h"
#import "QYCLA_PYPhoto.h"
#import "QYCLA_PYPhotoView.h"
#import "QYCLA_PYPhotosView.h"
#import "QYCLA_PYPhotoBrowserConst.h"
#import <SDWebImage/SDWebImage.h>
#import "QYCLA_PYProgressView.h"




NSString *const PYPhotoCellReuseIdentifier = @"PYPhotoViewCell";

@implementation QYCLA_PYPhotoCell

- (instancetype)initWithFrame:(CGRect)frame
{
    if (self = [super initWithFrame:frame]) {
        UIScrollView *qyParm_contentScrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 0, PYScreenW, PYScreenH)];
        qyParm_contentScrollView.showsVerticalScrollIndicator = NO;
        qyParm_contentScrollView.showsHorizontalScrollIndicator = NO;
        self.qyParm_contentScrollView = qyParm_contentScrollView;
        [self.contentView addSubview:qyParm_contentScrollView];
        QYCLA_PYPhotoView *imageView = [[QYCLA_PYPhotoView alloc] init];
        imageView.qyParm_isBig = YES;
        [self.qyParm_contentScrollView addSubview:imageView];
        self.qyParm_photoView = imageView;
    }
    return self;
}


- (void)setQyParm_photoView:(QYCLA_PYPhotoView *)qyParm_photoView
{
    _qyParm_photoView = qyParm_photoView;
    
    qyParm_photoView.qyParm_photoCell = self;
}


- (void)setPhoto:(QYCLA_PYPhoto *)photo
{
    _photo = photo;
    self.qyParm_photoView.qyParm_photosView.qyParm_photosState = PYPhotosViewStateDidCompose;

    [self.qyParm_photoView setPhoto:photo];
    
    CGSize imageSize = self.qyParm_photoView.image.size;
    CGFloat width;
    CGFloat height;
    if (self.photo.qyParm_originalSize.width > self.photo.qyParm_originalSize.height * 2) { 
        height = PYScreenH;
        width = height * self.photo.qyParm_originalSize.height / self.photo.qyParm_originalSize.width;
    } else { 
        height = PYScreenW * self.photo.qyParm_originalSize.width / self.photo.qyParm_originalSize.height > PYScreenH ? PYScreenH : PYScreenW * self.photo.qyParm_originalSize.width / self.photo.qyParm_originalSize.height;
        width = PYScreenW;
    }
    self.qyParm_photoView.qyParm_py_size = CGSizeMake(self.qyParm_py_width, self.qyParm_py_width * imageSize.height / imageSize.width);
    if (self.qyParm_py_width > self.qyParm_py_height) { 
        self.qyParm_photoView.qyParm_py_size = CGSizeMake(height, width);
    }
    
    self.photo.qyParm_originalSize = self.qyParm_photoView.qyParm_py_size;
    self.photo.qyParm_verticalWidth = self.photo.qyParm_originalSize.width;
    
    self.qyParm_contentScrollView.qyParm_py_size = self.qyParm_photoView.qyParm_py_size;
    self.qyParm_contentScrollView.center = CGPointMake(self.qyParm_py_width * 0.5, self.qyParm_py_height * 0.5);
    self.qyParm_photoView.center = CGPointMake(self.qyParm_contentScrollView.qyParm_py_width * 0.5, self.qyParm_contentScrollView.qyParm_py_height * 0.5);
}


- (void)setImage:(UIImage *)image
{
    _image = image;
    self.qyParm_photoView.image = image;
    self.qyParm_photoView.qyParm_photosView.qyParm_photosState = PYPhotosViewStateWillCompose;
    self.qyParm_photoView.progressView.hidden = YES;

    CGSize imageSize = self.qyParm_photoView.image.size;
    self.qyParm_photoView.qyParm_py_width = self.qyParm_py_width;
    self.qyParm_photoView.qyParm_py_height = self.qyParm_py_width * imageSize.height / imageSize.width;
    self.qyParm_photoView.center = CGPointMake(self.qyParm_photoView.qyParm_py_width * 0.5, self.qyParm_photoView.qyParm_py_height * 0.5);
    self.qyParm_contentScrollView.qyParm_py_size = self.qyParm_photoView.qyParm_py_size;
    self.qyParm_contentScrollView.center = CGPointMake(self.qyParm_py_width * 0.5, self.qyParm_py_height * 0.5);
}


+ (instancetype)cellWithCollectionView:(UICollectionView *)collectionView indexPath:(NSIndexPath *)indexPath
{
    QYCLA_PYPhotoCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:PYPhotoCellReuseIdentifier forIndexPath:indexPath];
    cell.qyParm_py_size = CGSizeMake(collectionView.qyParm_py_width - ((UICollectionViewFlowLayout *)collectionView.collectionViewLayout).minimumLineSpacing, collectionView.qyParm_py_height);
    cell.collectionView = collectionView;
    cell.qyParm_photoView.tag = indexPath.item;
    return cell;
}

@end
