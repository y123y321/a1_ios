



#import "QYCLA_ShareBaseModel.h"

@implementation QYCLA_ShareBaseModel

+ (nullable NSDictionary<NSString *, id> *)modelCustomPropertyMapper
{
     return @{
              @"content" : @[@"content",@"share_content"],
              @"image" : @[@"image",@"share_image"],
             };
}

@end
