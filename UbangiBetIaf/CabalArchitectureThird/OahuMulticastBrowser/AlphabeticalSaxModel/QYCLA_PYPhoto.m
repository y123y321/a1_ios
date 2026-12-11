//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhoto.h"
#import "QYCLA_PYPhotoBrowserConst.h"

@implementation QYCLA_PYPhoto

- (instancetype)init
{
    if (self = [super init]) {
        self.progress = 0.0;
        self.qyParm_verticalWidth = PYScreenW;
    }
    return self;
}




+ (instancetype)qyParm_photoWithThumbnailUrl:(NSString *)thumbnailUrl
{
    QYCLA_PYPhoto *photo = [[QYCLA_PYPhoto alloc] init];
    photo.qyParm_thumbnail_pic = thumbnailUrl;
    return photo;
}




+ (instancetype)qyParm_photoWithOriginalUrl:(NSString *)originalUrl
{
    QYCLA_PYPhoto *photo = [[QYCLA_PYPhoto alloc] init];
    photo.qyParm_original_pic = originalUrl;
    return photo;
}

@end
