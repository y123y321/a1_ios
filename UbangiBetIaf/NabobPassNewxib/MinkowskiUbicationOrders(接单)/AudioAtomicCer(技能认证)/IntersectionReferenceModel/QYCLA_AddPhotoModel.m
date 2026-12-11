
#import "QYCLA_AddPhotoModel.h"

@implementation QYCLA_AddPhotoModel

+ (nullable NSDictionary<NSString *, id> *)modelCustomPropertyMapper
{
     return @{
              @"photo_wall_id" : @[@"id",@"user_image_id"],
              @"photo_wall_images" : @[@"img",@"user_image_url"]
             };
}

- (void)setIsAdd:(BOOL)isAdd {
    _isAdd = isAdd;
    if (isAdd) {
        _defaultImg = kIMAGEMake(kHMD("img_add_new"));

    }
}


@end
