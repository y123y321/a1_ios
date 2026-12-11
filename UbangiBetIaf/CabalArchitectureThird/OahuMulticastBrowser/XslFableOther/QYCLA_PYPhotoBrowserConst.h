//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import <UIKit/UIKit.h>
#import "UIView+NewTT_PYExtension.h"
#import "MBProgressHUD+NewTT_PYExtension.h"




#if __has_include(<PYPhotoBrowser/PYPhotoBrowser.h>)
    #define PYPlaceholderImage [UIImage imageNamed:@"Frameworks/PYPhotoBrowser.framework/QYCLA_PYPhotosView.bundle/placeholderimage"] 
    #define PYLoadFailureImage [UIImage imageNamed:@"Frameworks/PYPhotoBrowser.framework/QYCLA_PYPhotosView.bundle/imageerror"] 
    #define PYAddImage [UIImage imageNamed:@"Frameworks/PYPhotoBrowser.framework/QYCLA_PYPhotosView.bundle/addimage"] 
    #define PYDeleteImage [UIImage imageNamed:@"Frameworks/PYPhotoBrowser.framework/QYCLA_PYPhotosView.bundle/deleteimage"] 
#else
    #define PYPlaceholderImage [UIImage imageNamed:@"QYCLA_PYPhotosView.bundle/placeholderimage"] 
    #define PYLoadFailureImage [UIImage imageNamed:@"QYCLA_PYPhotosView.bundle/imageerror"] 
    #define PYAddImage [UIImage imageNamed:@"QYCLA_PYPhotosView.bundle/addimage"] 
    #define PYDeleteImage [UIImage imageNamed:@"QYCLA_PYPhotosView.bundle/deleteimage"] 
#endif

UIKIT_EXTERN const CGFloat PYPhotoMargin;   
UIKIT_EXTERN const CGFloat PYPhotoWidth;    
UIKIT_EXTERN const CGFloat PYPhotoHeight;   
UIKIT_EXTERN const CGFloat PYPhotosMaxCol;  
UIKIT_EXTERN const CGFloat PYPreviewPhotoSpacing;   
UIKIT_EXTERN const CGFloat PYPreviewPhotoMaxScale;  
UIKIT_EXTERN const CGFloat PYImagesMaxCountWhenWillCompose; 






#define PYMargin 10

#define PYBarTintColor PYColor(15, 16, 19)

#define PYColor(r,g,b) [UIColor colorWithRed:(r/255.0) green:(g/255.0) blue:(b/255.0) alpha:1.0]
#define PYRandomColor  PYColor(arc4random_uniform(256),arc4random_uniform(256),arc4random_uniform(256))

#define PYRealyScreenW [UIScreen mainScreen].bounds.size.width
#define PYRealyScreenH [UIScreen mainScreen].bounds.size.height
#define PYScreenW (PYRealyScreenW < PYRealyScreenH ? PYRealyScreenW : PYRealyScreenH)
#define PYScreenH (PYRealyScreenW > PYRealyScreenH ? PYRealyScreenW : PYRealyScreenH)
#define PYScreenSize CGSizeMake(PYScreenW, PYScreenH)

#define PYIOS8 [[UIDevice currentDevice].systemVersion floatValue] >= 8.0 && [[UIDevice currentDevice].systemVersion floatValue] < 9.0
#define PYIOS9 [[UIDevice currentDevice].systemVersion floatValue] >= 9.0 && [[UIDevice currentDevice].systemVersion floatValue] < 10.0

UIKIT_EXTERN NSString *const PYPhotoBrowseViewKey; 




UIKIT_EXTERN NSString *const PYBigImageDidClikedNotification;       
UIKIT_EXTERN NSString *const PYSmallgImageDidClikedNotification;    
UIKIT_EXTERN NSString *const PYImagePageDidChangedNotification;     
UIKIT_EXTERN NSString *const PYPreviewImagesDidChangedNotification; 
UIKIT_EXTERN NSString *const PYChangeNavgationBarStateNotification; 
UIKIT_EXTERN NSString *const PYAddImageDidClickedNotification;      
UIKIT_EXTERN NSString *const PYCollectionViewDidScrollNotification; 


