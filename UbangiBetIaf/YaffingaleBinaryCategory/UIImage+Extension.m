

#import "QYCLA_CZHFileTool.h"
#import <Accelerate/Accelerate.h>

@implementation UIImage (Extension)

- (instancetype)qyFunc_circleImage
{
    UIGraphicsBeginImageContext(self.size);
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    CGRect rect = CGRectMake(0, 0, self.size.width, self.size.height);
    CGContextAddEllipseInRect(ctx, rect);
    CGContextClip(ctx);
    [self drawInRect:rect];
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    
    
    UIGraphicsBeginImageContext(self.size);
    
    [image drawInRect:rect];
    
    UIImage* antiImage = UIGraphicsGetImageFromCurrentImageContext();
    
    UIGraphicsEndImageContext();
    
    return antiImage;
    
}

+ (UIImage*)qyFunc_imageCompressWithSimple:(UIImage*)image{
    CGSize size = image.size;
    CGFloat scale = 1.0;
    
    CGFloat KScreenWidth = [UIScreen mainScreen].bounds.size.width;
    CGFloat KScreenHeight = [UIScreen mainScreen].bounds.size.height;
    
    if (size.width > KScreenWidth * 0.5 || size.height > KScreenHeight * 0.5) {
        if (size.width > size.height) {
            scale = KScreenWidth * 0.5 / size.width;
        }else {
            scale = KScreenHeight * 0.5 / size.height;
        }
    }
    CGFloat width = size.width;
    CGFloat height = size.height;
    CGFloat scaledWidth = width * scale;
    CGFloat scaledHeight = height * scale;
    CGSize secSize =CGSizeMake(scaledWidth, scaledHeight);
    UIGraphicsBeginImageContext(secSize); 
    [image drawInRect:CGRectMake(0,0,scaledWidth,scaledHeight)];
    UIImage* newImage= UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return newImage;
}


+ (UIImage *)imageWithColor:(UIColor *)color
{
    NSParameterAssert(color != nil);
    
    CGRect rect = CGRectMake(0, 0, 1, 1);
    UIGraphicsBeginImageContextWithOptions(rect.size, NO, 0);
    [color setFill];
    UIRectFill(rect); 
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    
    return image;
}

+(UIImage *)qyFunc_gradientColorImageFromColors:(NSArray*)colors qyParm_gradientType:(GradientType)qyParm_gradientType imgSize:(CGSize)imgSize {
    NSMutableArray *ar = [NSMutableArray array];
    for(UIColor *c in colors) {
        [ar addObject:(id)c.CGColor];
    }
    UIGraphicsBeginImageContextWithOptions(imgSize, YES, 1);
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextSaveGState(context);
    CGColorSpaceRef colorSpace = CGColorGetColorSpace([[colors lastObject] CGColor]);
    CGGradientRef gradient = CGGradientCreateWithColors(colorSpace, (CFArrayRef)ar, NULL);
    CGPoint start;
    CGPoint end;
    switch (qyParm_gradientType) {
        case GradientTypeTopToBottom:
            start = CGPointMake(0.0, 0.0);
            end = CGPointMake(0.0, imgSize.height);
            break;
        case GradientTypeLeftToRight:
            start = CGPointMake(0.0, 0.0);
            end = CGPointMake(imgSize.width, 0.0);
            break;
        case GradientTypeUpleftToLowright:
            start = CGPointMake(0.0, 0.0);
            end = CGPointMake(imgSize.width, imgSize.height);
            break;
        case GradientTypeUprightToLowleft:
            start = CGPointMake(imgSize.width, 0.0);
            end = CGPointMake(0.0, imgSize.height);
            break;
        default:
            break;
    }
    CGContextDrawLinearGradient(context, gradient, start, end,kCGGradientDrawsBeforeStartLocation | kCGGradientDrawsAfterEndLocation);
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    CGGradientRelease(gradient);
    CGContextRestoreGState(context);
    CGColorSpaceRelease(colorSpace);
    UIGraphicsEndImageContext();
    return image;
}



- (UIImage *)imageWithCornerRadius:(CGFloat)radius {
    
    CGRect rect = (CGRect){0.f, 0.f, self.size};
    UIGraphicsBeginImageContextWithOptions(self.size, NO, UIScreen.mainScreen.scale);
    CGContextAddPath(UIGraphicsGetCurrentContext(),
                     [UIBezierPath bezierPathWithRoundedRect:rect cornerRadius:radius].CGPath);
    CGContextClip(UIGraphicsGetCurrentContext());
    [self drawInRect:rect];
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return image;
}


+ (UIImage *)qyFunc_normalizedImage:(UIImage*)image withText:(NSString *)text {
    UIGraphicsBeginImageContextWithOptions(image.size, NO, image.scale);
    [image drawInRect:(CGRect){0, 0, image.size}];
    [[UIColor whiteColor] set];
    CGRect rect = CGRectMake(image.size.width - 50, image.size.height - 20, 50, 20);
    NSDictionary *dic = @{NSFontAttributeName:[UIFont systemFontOfSize:10],
                          NSForegroundColorAttributeName:[UIColor whiteColor]};
    [text drawInRect:rect withAttributes:dic];
    
    UIImage *qyFunc_normalizedImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return qyFunc_normalizedImage;
}


