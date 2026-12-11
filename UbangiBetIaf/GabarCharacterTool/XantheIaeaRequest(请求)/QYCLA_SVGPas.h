
#import <Foundation/Foundation.h>
#import <SVGAParser.h>
#import <SVGAPlayer.h>
#import <SVGAVideoEntity.h>

#define KKPSVG  [QYCLA_SVGPas sharedInstance]

NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_SVGPas : NSObject

+ (instancetype)sharedInstance;

- (void)play:(NSString *)url completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock;
- (void)play:(NSString *)url completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock failureBlock:(void ( ^ _Nullable)(NSError * _Nullable error))failureBlock;

- (void)playByName:(NSString *)name completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock;

/// 无bundle
- (void)playByName2:(NSString *)name completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock;


- (void)parseUrl:(NSString *)url completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock;

- (void)parseUrl:(NSString *)url completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock failureBlock:(void ( ^ _Nullable)(NSError * _Nullable error))failureBlock;

@end

NS_ASSUME_NONNULL_END
