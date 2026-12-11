//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd


//  GitHub:https://github.com/CoderZhuXH
//  简书:https://www.jianshu.com/u/acf1a1f12e0f
//  掘金:https://juejin.im/user/59b50d3cf265da066d331a06

//  使用说明:https://github.com/CoderZhuXH/XHLaunchAd/blob/master/README.md

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "QYCLA_XHLaunchAdConfiguration.h"
#import "QYCLA_XHLaunchAdConst.h"
#import "QYCLA_XHLaunchImageView.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_XHLaunchAd;
@protocol XHLaunchAdDelegate <NSObject>
@optional




- (void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd clickAndOpenModel:(id)qyParm_openModel clickPoint:(CGPoint)qyParm_clickPoint;




- (void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd clickSkipButton:(UIButton *)qyParm_skipButton;




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd imageDownLoadFinish:(UIImage *)image imageData:(NSData *)imageData;




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd videoDownLoadFinish:(NSURL *)pathURL;




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd videoDownLoadProgress:(float)progress total:(unsigned long long)total current:(unsigned long long)current;




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd qyParm_customSkipView:(UIView *)qyParm_customSkipView duration:(NSInteger)duration;




-(void)xhLaunchAdShowFinish:(QYCLA_XHLaunchAd *)launchAd;




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd launchAdImageView:(UIImageView *)launchAdImageView URL:(NSURL *)url;


- (void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd clickAndOpenURLString:(NSString *)qyParm_openURLString XHLaunchAdDeprecated("请使用xhLaunchAd:clickAndOpenModel.clickPoint:");
- (void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd clickAndOpenURLString:(NSString *)qyParm_openURLString qyParm_clickPoint:(CGPoint)qyParm_clickPoint XHLaunchAdDeprecated("请使用xhLaunchAd:clickAndOpenModel.clickPoint:");
-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd imageDownLoadFinish:(UIImage *)image XHLaunchAdDeprecated("请使用xhLaunchAd:imageDownLoadFinish:imageData:");
-(void)xhLaunchShowFinish:(QYCLA_XHLaunchAd *)launchAd XHLaunchAdDeprecated("请使用xhLaunchAdShowFinish:");

@end

@interface QYCLA_XHLaunchAd : NSObject

@property(nonatomic,assign) id<XHLaunchAdDelegate> delegate;




+(void)setLaunchSourceType:(SourceType)sourceType;




+(void)setQyParm_waitDataDuration:(NSInteger )qyParm_waitDataDuration;




+(QYCLA_XHLaunchAd *)imageAdWithImageAdConfiguration:(XHLaunchImageAdConfiguration *)imageAdconfiguration;




+(QYCLA_XHLaunchAd *)imageAdWithImageAdConfiguration:(XHLaunchImageAdConfiguration *)imageAdconfiguration delegate:(nullable id)delegate;




+(QYCLA_XHLaunchAd *)videoAdWithVideoAdConfiguration:(XHLaunchVideoAdConfiguration *)videoAdconfiguration;




+(QYCLA_XHLaunchAd *)videoAdWithVideoAdConfiguration:(XHLaunchVideoAdConfiguration *)videoAdconfiguration delegate:(nullable id)delegate;




+(void)downLoadImageAndCacheWithURLArray:(NSArray <NSURL *> * )urlArray;




+(void)downLoadImageAndCacheWithURLArray:(NSArray <NSURL *> * )urlArray completed:(nullable XHLaunchAdBatchDownLoadAndCacheCompletedBlock)qyParm_completedBlock;




+(void)downLoadVideoAndCacheWithURLArray:(NSArray <NSURL *> * )urlArray;




+(void)downLoadVideoAndCacheWithURLArray:(NSArray <NSURL *> * )urlArray completed:(nullable XHLaunchAdBatchDownLoadAndCacheCompletedBlock)qyParm_completedBlock;





+(void)removeAndAnimated:(BOOL)animated;




+(BOOL)checkImageInCacheWithURL:(NSURL *)url;




+(BOOL)checkVideoInCacheWithURL:(NSURL *)url;




+(NSString *)cacheImageURLString;




+(NSString *)cacheVideoURLString;




+(void)clearDiskCache;




+(void)clearDiskCacheWithImageUrlArray:(NSArray<NSURL *> *)imageUrlArray;




+(void)clearDiskCacheExceptImageUrlArray:(NSArray<NSURL *> *)exceptImageUrlArray;




+(void)clearDiskCacheWithVideoUrlArray:(NSArray<NSURL *> *)videoUrlArray;




+(void)clearDiskCacheExceptVideoUrlArray:(NSArray<NSURL *> *)exceptVideoUrlArray;




+(float)diskCacheSize;




+(NSString *)xhLaunchAdCachePath;

+(void)skipAction XHLaunchAdDeprecated("请使用removeAndAnimated:");
+(void)setLaunchImagesSource:(LaunchImagesSource)launchImagesSource XHLaunchAdDeprecated("请使用setLaunchSourceType:");

@end
NS_ASSUME_NONNULL_END
