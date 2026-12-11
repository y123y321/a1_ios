//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^SaveCompletionBlock)(BOOL result , NSURL * URL);

@interface QYCLA_XHLaunchAdCache : NSObject




+(UIImage *)getCacheImageWithURL:(NSURL *)url;




+(NSData *)getCacheImageDataWithURL:(NSURL *)url;




+(BOOL)saveImageData:(NSData *)data imageURL:(NSURL *)url;




+(void)async_saveImageData:(NSData *)data imageURL:(NSURL *)url completed:(nullable SaveCompletionBlock)qyParm_completedBlock;





+(BOOL)checkImageInCacheWithURL:(NSURL *)url;




+(BOOL)checkVideoInCacheWithURL:(NSURL *)url;




+(BOOL)checkVideoInCacheWithFileName:(NSString *)videoFileName;




+(nullable NSURL *)getCacheVideoWithURL:(NSURL *)url;




+(BOOL)saveVideoAtLocation:(NSURL *)location URL:(NSURL *)url;




+(void)async_saveVideoAtLocation:(NSURL *)location URL:(NSURL *)url completed:(nullable SaveCompletionBlock)qyParm_completedBlock;;




+(NSString *)videoPathWithURL:(NSURL *)url;




+(NSString *)videoPathWithFileName:(NSString *)videoFileName;




+(void)async_saveImageUrl:(NSString *)url;




+(NSString *)getCacheImageUrl;




+(void)async_saveVideoUrl:(NSString *)url;




+(NSString *)getCacheVideoUrl;




+ (NSString *)xhLaunchAdCachePath;




+(void)clearDiskCache;




+(void)clearDiskCacheWithImageUrlArray:(NSArray<NSURL *> *)imageUrlArray;




+(void)clearDiskCacheExceptImageUrlArray:(NSArray<NSURL *> *)exceptImageUrlArray;




+(void)clearDiskCacheWithVideoUrlArray:(NSArray<NSURL *> *)videoUrlArray;




+(void)clearDiskCacheExceptVideoUrlArray:(NSArray<NSURL *> *)exceptVideoUrlArray;




+(float)diskCacheSize;


+(NSString *)md5String:(NSString *)string;

@end

NS_ASSUME_NONNULL_END
