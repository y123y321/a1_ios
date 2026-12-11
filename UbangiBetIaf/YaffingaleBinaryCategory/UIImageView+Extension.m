
#import "UIImageView+Extension.h"
#import "QYCLA_CZHFileTool.h"

#import "UIImageView+YYWebImage.h"
@implementation UIImageView (Extension)


- (void)showImageWithGift_id:(NSString *)qyParm_gift_id  qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo {
    
    [UIImage imageGetByGiftUrl:qyParm_gift_id qyParm_gift_name:qyParm_gift_name qyParm_gift_logo:qyParm_gift_logo qyParm_gift_plea:kUserImage returnImgBlock:^(UIImage * _Nonnull img) {
        self.image = img;
    }];
}

- (void)qyFunc_setImageWithUrl:(NSString *)url {
    
    [self qyFunc_setImageWithUrl:url placeholder:nil completion:^(UIImage * _Nonnull image) {
        
    }];
}

- (void)qyFunc_setImageUserWithUrl:(NSString *)url {
    [self qyFunc_setImageWithUrl:url placeholder:kUserImage];
}


- (void)qyFunc_setImagePlaceWithUrl:(NSString *)url {
    [self qyFunc_setImageWithUrl:url placeholder:kUserImage];
}

- (void)qyFunc_setImageWithUrl:(NSString *)url completion:(void (^)(UIImage *image))completion {
    [self qyFunc_setImageWithUrl:url placeholder:kUserImage completion:completion];
}

- (void)qyFunc_setImageWithUrl:(NSString *)url placeholder:(UIImage *)placeholder {
    [self qyFunc_setImageWithUrl:url placeholder:placeholder completion:^(UIImage * _Nonnull image) {
        
    }];
}

- (void)qyFunc_setImageWithUrl:(NSString *)url placeholder:(UIImage * )placeholder completion:(void (^)(UIImage *image))completion {
    [self sd_setImageWithURL:[NSURL URLWithString:url] placeholderImage:placeholder options:0 context:nil progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
        
    } completed:^(UIImage * _Nullable image, NSError * _Nullable error, SDImageCacheType cacheType, NSURL * _Nullable imageURL) {
        if(completion){
            completion(image);
        }
    }];
}

- (void)qyFunc_setBgImageWithUrl:(NSString *)url{

    [self sd_setImageWithURL:[NSURL URLWithString:url] placeholderImage:kIMAGEMake(kHMD("roomBg_NewTwo")) options:SDWebImageLowPriority|SDWebImageAvoidAutoSetImage completed:^(UIImage * _Nullable image, NSError * _Nullable error, SDImageCacheType cacheType, NSURL * _Nullable imageURL) {

        if(image == nil){
            return;
        }
        
        if (cacheType == SDImageCacheTypeNone) {
            CATransition *trs = [CATransition new];
            trs.type = kCATransitionFade;
            trs.duration = 0.85;
            trs.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
            [self.layer addAnimation:trs forKey:kHMD("key")];
            self.image = image;
        }else{
            [UIView transitionWithView:self duration:0.25 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
                self.image = image;
            } completion:^(BOOL finished) {
            }];
        }
    }];
    
}



+ (UIImageView *)qyFunc_markImageByName:(NSString *)imgname{
    return [[UIImageView alloc]initWithImage:kIMAGEMake(imgname)];
}

@end
