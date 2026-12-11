
#import "QYCLA_DownloadTool.h"
#import <AFNetworking.h>
@implementation QYCLA_DownloadTool

+ (void)qyFunc_downloadWithDownloadString:(NSString *)downloadString downloadPath:(NSString *)downloadPath compleHandler:(void (^)(NSURLResponse * response, NSURL * filePath, NSError * error))compleHandler {
    
    

    AFURLSessionManager *manager = [[AFURLSessionManager alloc] initWithSessionConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    

    NSURL *url = [NSURL URLWithString:downloadString];
    NSURLRequest *request = [NSURLRequest requestWithURL:url];
    
    
    

    NSURLSessionDownloadTask *downloadTask = [manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull qyParm_downloadProgress) {
        
        
    } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
        
        

        return [NSURL fileURLWithPath:downloadPath];
        
    } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
        
        if (compleHandler) {
            compleHandler(response, filePath, error);
        }
        
    }];
    [downloadTask resume];
    
}

+ (void)qyFunc_downloadWithDownloadString:(NSString *)downloadString progress:(void (^)(NSProgress * _Nonnull))progress compleHandler:(void (^)(NSURLResponse * _Nonnull, NSURL * _Nonnull, NSError * _Nonnull))compleHandler {
    
    

       AFURLSessionManager *manager = [[AFURLSessionManager alloc] initWithSessionConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
       
       

       NSURL *url = [NSURL URLWithString:downloadString];
       NSURLRequest *request = [NSURLRequest requestWithURL:url];
       
       
       

       NSURLSessionDownloadTask *downloadTask = [manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull qyParm_downloadProgress) {
           
           if (progress) {
               progress(qyParm_downloadProgress);
           }
           
       } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
           
           

           NSString *caches = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) lastObject];
           NSString *fullpath = [caches stringByAppendingPathComponent:response.suggestedFilename];
           NSURL *filePathUrl = [NSURL fileURLWithPath:fullpath];
           return filePathUrl;
       } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
           
           if (compleHandler) {
               compleHandler(response, filePath, error);
           }
           
       }];
       [downloadTask resume];
    
}


@end
