//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import "QYCLA_XHLaunchAdDownloader.h"
#import "QYCLA_XHLaunchAdCache.h"
#import "QYCLA_FLAnimatedImage.h"
#import "QYCLA_XHLaunchAdConst.h"


@interface XHLaunchAdDownload()

@property (strong, nonatomic) NSURLSession *session;
@property(strong,nonatomic)NSURLSessionDownloadTask *downloadTask;
@property (nonatomic, assign) unsigned long long qyParm_totalLength;
@property (nonatomic, assign) unsigned long long qyParm_currentLength;
@property (nonatomic, copy) XHLaunchAdDownloadProgressBlock progressBlock;
@property (strong, nonatomic) NSURL *url;

@end
@implementation XHLaunchAdDownload

@end

@interface XHLaunchAdImageDownload()<NSURLSessionDownloadDelegate,NSURLSessionTaskDelegate>

@property (nonatomic, copy ) XHLaunchAdDownloadImageCompletedBlock qyParm_completedBlock;

@end
@implementation XHLaunchAdImageDownload

-(nonnull instancetype)initWithURL:(nonnull NSURL *)url delegateQueue:(nonnull NSOperationQueue *)queue progress:(nullable XHLaunchAdDownloadProgressBlock)progressBlock completed:(nullable XHLaunchAdDownloadImageCompletedBlock)qyParm_completedBlock{
    self = [super init];
    if (self) {
        self.url = url;
        self.progressBlock = progressBlock;
        self.qyParm_completedBlock = qyParm_completedBlock;
        NSURLSessionConfiguration * qyParm_sessionConfiguration = [NSURLSessionConfiguration defaultSessionConfiguration];
        qyParm_sessionConfiguration.timeoutIntervalForRequest = 15.0;
        self.session = [NSURLSession sessionWithConfiguration:qyParm_sessionConfiguration
                                                     delegate:self
                                                delegateQueue:queue];
        self.downloadTask =  [self.session downloadTaskWithRequest:[NSURLRequest requestWithURL:url]];
        [self.downloadTask resume];
    }
    return self;
}

- (void)URLSession:(NSURLSession *)session
      downloadTask:(NSURLSessionDownloadTask *)downloadTask
didFinishDownloadingToURL:(NSURL *)location {
    NSData *data = [NSData dataWithContentsOfURL:location];
    UIImage *image = [UIImage imageWithData:data];
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.qyParm_completedBlock) {
            self.qyParm_completedBlock(image,data, nil);
            self.qyParm_completedBlock = nil;
        }
        if ([self.delegate respondsToSelector:@selector(downloadFinishWithURL:)]) {
            [self.delegate downloadFinishWithURL:self.url];
        }
    });
    [self.session invalidateAndCancel];
    self.session = nil;
}

- (void)URLSession:(NSURLSession *)session downloadTask:(NSURLSessionDownloadTask *)downloadTask didWriteData:(int64_t)bytesWritten totalBytesWritten:(int64_t)totalBytesWritten totalBytesExpectedToWrite:(int64_t)totalBytesExpectedToWrite {
    self.qyParm_currentLength = totalBytesWritten;
    self.qyParm_totalLength = totalBytesExpectedToWrite;
    if (self.progressBlock) {
        self.progressBlock(self.qyParm_totalLength, self.qyParm_currentLength);
    }
}

- (void)URLSession:(NSURLSession *)session task:(NSURLSessionTask *)task didCompleteWithError:(NSError *)error {
    if (error){
        XHLaunchAdLog(@"error = %@",error);
        dispatch_async(dispatch_get_main_queue(), ^{
            if (self.qyParm_completedBlock) {
                self.qyParm_completedBlock(nil,nil, error);
            }
            self.qyParm_completedBlock = nil;
        });
    }
}

