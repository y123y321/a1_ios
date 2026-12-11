//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import "QYCLA_XHLaunchAdImageManager.h"
#import "QYCLA_XHLaunchAdCache.h"

@interface QYCLA_XHLaunchAdImageManager()

@property(nonatomic,strong) QYCLA_XHLaunchAdDownloader *qyParm_downloader;
@end

@implementation QYCLA_XHLaunchAdImageManager

+(nonnull instancetype )sharedManager{
    static QYCLA_XHLaunchAdImageManager *instance = nil;
    static dispatch_once_t oneToken;
    dispatch_once(&oneToken,^{
        instance = [[QYCLA_XHLaunchAdImageManager alloc] init];
        
    });
    return instance;
}

- (instancetype)init{
    self = [super init];
    if (self) {
        _qyParm_downloader = [QYCLA_XHLaunchAdDownloader sharedDownloader];
    }
    return self;
}

- (void)loadImageWithURL:(nullable NSURL *)url options:(XHLaunchAdImageOptions)options progress:(nullable XHLaunchAdDownloadProgressBlock)progressBlock completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock{
    if(!options) options = XHLaunchAdImageDefault;
    if(options & XHLaunchAdImageOnlyLoad){
        [_qyParm_downloader downloadImageWithURL:url progress:progressBlock completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error) {
            if(qyParm_completedBlock) qyParm_completedBlock(image,data,error,url);
        }];
    }else if (options & XHLaunchAdImageRefreshCached){
        NSData *imageData = [QYCLA_XHLaunchAdCache getCacheImageDataWithURL:url];
        UIImage *image =  [UIImage imageWithData:imageData];
        if(image && qyParm_completedBlock) qyParm_completedBlock(image,imageData,nil,url);
        [_qyParm_downloader downloadImageWithURL:url progress:progressBlock completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error) {
            if(qyParm_completedBlock) qyParm_completedBlock(image,data,error,url);
            [QYCLA_XHLaunchAdCache async_saveImageData:data imageURL:url completed:nil];
        }];
    }else if (options & XHLaunchAdImageCacheInBackground){
        NSData *imageData = [QYCLA_XHLaunchAdCache getCacheImageDataWithURL:url];
        UIImage *image =  [UIImage imageWithData:imageData];
        if(image && qyParm_completedBlock){
            qyParm_completedBlock(image,imageData,nil,url);
        }else{
            [_qyParm_downloader downloadImageWithURL:url progress:progressBlock completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error) {
                [QYCLA_XHLaunchAdCache async_saveImageData:data imageURL:url completed:nil];
            }];
        }
    }else{
        NSData *imageData = [QYCLA_XHLaunchAdCache getCacheImageDataWithURL:url];
        UIImage *image =  [UIImage imageWithData:imageData];
        if(image && qyParm_completedBlock){
            qyParm_completedBlock(image,imageData,nil,url);
        }else{
            [_qyParm_downloader downloadImageWithURL:url progress:progressBlock completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error) {
                if(qyParm_completedBlock) qyParm_completedBlock(image,data,error,url);
                [QYCLA_XHLaunchAdCache async_saveImageData:data imageURL:url completed:nil];
            }];
        }
    }
}

@end
