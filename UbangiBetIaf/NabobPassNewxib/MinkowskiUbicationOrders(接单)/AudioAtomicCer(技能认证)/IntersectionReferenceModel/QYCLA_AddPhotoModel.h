
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_AddPhotoModel : NSObject

@property (assign, nonatomic) BOOL isAdd;
@property (assign, nonatomic) NSInteger index;
@property (strong, nonatomic) UIImage *defaultImg;
@property (copy, nonatomic) NSString *photo_wall_images;
@property (copy, nonatomic) NSString *photo_wall_id;

@property (nonatomic, strong) UIImage *photoImage;


@end

NS_ASSUME_NONNULL_END