- (void)URLSession:(NSURLSession *)session didReceiveChallenge:(NSURLAuthenticationChallenge *)challenge completionHandler:(void (^)(NSURLSessionAuthChallengeDisposition, NSURLCredential *))completionHandler{
    NSURLProtectionSpace *protectionSpace = challenge.protectionSpace;
    if ([protectionSpace.authenticationMethod isEqualToString:NSURLAuthenticationMethodServerTrust]) {
        SecTrustRef serverTrust = protectionSpace.serverTrust;
        completionHandler(NSURLSessionAuthChallengeUseCredential, [NSURLCredential credentialForTrust:serverTrust]);
    } else {
        completionHandler(NSURLSessionAuthChallengePerformDefaultHandling, nil);
    }
}

@end

@interface XHLaunchAdVideoDownload()<NSURLSessionDownloadDelegate,NSURLSessionTaskDelegate>

@property (nonatomic, copy ) XHLaunchAdDownloadVideoCompletedBlock qyParm_completedBlock;
@end
@implementation XHLaunchAdVideoDownload

-(nonnull instancetype)initWithURL:(nonnull NSURL *)url delegateQueue:(nonnull NSOperationQueue *)queue progress:(nullable XHLaunchAdDownloadProgressBlock)progressBlock completed:(nullable XHLaunchAdDownloadVideoCompletedBlock)qyParm_completedBlock{
    self = [super init];
    if (self) {
        self.url = url;
        self.progressBlock = progressBlock;
        _qyParm_completedBlock = qyParm_completedBlock;
        NSURLSessionConfiguration * qyParm_sessionConfiguration = [NSURLSessionConfiguration defaultSessionConfiguration];
        qyParm_sessionConfiguration.timeoutIntervalForRequest = 15.0;
        self.session = [NSURLSession sessionWithConfiguration:qyParm_sessionConfiguration
                                                     delegate:self
                                                delegateQueue:queue];
        self.downloadTask =  [self.session downloadTaskWithRequest:[NSURLRequest requestWithURL:url]];
        [self.downloadTask resume];
    }
    return self;
}

- (void)URLSession:(NSURLSession *)session
      downloadTask:(NSURLSessionDownloadTask *)downloadTask
didFinishDownloadingToURL:(NSURL *)location {
    NSError *error=nil;
    NSURL *toURL = [NSURL fileURLWithPath:[QYCLA_XHLaunchAdCache videoPathWithURL:self.url]];
    [[NSFileManager defaultManager] copyItemAtURL:location toURL:toURL error:&error];
    if(error)  XHLaunchAdLog(@"error = %@",error);
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.qyParm_completedBlock) {
            if(!error){
                self.qyParm_completedBlock(toURL,nil);
            }else{
                self.qyParm_completedBlock(nil,error);
            }
            self.qyParm_completedBlock = nil;
        }
        if ([self.delegate respondsToSelector:@selector(downloadFinishWithURL:)]) {
            [self.delegate downloadFinishWithURL:self.url];
        }
    });
    [self.session invalidateAndCancel];
    self.session = nil;
}

- (void)URLSession:(NSURLSession *)session downloadTask:(NSURLSessionDownloadTask *)downloadTask didWriteData:(int64_t)bytesWritten totalBytesWritten:(int64_t)totalBytesWritten totalBytesExpectedToWrite:(int64_t)totalBytesExpectedToWrite {
    self.qyParm_currentLength = totalBytesWritten;
    self.qyParm_totalLength = totalBytesExpectedToWrite;
    if (self.progressBlock) {
        self.progressBlock(self.qyParm_totalLength, self.qyParm_currentLength);
    }
}

- (void)URLSession:(NSURLSession *)session task:(NSURLSessionTask *)task didCompleteWithError:(NSError *)error {
    if (error){
        XHLaunchAdLog(@"error = %@",error);
        dispatch_async(dispatch_get_main_queue(), ^{
            if (self.qyParm_completedBlock) {
                self.qyParm_completedBlock(nil, error);
            }
            self.qyParm_completedBlock = nil;
        });
    }
}
@end

