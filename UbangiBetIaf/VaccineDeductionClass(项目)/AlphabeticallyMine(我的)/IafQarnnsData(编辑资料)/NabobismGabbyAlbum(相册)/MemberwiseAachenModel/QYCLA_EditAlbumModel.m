



#import "QYCLA_EditAlbumModel.h"

@implementation QYCLA_EditAlbumModel

YYCodingImplementation

- (void)setUser_image_check_flg:(NSString *)user_image_check_flg {
    
    _user_image_check_flg = user_image_check_flg;
    
    user_image_check_flg = [user_image_check_flg uppercaseString];
    
    if ([user_image_check_flg isEqualToString:@"C"]) {


        _status = YZEAlbumPhotoReview;
    } else if ([user_image_check_flg isEqualToString:@"Y"]) {


        _status = YZEAlbumPhotoSuccess;
    } else if ([user_image_check_flg isEqualToString:@"N"]) {


        _status = YZEAlbumPhotoFail;
    }
    
}


@end
