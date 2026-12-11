
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_DownloadTool : NSObject

+ (void)qyFunc_downloadWithDownloadString:(NSString *)downloadString downloadPath:(NSString *)downloadPath compleHandler:(void (^)(NSURLResponse * response, NSURL * filePath, NSError * error))compleHandler;

+ (void)qyFunc_downloadWithDownloadString:(NSString *)downloadString progress:(void(^)(NSProgress * _Nonnull qyParm_downloadProgress))progress compleHandler:(void (^)(NSURLResponse * response, NSURL * filePath, NSError * error))compleHandler;

@end

NS_ASSUME_NONNULL_END
