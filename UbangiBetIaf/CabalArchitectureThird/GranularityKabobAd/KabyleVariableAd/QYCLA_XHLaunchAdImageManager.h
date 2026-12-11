//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "QYCLA_XHLaunchAdDownloader.h"

typedef NS_OPTIONS(NSUInteger, XHLaunchAdImageOptions) {
    


    XHLaunchAdImageDefault = 1 << 0,
    


    XHLaunchAdImageOnlyLoad = 1 << 1,
    


    XHLaunchAdImageRefreshCached = 1 << 2 ,
    


    XHLaunchAdImageCacheInBackground = 1 << 3
};

typedef void(^XHExternalCompletionBlock)(UIImage * _Nullable image,NSData * _Nullable imageData, NSError * _Nullable error, NSURL * _Nullable imageURL);

@interface QYCLA_XHLaunchAdImageManager : NSObject

+(nonnull instancetype )sharedManager;
- (void)loadImageWithURL:(nullable NSURL *)url options:(XHLaunchAdImageOptions)options progress:(nullable XHLaunchAdDownloadProgressBlock)progressBlock completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock;

@end
