//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import "QYCLA_XHLaunchAdView.h"
#import "QYCLA_XHLaunchAdImageManager.h"

@interface XHLaunchAdImageView (QYCLA_XHLaunchAdCache)




- (void)xh_setImageWithURL:(nonnull NSURL *)url;




- (void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder;




- (void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder options:(XHLaunchAdImageOptions)options;




- (void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock;




- (void)xh_setImageWithURL:(nonnull NSURL *)url completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock;





- (void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder options:(XHLaunchAdImageOptions)options completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock;




- (void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder qyParm_GIFImageCycleOnce:(BOOL)qyParm_GIFImageCycleOnce options:(XHLaunchAdImageOptions)options GIFImageCycleOnceFinish:(void(^_Nullable)(void))cycleOnceFinishBlock completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock ;

@end
