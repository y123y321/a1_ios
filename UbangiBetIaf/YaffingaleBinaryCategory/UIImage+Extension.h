
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
typedef NS_ENUM(NSUInteger, GradientType) {

GradientTypeTopToBottom = 0,
GradientTypeLeftToRight = 1,
GradientTypeUpleftToLowright = 2,
GradientTypeUprightToLowleft = 3,
};


@interface UIImage (Extension)



- (instancetype)qyFunc_circleImage;

+ (UIImage*)qyFunc_imageCompressWithSimple:(UIImage*)image;





+ (UIImage *)qyFunc_gradientColorImageFromColors:(NSArray *)colors qyParm_gradientType:(GradientType)qyParm_gradientType imgSize:(CGSize)imgSize;


- (UIImage *)imageWithCornerRadius:(CGFloat)radius;



+ (UIImage *)qyFunc_normalizedImage:(UIImage*)image withText:(NSString *)text;

+(UIImage *)qyFunc_boxblurImage:(UIImage *)image withBlurNumber:(CGFloat)blur;


- (UIImage *)tintColorImage:(UIColor *)tintColor;


+ (UIImage*)jk_covertToGrayImageFromImage:(UIImage*)sourceImage;
+ (UIImage*)jk_covertToGrayImageFromImage:(UIImage*)sourceImage bySize:(CGSize)size;




+ (void)imageGetByGiftUrl:(NSString *)qyParm_gift_id  qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo returnImgBlock:(void (^)(UIImage * img))block;
+ (void)imageGetByGiftUrl:(NSString *)qyParm_gift_id qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo qyParm_gift_plea:(UIImage *)img returnImgBlock:(nonnull void (^)(UIImage * _Nonnull img))block;

+ (UIImage *)imageGetByGiftUrl:(NSString *)qyParm_gift_id  qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo;

+ (NSString*)backNavBlackStr;
+ (UIImage*)backNavBlack;

@end

NS_ASSUME_NONNULL_END
