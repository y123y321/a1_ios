//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import <UIKit/UIKit.h>
@class QYCLA_PYPhoto,QYCLA_PYPhotoView,QYCLA_PYPhotosView;

UIKIT_EXTERN NSString *const PYPhotoCellReuseIdentifier;

@interface QYCLA_PYPhotoCell : UICollectionViewCell




@property (nonatomic, strong) QYCLA_PYPhoto *photo;



@property (nonatomic, strong) UIImage *image;



@property (nonatomic, weak) QYCLA_PYPhotoView *qyParm_photoView;



@property (nonatomic, weak) UICollectionView *collectionView;



@property (nonatomic, weak) UIScrollView *qyParm_contentScrollView;




+ (instancetype)cellWithCollectionView:(UICollectionView *)collectionView indexPath:(NSIndexPath *)indexPath;

@end
