
#import <Foundation/Foundation.h>
#import <Photos/Photos.h>
#import "QYCLA_CZHUploadFileTool.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_YZEUploadProcessTool : NSObject


+ (void)qyParm_isGifWithPhAsset:(PHAsset *)asset animatedImage:(UIImage *)animatedImage processAndUploadSuccessHandler:(void (^)(NSString *photoUrl))processAndUploadSuccessHandler;

+ (void)qyParm_isGifWithPhAsset:(PHAsset *)asset animatedImage:(UIImage *)animatedImage processSuccessHandler:(void (^)(NSString *photoPath))processSuccessHandler;


+ (void)qyParm_writeImageToLocalAndUploadWithImage:(UIImage *)image fileName:(NSString *)fileName qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(void))qyFiaHandler;

+ (void)qyParm_writeImageToLocalWithImage:(UIImage *)image fileName:(NSString *)fileName qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(void))qyFiaHandler;
+ (void)qyParm_uploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(void))qyFiaHandler;

@end

NS_ASSUME_NONNULL_END
