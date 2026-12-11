

#import <UIKit/UIKit.h>

#import "QYCLA_FLAnimatedImageView.h"


#ifndef NS_DESIGNATED_INITIALIZER
    #if __has_attribute(objc_designated_initializer)
        #define NS_DESIGNATED_INITIALIZER __attribute((objc_designated_initializer))
    #else
        #define NS_DESIGNATED_INITIALIZER
    #endif
#endif

extern const NSTimeInterval kFLAnimatedImageDelayTimeIntervalMinimum;

@interface QYCLA_FLAnimatedImage : NSObject

@property (nonatomic, strong, readonly) UIImage *qyParm_posterImage; 
@property (nonatomic, assign, readonly) CGSize size; 

@property (nonatomic, assign, readonly) NSUInteger qyParm_loopCount; 
@property (nonatomic, strong, readonly) NSDictionary *qyParm_delayTimesForIndexes; 
@property (nonatomic, assign, readonly) NSUInteger qyParm_frameCount; 

@property (nonatomic, assign, readonly) NSUInteger qyParm_frameCacheSizeCurrent; 
@property (nonatomic, assign) NSUInteger qyParm_frameCacheSizeMax; 

- (UIImage *)imageLazilyCachedAtIndex:(NSUInteger)index;

+ (CGSize)sizeForImage:(id)image;

- (instancetype)initWithAnimatedGIFData:(NSData *)data;
- (instancetype)initWithAnimatedGIFData:(NSData *)data optimalFrameCacheSize:(NSUInteger)optimalFrameCacheSize qyParm_predrawingEnabled:(BOOL)isPredrawingEnabled NS_DESIGNATED_INITIALIZER;
+ (instancetype)animatedImageWithGIFData:(NSData *)data;

@property (nonatomic, strong, readonly) NSData *data; 

@end

typedef NS_ENUM(NSUInteger, FLLogLevel) {
    FLLogLevelNone = 0,
    FLLogLevelError,
    FLLogLevelWarn,
    FLLogLevelInfo,
    FLLogLevelDebug,
    FLLogLevelVerbose
};

@interface QYCLA_FLAnimatedImage (Logging)

+ (void)setLogBlock:(void (^)(NSString *logString, FLLogLevel logLevel))logBlock logLevel:(FLLogLevel)logLevel;
+ (void)logStringFromBlock:(NSString *(^)(void))stringBlock withLevel:(FLLogLevel)level;

@end

#define FLLog(logLevel, format, ...) [QYCLA_FLAnimatedImage logStringFromBlock:^NSString *{ return [NSString stringWithFormat:(format), ## __VA_ARGS__]; } withLevel:(logLevel)]

@interface FLWeakProxy : NSProxy

+ (instancetype)weakProxyForObject:(id)targetObject;

@end
