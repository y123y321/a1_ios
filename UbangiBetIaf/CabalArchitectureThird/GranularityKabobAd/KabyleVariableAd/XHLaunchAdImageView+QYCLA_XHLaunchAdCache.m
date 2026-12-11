//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import "XHLaunchAdImageView+QYCLA_XHLaunchAdCache.h"
#import "QYCLA_FLAnimatedImage.h"
#import "QYCLA_XHLaunchAdConst.h"

@implementation XHLaunchAdImageView (QYCLA_XHLaunchAdCache)
- (void)xh_setImageWithURL:(nonnull NSURL *)url{
    [self xh_setImageWithURL:url placeholderImage:nil];
}

- (void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder{
    [self xh_setImageWithURL:url placeholderImage:placeholder options:XHLaunchAdImageDefault];
}

-(void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder options:(XHLaunchAdImageOptions)options{
    [self xh_setImageWithURL:url placeholderImage:placeholder options:options completed:nil];
}

- (void)xh_setImageWithURL:(nonnull NSURL *)url completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock {
    
    [self xh_setImageWithURL:url placeholderImage:nil completed:qyParm_completedBlock];
}

- (void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock{
    [self xh_setImageWithURL:url placeholderImage:placeholder options:XHLaunchAdImageDefault completed:qyParm_completedBlock];
}

-(void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder options:(XHLaunchAdImageOptions)options completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock{
    [self xh_setImageWithURL:url placeholderImage:placeholder qyParm_GIFImageCycleOnce:NO options:options GIFImageCycleOnceFinish:nil completed:qyParm_completedBlock ];
}

- (void)xh_setImageWithURL:(nonnull NSURL *)url placeholderImage:(nullable UIImage *)placeholder qyParm_GIFImageCycleOnce:(BOOL)qyParm_GIFImageCycleOnce options:(XHLaunchAdImageOptions)options GIFImageCycleOnceFinish:(void(^_Nullable)(void))cycleOnceFinishBlock completed:(nullable XHExternalCompletionBlock)qyParm_completedBlock {
    if(placeholder) self.image = placeholder;
    if(!url) return;
    XHWeakSelf
    [[QYCLA_XHLaunchAdImageManager sharedManager] loadImageWithURL:url options:options progress:nil completed:^(UIImage * _Nullable image,  NSData *_Nullable imageData, NSError * _Nullable error, NSURL * _Nullable imageURL) {
        if(!error){
            if(XHISGIFTypeWithData(imageData)){
                weakSelf.image = nil;
                weakSelf.animatedImage = [QYCLA_FLAnimatedImage animatedImageWithGIFData:imageData];
                weakSelf.qyParm_loopCompletionBlock = ^(NSUInteger loopCountRemaining) {
                    if(qyParm_GIFImageCycleOnce){
                       [weakSelf stopAnimating];
                        XHLaunchAdLog(@"GIF不循环,播放完成");
                        if(cycleOnceFinishBlock) cycleOnceFinishBlock();
                    }
                };
            }else{
                weakSelf.image = image;
                weakSelf.animatedImage = nil;
            }
        }
        if(qyParm_completedBlock) qyParm_completedBlock(image,imageData,error,imageURL);
    }];
}

@end
