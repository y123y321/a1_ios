
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIImageView (Extension)

- (void)showImageWithGift_id:(NSString *)qyParm_gift_id  qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo;

- (void)qyFunc_setImageWithUrl:(NSString *)url;

- (void)qyFunc_setImageUserWithUrl:(NSString *)url;

- (void)qyFunc_setImagePlaceWithUrl:(NSString *)url ;

- (void)qyFunc_setImageWithUrl:(NSString *)url placeholder:(UIImage *)placeholder;

- (void)qyFunc_setImageWithUrl:(NSString *)url completion:(void (^)(UIImage *image))completion;

- (void)qyFunc_setImageWithUrl:(NSString *)url placeholder:(UIImage *)placeholder completion:(void (^)(UIImage *image))completion;

- (void)qyFunc_setBgImageWithUrl:(NSString *)url;


+ (UIImageView *)qyFunc_markImageByName:(NSString *)imgname;
@end

NS_ASSUME_NONNULL_END