@interface QYCLA_XHLaunchAdDownloader()<XHLaunchAdDownloadDelegate>
@property (strong, nonatomic, nonnull) NSOperationQueue *qyParm_downloadImageQueue;
@property (strong, nonatomic, nonnull) NSOperationQueue *qyParm_downloadVideoQueue;
@property (strong, nonatomic) NSMutableDictionary *qyParm_allDownloadDict;
@end

@implementation QYCLA_XHLaunchAdDownloader

+(nonnull instancetype )sharedDownloader{
    static QYCLA_XHLaunchAdDownloader *instance = nil;
    static dispatch_once_t oneToken;
    dispatch_once(&oneToken,^{
        instance = [[QYCLA_XHLaunchAdDownloader alloc] init];
    });
    return instance;
}

- (instancetype)init{
    self = [super init];
    if (self) {
        _qyParm_downloadImageQueue = [NSOperationQueue new];
        _qyParm_downloadImageQueue.maxConcurrentOperationCount = 6;
        _qyParm_downloadImageQueue.name = kHMD("com.it7090.XHLaunchAdDownloadImageQueue");

        _qyParm_downloadVideoQueue = [NSOperationQueue new];
        _qyParm_downloadVideoQueue.maxConcurrentOperationCount = 3;
        _qyParm_downloadVideoQueue.name = kHMD("com.it7090.XHLaunchAdDownloadVideoQueue");

        XHLaunchAdLog(@"XHLaunchAdCachePath:%@",[QYCLA_XHLaunchAdCache xhLaunchAdCachePath]);
    }
    return self;
}

- (void)downloadImageWithURL:(nonnull NSURL *)url progress:(nullable XHLaunchAdDownloadProgressBlock)progressBlock completed:(nullable XHLaunchAdDownloadImageCompletedBlock)qyParm_completedBlock{
    NSString *key = [self keyWithURL:url];
    if(self.qyParm_allDownloadDict[key]) return;
    XHLaunchAdImageDownload * download = [[XHLaunchAdImageDownload alloc] initWithURL:url delegateQueue:_qyParm_downloadImageQueue progress:progressBlock completed:qyParm_completedBlock];
    download.delegate = self;
    [self.qyParm_allDownloadDict setObject:download forKey:key];
}

- (void)downloadImageAndCacheWithURL:(nonnull NSURL *)url completed:(void(^)(BOOL result))qyParm_completedBlock{
    if(url == nil){
         if(qyParm_completedBlock) qyParm_completedBlock(NO);
         return;
    }
    [self downloadImageWithURL:url progress:nil completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error) {
        if(error){
            if(qyParm_completedBlock) qyParm_completedBlock(NO);
        }else{
            [QYCLA_XHLaunchAdCache async_saveImageData:data imageURL:url completed:^(BOOL result, NSURL * _Nonnull URL) {
                if(qyParm_completedBlock) qyParm_completedBlock(result);
            }];
        }
    }];
}

-(void)downLoadImageAndCacheWithURLArray:(NSArray<NSURL *> *)urlArray{
    [self downLoadImageAndCacheWithURLArray:urlArray completed:nil];
}

- (void)downLoadImageAndCacheWithURLArray:(nonnull NSArray <NSURL *> * )urlArray completed:(nullable XHLaunchAdBatchDownLoadAndCacheCompletedBlock)qyParm_completedBlock{
    if(urlArray.count==0) return;
    __block NSMutableArray * qyParm_resultArray = [[NSMutableArray alloc] init];
    dispatch_group_t downLoadGroup = dispatch_group_create();
    [urlArray enumerateObjectsUsingBlock:^(NSURL *url, NSUInteger idx, BOOL *stop) {
        if(![QYCLA_XHLaunchAdCache checkImageInCacheWithURL:url]){
            dispatch_group_enter(downLoadGroup);
            [self downloadImageAndCacheWithURL:url completed:^(BOOL result) {
                dispatch_group_leave(downLoadGroup);
                [qyParm_resultArray addObject:@{kHMD("url"):url.absoluteString,kHMD("result"):@(result)}];

            }];
        }else{
          [qyParm_resultArray addObject:@{kHMD("url"):url.absoluteString,kHMD("result"):@(YES)}];

        }
    }];
    dispatch_group_notify(downLoadGroup, dispatch_get_main_queue(), ^{
        if(qyParm_completedBlock) qyParm_completedBlock(qyParm_resultArray);
    });
}