+(UIImage *)qyFunc_boxblurImage:(UIImage *)image withBlurNumber:(CGFloat)blur {
     if (image == nil) {
           return nil;
       }
       CIContext *context = [CIContext contextWithOptions:nil];
       CIImage *ciImage = [CIImage imageWithCGImage:image.CGImage];
       CIFilter *filter = [CIFilter filterWithName:kHMD("CIGaussianBlur")];

       [filter setValue:ciImage forKey:kCIInputImageKey];
       [filter setValue:@(blur) forKey: kHMD("inputRadius")];

       CIImage *result = [filter valueForKey:kCIOutputImageKey];
       CGImageRef outImage = [context createCGImage: result fromRect:ciImage.extent];
       UIImage * blurImage = [UIImage imageWithCGImage:outImage];
       CGImageRelease(outImage);
       return blurImage;
}


-(UIImage *)tintColorImage:(UIColor *)tintColor{
    UIGraphicsBeginImageContextWithOptions(self.size, true, self.scale);
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextTranslateCTM(context, 0, self.size.height);
    CGContextScaleCTM(context, 1.0, -1.0);
        CGContextSetBlendMode(context, kCGBlendModeNormal);
        CGContextClipToMask(context, CGRectMake(0, 0, self.size.width, self.size.width), self.CGImage);
    CGContextSetFillColorWithColor(context, tintColor.CGColor);
    CGContextFillRect(context, CGRectMake(0, 0, self.size.width, self.size.width));
    UIImage *imageOut = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return imageOut;
}

+ (UIImage*)jk_covertToGrayImageFromImage:(UIImage*)sourceImage bySize:(CGSize)size{
    int width = size.width;
    int height = size.height;
    
    CGColorSpaceRef colorSpace = CGColorSpaceCreateDeviceGray();
    CGContextRef context = CGBitmapContextCreate (nil,width,height,8,0,colorSpace,kCGImageAlphaPremultipliedLast);
    CGColorSpaceRelease(colorSpace);
    
    if (context == NULL) {
        return nil;
    }
    
    CGContextDrawImage(context,CGRectMake(0, 0, width, height), sourceImage.CGImage);
    CGImageRef contextRef = CGBitmapContextCreateImage(context);
    UIImage *grayImage = [UIImage imageWithCGImage:contextRef];
    CGContextRelease(context);
    CGImageRelease(contextRef);
    
    return grayImage;

}


+ (UIImage*)jk_covertToGrayImageFromImage:(UIImage*)sourceImage
{
    return [self jk_covertToGrayImageFromImage:sourceImage bySize:sourceImage.size];
}





+ (void)imageGetByGiftUrl:(NSString *)qyParm_gift_id qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo returnImgBlock:(nonnull void (^)(UIImage * _Nonnull img))block{
    [self imageGetByGiftUrl:qyParm_gift_id qyParm_gift_name:qyParm_gift_name qyParm_gift_logo:qyParm_gift_logo qyParm_gift_plea:nil returnImgBlock:block];
}

+ (void)imageGetByGiftUrl:(NSString *)qyParm_gift_id qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo qyParm_gift_plea:(UIImage *)img returnImgBlock:(nonnull void (^)(UIImage * _Nonnull img))block{
    NSString *imageFilePath = [QYCLA_CZHFileTool imageBackPath:qyParm_gift_id qyParm_gift_name:qyParm_gift_name qyParm_gift_logo:qyParm_gift_logo];
    
    if ([QYCLA_CZHFileTool qyFunc_IsExistGiftIconFilePathWithFileName:imageFilePath]) {
        if (block) {
            block([UIImage imageWithContentsOfFile:imageFilePath]);
        }
    } else {
        if (img) {
            block(img);
        }
        [[SDWebImageDownloader sharedDownloader]downloadImageWithURL:[NSURL URLWithString:qyParm_gift_logo] completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
            if (finished && image) {
                [QYCLA_CZHFileTool qyFunc_writeGiftIconToFileWithImage:image filePath:imageFilePath successBlock:^(NSString * _Nonnull newFilePath) {
                    block(image);
                }];
            }
        }];
    }

}

+ (UIImage *)imageGetByGiftUrl:(NSString *)qyParm_gift_id qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo{
    NSString *imageFilePath = [QYCLA_CZHFileTool imageBackPath:qyParm_gift_id qyParm_gift_name:qyParm_gift_name qyParm_gift_logo:qyParm_gift_logo];
    
    if ([QYCLA_CZHFileTool qyFunc_IsExistGiftIconFilePathWithFileName:imageFilePath]) {
        return [UIImage imageWithContentsOfFile:imageFilePath];
    }else{
        return nil;
    }
}

+ (NSString *)backNavBlackStr{
    return kHMD("navigationbar_back_black");
}
+ (UIImage *)backNavBlack{
    return kIMAGEMake([self backNavBlackStr]);
}

@end
