//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import <UIKit/UIKit.h>
#if __has_include(<FLAnimatedImage/QYCLA_FLAnimatedImage.h>)
#import <FLAnimatedImage/QYCLA_FLAnimatedImage.h>
#else
#import "QYCLA_FLAnimatedImage.h"
#endif

@class QYCLA_PYPhotoView;

@interface QYCLA_PYPhoto : NSObject
    



+ (instancetype)qyParm_photoWithThumbnailUrl:(NSString *)thumbnailUrl;



+ (instancetype)qyParm_photoWithOriginalUrl:(NSString *)originalUrl;
    



@property (nonatomic, copy) NSString *qyParm_thumbnail_pic;



@property (nonatomic, copy) NSString *qyParm_original_pic;




@property (nonatomic, strong) UIImage *qyParm_thumbnailImage;



@property (nonatomic, strong) UIImage *qyParm_originalImage;



@property (nonatomic, strong) QYCLA_FLAnimatedImage *animatedImage;



@property (nonatomic, assign) CGFloat progress;




@property (nonatomic, assign) CGSize qyParm_originalSize;



@property (nonatomic, assign) CGFloat qyParm_verticalWidth;

@end