- (void)downloadVideoWithURL:(nonnull NSURL *)url progress:(nullable XHLaunchAdDownloadProgressBlock)progressBlock completed:(nullable XHLaunchAdDownloadVideoCompletedBlock)qyParm_completedBlock{
    NSString *key = [self keyWithURL:url];
    if(self.qyParm_allDownloadDict[key]) return;
    XHLaunchAdVideoDownload * download = [[XHLaunchAdVideoDownload alloc] initWithURL:url delegateQueue:_qyParm_downloadVideoQueue progress:progressBlock completed:qyParm_completedBlock];
    download.delegate = self;
    [self.qyParm_allDownloadDict setObject:download forKey:key];
}

- (void)downloadVideoAndCacheWithURL:(nonnull NSURL *)url completed:(void(^)(BOOL result))qyParm_completedBlock{
    if(url == nil){
        if(qyParm_completedBlock) qyParm_completedBlock(NO);
        return;
    }
    [self downloadVideoWithURL:url progress:nil completed:^(NSURL * _Nullable location, NSError * _Nullable error) {
        if(error){
            if(qyParm_completedBlock) qyParm_completedBlock(NO);
        }else{
            [QYCLA_XHLaunchAdCache async_saveVideoAtLocation:location URL:url completed:^(BOOL result, NSURL * _Nonnull URL) {
                if(qyParm_completedBlock) qyParm_completedBlock(result);
            }];
        }
    }];
}

- (void)downLoadVideoAndCacheWithURLArray:(nonnull NSArray <NSURL *> * )urlArray{
    [self downLoadVideoAndCacheWithURLArray:urlArray completed:nil];
}

- (void)downLoadVideoAndCacheWithURLArray:(nonnull NSArray <NSURL *> * )urlArray completed:(nullable XHLaunchAdBatchDownLoadAndCacheCompletedBlock)qyParm_completedBlock{
    if(urlArray.count==0) return;
    __block NSMutableArray * qyParm_resultArray = [[NSMutableArray alloc] init];
    dispatch_group_t downLoadGroup = dispatch_group_create();
    [urlArray enumerateObjectsUsingBlock:^(NSURL *url, NSUInteger idx, BOOL *stop) {
        if(![QYCLA_XHLaunchAdCache checkVideoInCacheWithURL:url]){
             dispatch_group_enter(downLoadGroup);
            [self downloadVideoAndCacheWithURL:url completed:^(BOOL result) {
               dispatch_group_leave(downLoadGroup);
                [qyParm_resultArray addObject:@{kHMD("url"):url.absoluteString,kHMD("result"):@(result)}];

            }];
        }else{
           [qyParm_resultArray addObject:@{kHMD("url"):url.absoluteString,kHMD("result"):@(YES)}];

        }
    }];
    dispatch_group_notify(downLoadGroup, dispatch_get_main_queue(), ^{
        if(qyParm_completedBlock) qyParm_completedBlock(qyParm_resultArray);
    });
}

- (NSMutableDictionary *)qyParm_allDownloadDict {
    if (!_qyParm_allDownloadDict) {
        _qyParm_allDownloadDict = [[NSMutableDictionary alloc] init];
    }
    return _qyParm_allDownloadDict;
}

- (void)downloadFinishWithURL:(NSURL *)url{
    [self.qyParm_allDownloadDict removeObjectForKey:[self keyWithURL:url]];
}

-(NSString *)keyWithURL:(NSURL *)url{
    return [QYCLA_XHLaunchAdCache md5String:url.absoluteString];
}

@end

