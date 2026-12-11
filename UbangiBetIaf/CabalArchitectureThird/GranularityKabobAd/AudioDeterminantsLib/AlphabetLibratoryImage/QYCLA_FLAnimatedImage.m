

#import "QYCLA_FLAnimatedImage.h"
#import <ImageIO/ImageIO.h>
#import <MobileCoreServices/MobileCoreServices.h>


#ifndef BYTE_SIZE
    #define BYTE_SIZE 8 
#endif

#define MEGABYTE (1024 * 1024)

// This is how the fastest browsers do it as per 2012: http://nullsleep.tumblr.com/post/16524517190/animated-gif-minimum-frame-delay-browser-compatibility
const NSTimeInterval kFLAnimatedImageDelayTimeIntervalMinimum = 0.02;

typedef NS_ENUM(NSUInteger, FLAnimatedImageDataSizeCategory) {
    FLAnimatedImageDataSizeCategoryAll = 10,       
    FLAnimatedImageDataSizeCategoryDefault = 75,   
    FLAnimatedImageDataSizeCategoryOnDemand = 250, 
    FLAnimatedImageDataSizeCategoryUnsupported     
};

typedef NS_ENUM(NSUInteger, FLAnimatedImageFrameCacheSize) {
    FLAnimatedImageFrameCacheSizeNoLimit = 0,                
    FLAnimatedImageFrameCacheSizeLowMemory = 1,              
    FLAnimatedImageFrameCacheSizeGrowAfterMemoryWarning = 2, 
    FLAnimatedImageFrameCacheSizeDefault = 5                 
};


#if defined(DEBUG) && DEBUG
@protocol FLAnimatedImageDebugDelegate <NSObject>
@optional
- (void)debug_animatedImage:(QYCLA_FLAnimatedImage *)animatedImage didUpdateCachedFrames:(NSIndexSet *)indexesOfFramesInCache;
- (void)debug_animatedImage:(QYCLA_FLAnimatedImage *)animatedImage didRequestCachedFrame:(NSUInteger)index;
- (CGFloat)debug_animatedImagePredrawingSlowdownFactor:(QYCLA_FLAnimatedImage *)animatedImage;
@end
#endif


@interface QYCLA_FLAnimatedImage ()

@property (nonatomic, assign, readonly) NSUInteger qyParm_frameCacheSizeOptimal; 
@property (nonatomic, assign, readonly, getter=isPredrawingEnabled) BOOL qyParm_predrawingEnabled; 
@property (nonatomic, assign) NSUInteger qyParm_frameCacheSizeMaxInternal; 
@property (nonatomic, assign) NSUInteger qyParm_requestedFrameIndex; 
@property (nonatomic, assign, readonly) NSUInteger qyParm_posterImageFrameIndex; 
@property (nonatomic, strong, readonly) NSMutableDictionary *qyParm_cachedFramesForIndexes;
@property (nonatomic, strong, readonly) NSMutableIndexSet *qyParm_cachedFrameIndexes; 
@property (nonatomic, strong, readonly) NSMutableIndexSet *qyParm_requestedFrameIndexes; 
@property (nonatomic, strong, readonly) NSIndexSet *qyParm_allFramesIndexSet; 
@property (nonatomic, assign) NSUInteger qyParm_memoryWarningCount;
@property (nonatomic, strong, readonly) dispatch_queue_t qyParm_serialQueue;
@property (nonatomic, strong, readonly) __attribute__((NSObject)) CGImageSourceRef imageSource;

@property (nonatomic, strong, readonly) QYCLA_FLAnimatedImage *qyParm_weakProxy;

#if defined(DEBUG) && DEBUG
@property (nonatomic, weak) id<FLAnimatedImageDebugDelegate> debug_delegate;
#endif

@end


static NSHashTable *allAnimatedImagesWeak;

@implementation QYCLA_FLAnimatedImage


- (NSUInteger)qyParm_frameCacheSizeCurrent
{
    NSUInteger qyParm_frameCacheSizeCurrent = self.qyParm_frameCacheSizeOptimal;
    
    if (self.qyParm_frameCacheSizeMax > FLAnimatedImageFrameCacheSizeNoLimit) {
        qyParm_frameCacheSizeCurrent = MIN(qyParm_frameCacheSizeCurrent, self.qyParm_frameCacheSizeMax);
    }
    
    if (self.qyParm_frameCacheSizeMaxInternal > FLAnimatedImageFrameCacheSizeNoLimit) {
        qyParm_frameCacheSizeCurrent = MIN(qyParm_frameCacheSizeCurrent, self.qyParm_frameCacheSizeMaxInternal);
    }
    
    return qyParm_frameCacheSizeCurrent;
}


- (void)setQyParm_frameCacheSizeMax:(NSUInteger)qyParm_frameCacheSizeMax
{
    if (_qyParm_frameCacheSizeMax != qyParm_frameCacheSizeMax) {
        
        BOOL willFrameCacheSizeShrink = (qyParm_frameCacheSizeMax < self.qyParm_frameCacheSizeCurrent);
        
        _qyParm_frameCacheSizeMax = qyParm_frameCacheSizeMax;
        
        if (willFrameCacheSizeShrink) {
            [self purgeFrameCacheIfNeeded];
        }
    }
}



- (void)setQyParm_frameCacheSizeMaxInternal:(NSUInteger)qyParm_frameCacheSizeMaxInternal
{
    if (_qyParm_frameCacheSizeMaxInternal != qyParm_frameCacheSizeMaxInternal) {
        
        BOOL willFrameCacheSizeShrink = (qyParm_frameCacheSizeMaxInternal < self.qyParm_frameCacheSizeCurrent);
        
        _qyParm_frameCacheSizeMaxInternal = qyParm_frameCacheSizeMaxInternal;
        
        if (willFrameCacheSizeShrink) {
            [self purgeFrameCacheIfNeeded];
        }
    }
}



+ (void)initialize
{
    if (self == [QYCLA_FLAnimatedImage class]) {
        allAnimatedImagesWeak = [NSHashTable weakObjectsHashTable];
        
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidReceiveMemoryWarningNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
            NSAssert([NSThread isMainThread], @"Received memory warning on non-main thread");
            NSArray *images = nil;
            @synchronized(allAnimatedImagesWeak) {
                images = [[allAnimatedImagesWeak allObjects] copy];
            }
            [images makeObjectsPerformSelector:@selector(didReceiveMemoryWarning:) withObject:note];
        }];
    }
}


- (instancetype)init
{
    QYCLA_FLAnimatedImage *animatedImage = [self initWithAnimatedGIFData:nil];
    if (!animatedImage) {
        FLLog(FLLogLevelError, kHMD("Use `-initWithAnimatedGIFData:` and supply the animated GIF data as an argument to initialize an object of type `FLAnimatedImage`."));

    }
    return animatedImage;
}


- (instancetype)initWithAnimatedGIFData:(NSData *)data
{
    return [self initWithAnimatedGIFData:data optimalFrameCacheSize:0 qyParm_predrawingEnabled:YES];
}

- (instancetype)initWithAnimatedGIFData:(NSData *)data optimalFrameCacheSize:(NSUInteger)optimalFrameCacheSize qyParm_predrawingEnabled:(BOOL)isPredrawingEnabled
{
    BOOL hasData = ([data length] > 0);
    if (!hasData) {
        FLLog(FLLogLevelError, kHMD("No animated GIF data supplied."));

        return nil;
    }
    
    self = [super init];
    if (self) {
        
        _data = data;
        _qyParm_predrawingEnabled = isPredrawingEnabled;
        
        _qyParm_cachedFramesForIndexes = [[NSMutableDictionary alloc] init];
        _qyParm_cachedFrameIndexes = [[NSMutableIndexSet alloc] init];
        _qyParm_requestedFrameIndexes = [[NSMutableIndexSet alloc] init];

        _imageSource = CGImageSourceCreateWithData((__bridge CFDataRef)data,
                                                   (__bridge CFDictionaryRef)@{(NSString *)kCGImageSourceShouldCache: @NO});
        if (!_imageSource) {
            FLLog(FLLogLevelError, @"Failed to `CGImageSourceCreateWithData` for animated GIF data %@", data);
            return nil;
        }
        
        CFStringRef imageSourceContainerType = CGImageSourceGetType(_imageSource);
        BOOL isGIFData = UTTypeConformsTo(imageSourceContainerType, kUTTypeGIF);
        if (!isGIFData) {
            FLLog(FLLogLevelError, @"Supplied data is of type %@ and doesn't seem to be GIF data %@", imageSourceContainerType, data);
            return nil;
        }
        
        NSDictionary *imageProperties = (__bridge_transfer NSDictionary *)CGImageSourceCopyProperties(_imageSource, NULL);
        _qyParm_loopCount = [[[imageProperties objectForKey:(id)kCGImagePropertyGIFDictionary] objectForKey:(id)kCGImagePropertyGIFLoopCount] unsignedIntegerValue];
        
        size_t imageCount = CGImageSourceGetCount(_imageSource);
        NSUInteger skippedFrameCount = 0;
        NSMutableDictionary *delayTimesForIndexesMutable = [NSMutableDictionary dictionaryWithCapacity:imageCount];
        for (size_t i = 0; i < imageCount; i++) {
            @autoreleasepool {
                CGImageRef frameImageRef = CGImageSourceCreateImageAtIndex(_imageSource, i, NULL);
                if (frameImageRef) {
                    UIImage *frameImage = [UIImage imageWithCGImage:frameImageRef];
                    if (frameImage) {
                        if (!self.qyParm_posterImage) {
                            _qyParm_posterImage = frameImage;
                            _size = _qyParm_posterImage.size;
                            _qyParm_posterImageFrameIndex = i;
                            [self.qyParm_cachedFramesForIndexes setObject:self.qyParm_posterImage forKey:@(self.qyParm_posterImageFrameIndex)];
                            [self.qyParm_cachedFrameIndexes addIndex:self.qyParm_posterImageFrameIndex];
                        }
                        
                        // Note: It's not in (1/100) of a second qyParm_like still falsely described in the documentation as per iOS 8 (rdar://19507384) but in seconds stored as `kCFNumberFloat32Type`.
                        
                        NSDictionary *frameProperties = (__bridge_transfer NSDictionary *)CGImageSourceCopyPropertiesAtIndex(_imageSource, i, NULL);
                        NSDictionary *framePropertiesGIF = [frameProperties objectForKey:(id)kCGImagePropertyGIFDictionary];
                        
                        NSNumber *delayTime = [framePropertiesGIF objectForKey:(id)kCGImagePropertyGIFUnclampedDelayTime];
                        if (!delayTime) {
                            delayTime = [framePropertiesGIF objectForKey:(id)kCGImagePropertyGIFDelayTime];
                        }
                        const NSTimeInterval kDelayTimeIntervalDefault = 0.1;
                        if (!delayTime) {
                            if (i == 0) {
                                FLLog(FLLogLevelInfo, @"Falling back to default delay time for first frame %@ because none found in GIF properties %@", frameImage, frameProperties);
                                delayTime = @(kDelayTimeIntervalDefault);
                            } else {
                                FLLog(FLLogLevelInfo, @"Falling back to preceding delay time for frame %zu %@ because none found in GIF properties %@", i, frameImage, frameProperties);
                                delayTime = delayTimesForIndexesMutable[@(i - 1)];
                            }
                        }
                        if ([delayTime floatValue] < ((float)kFLAnimatedImageDelayTimeIntervalMinimum - FLT_EPSILON)) {
                            FLLog(FLLogLevelInfo, kHMD("Rounding frame %zu's `delayTime` from %f up to default %f (minimum supported: %f)."), i, [delayTime floatValue], kDelayTimeIntervalDefault, kFLAnimatedImageDelayTimeIntervalMinimum);

                            delayTime = @(kDelayTimeIntervalDefault);
                        }
                        delayTimesForIndexesMutable[@(i)] = delayTime;
                    } else {
                        skippedFrameCount++;
                        FLLog(FLLogLevelInfo, @"Dropping frame %zu because valid `CGImageRef` %@ did result in `nil`-`UIImage`.", i, frameImageRef);
                    }
                    CFRelease(frameImageRef);
                } else {
                    skippedFrameCount++;
                    FLLog(FLLogLevelInfo, @"Dropping frame %zu because failed to `CGImageSourceCreateImageAtIndex` with image source %@", i, _imageSource);
                }
            }
        }
        _qyParm_delayTimesForIndexes = [delayTimesForIndexesMutable copy];
        _qyParm_frameCount = imageCount;
        
        if (self.qyParm_frameCount == 0) {
            FLLog(FLLogLevelInfo, @"Failed to create qyParm_any valid frames for GIF with properties %@", imageProperties);
            return nil;
        } else if (self.qyParm_frameCount == 1) {
            FLLog(FLLogLevelInfo, @"Created valid GIF but with only a single frame. Image properties: %@", imageProperties);
        } else {
        }
        
        if (optimalFrameCacheSize == 0) {
            CGFloat animatedImageDataSize = CGImageGetBytesPerRow(self.qyParm_posterImage.CGImage) * self.size.height * (self.qyParm_frameCount - skippedFrameCount) / MEGABYTE;
            if (animatedImageDataSize <= FLAnimatedImageDataSizeCategoryAll) {
                _qyParm_frameCacheSizeOptimal = self.qyParm_frameCount;
            } else if (animatedImageDataSize <= FLAnimatedImageDataSizeCategoryDefault) {
                _qyParm_frameCacheSizeOptimal = FLAnimatedImageFrameCacheSizeDefault;
            } else {
                _qyParm_frameCacheSizeOptimal = FLAnimatedImageFrameCacheSizeLowMemory;
            }
        } else {
            _qyParm_frameCacheSizeOptimal = optimalFrameCacheSize;
        }
        _qyParm_frameCacheSizeOptimal = MIN(_qyParm_frameCacheSizeOptimal, self.qyParm_frameCount);
        
        _qyParm_allFramesIndexSet = [[NSIndexSet alloc] initWithIndexesInRange:NSMakeRange(0, self.qyParm_frameCount)];
        
        _qyParm_weakProxy = (id)[FLWeakProxy weakProxyForObject:self];
        
        @synchronized(allAnimatedImagesWeak) {
            [allAnimatedImagesWeak addObject:self];
        }
    }
    return self;
}


+ (instancetype)animatedImageWithGIFData:(NSData *)data
{
    QYCLA_FLAnimatedImage *animatedImage = [[QYCLA_FLAnimatedImage alloc] initWithAnimatedGIFData:data];
    return animatedImage;
}


- (void)dealloc
{
    if (_qyParm_weakProxy) {
        [NSObject cancelPreviousPerformRequestsWithTarget:_qyParm_weakProxy];
    }
    
    if (_imageSource) {
        CFRelease(_imageSource);
    }
}



- (UIImage *)imageLazilyCachedAtIndex:(NSUInteger)index
{
    if (index >= self.qyParm_frameCount) {
        FLLog(FLLogLevelWarn, @"Skipping requested frame %lu beyond bounds (total frame count: %lu) for animated image: %@", (unsigned long)index, (unsigned long)self.qyParm_frameCount, self);
        return nil;
    }
    
    self.qyParm_requestedFrameIndex = index;
#if defined(DEBUG) && DEBUG
    if ([self.debug_delegate respondsToSelector:@selector(debug_animatedImage:didRequestCachedFrame:)]) {
        [self.debug_delegate debug_animatedImage:self didRequestCachedFrame:index];
    }
#endif
    
    if ([self.qyParm_cachedFrameIndexes count] < self.qyParm_frameCount) {
        NSMutableIndexSet *frameIndexesToAddToCacheMutable = [self frameIndexesToCache];
        [frameIndexesToAddToCacheMutable removeIndexes:self.qyParm_cachedFrameIndexes];
        [frameIndexesToAddToCacheMutable removeIndexes:self.qyParm_requestedFrameIndexes];
        [frameIndexesToAddToCacheMutable removeIndex:self.qyParm_posterImageFrameIndex];
        NSIndexSet *frameIndexesToAddToCache = [frameIndexesToAddToCacheMutable copy];
        
        if ([frameIndexesToAddToCache count] > 0) {
            [self addFrameIndexesToCache:frameIndexesToAddToCache];
        }
    }
    
    UIImage *image = self.qyParm_cachedFramesForIndexes[@(index)];
    
    [self purgeFrameCacheIfNeeded];
    
    return image;
}


- (void)addFrameIndexesToCache:(NSIndexSet *)frameIndexesToAddToCache
{
    NSRange firstRange = NSMakeRange(self.qyParm_requestedFrameIndex, self.qyParm_frameCount - self.qyParm_requestedFrameIndex);
    NSRange secondRange = NSMakeRange(0, self.qyParm_requestedFrameIndex);
    if (firstRange.length + secondRange.length != self.qyParm_frameCount) {
        FLLog(FLLogLevelWarn, kHMD("Two-part frame cache range doesn't equal full range."));

    }
    
    [self.qyParm_requestedFrameIndexes addIndexes:frameIndexesToAddToCache];
    
    if (!self.qyParm_serialQueue) {
        _qyParm_serialQueue = dispatch_queue_create("com.flipboard.framecachingqueue", DISPATCH_QUEUE_SERIAL);
    }
    
    QYCLA_FLAnimatedImage * __weak weakSelf = self;
    dispatch_async(self.qyParm_serialQueue, ^{
        void (^frameRangeBlock)(NSRange, BOOL *) = ^(NSRange range, BOOL *stop) {
            for (NSUInteger i = range.location; i < NSMaxRange(range); i++) {
#if defined(DEBUG) && DEBUG
                CFTimeInterval predrawBeginTime = CACurrentMediaTime();
#endif
                UIImage *image = [weakSelf imageAtIndex:i];
#if defined(DEBUG) && DEBUG
                CFTimeInterval predrawDuration = CACurrentMediaTime() - predrawBeginTime;
                CFTimeInterval slowdownDuration = 0.0;
                if ([self.debug_delegate respondsToSelector:@selector(debug_animatedImagePredrawingSlowdownFactor:)]) {
                    CGFloat predrawingSlowdownFactor = [self.debug_delegate debug_animatedImagePredrawingSlowdownFactor:self];
                    slowdownDuration = predrawDuration * predrawingSlowdownFactor - predrawDuration;
                    [NSThread sleepForTimeInterval:slowdownDuration];
                }
                FLLog(FLLogLevelVerbose, @"Predrew frame %lu in %f ms for animated image: %@", (unsigned long)i, (predrawDuration + slowdownDuration) * 1000, self);
#endif
                if (image && weakSelf) {
                    dispatch_async(dispatch_get_main_queue(), ^{
                        weakSelf.qyParm_cachedFramesForIndexes[@(i)] = image;
                        [weakSelf.qyParm_cachedFrameIndexes addIndex:i];
                        [weakSelf.qyParm_requestedFrameIndexes removeIndex:i];
#if defined(DEBUG) && DEBUG
                        if ([weakSelf.debug_delegate respondsToSelector:@selector(debug_animatedImage:didUpdateCachedFrames:)]) {
                            [weakSelf.debug_delegate debug_animatedImage:weakSelf didUpdateCachedFrames:weakSelf.qyParm_cachedFrameIndexes];
                        }
#endif
                    });
                }
            }
        };
        
        [frameIndexesToAddToCache enumerateRangesInRange:firstRange options:0 usingBlock:frameRangeBlock];
        [frameIndexesToAddToCache enumerateRangesInRange:secondRange options:0 usingBlock:frameRangeBlock];
    });
}


+ (CGSize)sizeForImage:(id)image
{
    CGSize imageSize = CGSizeZero;
    
    if (!image) {
        return imageSize;
    }
    
    if ([image isKindOfClass:[UIImage class]]) {
        UIImage *uiImage = (UIImage *)image;
        imageSize = uiImage.size;
    } else if ([image isKindOfClass:[QYCLA_FLAnimatedImage class]]) {
        QYCLA_FLAnimatedImage *animatedImage = (QYCLA_FLAnimatedImage *)image;
        imageSize = animatedImage.size;
    } else {
        FLLog(FLLogLevelError, @"`image` isn't of expected types `UIImage` or `FLAnimatedImage`: %@", image);
    }
    
    return imageSize;
}



- (UIImage *)imageAtIndex:(NSUInteger)index
{
    CGImageRef imageRef = CGImageSourceCreateImageAtIndex(_imageSource, index, NULL);

    if (!imageRef) {
        return nil;
    }

    UIImage *image = [UIImage imageWithCGImage:imageRef];
    CFRelease(imageRef);
    
    if (self.isPredrawingEnabled) {
        image = [[self class] predrawnImageFromImage:image];
    }
    
    return image;
}



- (NSMutableIndexSet *)frameIndexesToCache
{
    NSMutableIndexSet *indexesToCache = nil;
    if (self.qyParm_frameCacheSizeCurrent == self.qyParm_frameCount) {
        indexesToCache = [self.qyParm_allFramesIndexSet mutableCopy];
    } else {
        indexesToCache = [[NSMutableIndexSet alloc] init];
        
        NSUInteger firstLength = MIN(self.qyParm_frameCacheSizeCurrent, self.qyParm_frameCount - self.qyParm_requestedFrameIndex);
        NSRange firstRange = NSMakeRange(self.qyParm_requestedFrameIndex, firstLength);
        [indexesToCache addIndexesInRange:firstRange];
        NSUInteger secondLength = self.qyParm_frameCacheSizeCurrent - firstLength;
        if (secondLength > 0) {
            NSRange secondRange = NSMakeRange(0, secondLength);
            [indexesToCache addIndexesInRange:secondRange];
        }
        if ([indexesToCache count] != self.qyParm_frameCacheSizeCurrent) {
            FLLog(FLLogLevelWarn, kHMD("Number of frames to cache doesn't equal expected cache size."));

        }
        
        [indexesToCache addIndex:self.qyParm_posterImageFrameIndex];
    }
    
    return indexesToCache;
}


- (void)purgeFrameCacheIfNeeded
{
    if ([self.qyParm_cachedFrameIndexes count] > self.qyParm_frameCacheSizeCurrent) {
        NSMutableIndexSet *indexesToPurge = [self.qyParm_cachedFrameIndexes mutableCopy];
        [indexesToPurge removeIndexes:[self frameIndexesToCache]];
        [indexesToPurge enumerateRangesUsingBlock:^(NSRange range, BOOL *stop) {
            for (NSUInteger i = range.location; i < NSMaxRange(range); i++) {
                [self.qyParm_cachedFrameIndexes removeIndex:i];
                [self.qyParm_cachedFramesForIndexes removeObjectForKey:@(i)];
#if defined(DEBUG) && DEBUG
                if ([self.debug_delegate respondsToSelector:@selector(debug_animatedImage:didUpdateCachedFrames:)]) {
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [self.debug_delegate debug_animatedImage:self didUpdateCachedFrames:self.qyParm_cachedFrameIndexes];
                    });
                }
#endif
            }
        }];
    }
}


- (void)growFrameCacheSizeAfterMemoryWarning:(NSNumber *)frameCacheSize
{
    self.qyParm_frameCacheSizeMaxInternal = [frameCacheSize unsignedIntegerValue];
    FLLog(FLLogLevelDebug, @"Grew frame cache size max to %lu after memory warning for animated image: %@", (unsigned long)self.qyParm_frameCacheSizeMaxInternal, self);
    
    const NSTimeInterval kResetDelay = 3.0;
    [self.qyParm_weakProxy performSelector:@selector(resetQyParm_frameCacheSizeMaxInternal) withObject:nil afterDelay:kResetDelay];
}


- (void)resetQyParm_frameCacheSizeMaxInternal
{
    self.qyParm_frameCacheSizeMaxInternal = FLAnimatedImageFrameCacheSizeNoLimit;
    FLLog(FLLogLevelDebug, @"Reset frame cache size max (current frame cache size: %lu) for animated image: %@", (unsigned long)self.qyParm_frameCacheSizeCurrent, self);
}



- (void)didReceiveMemoryWarning:(NSNotification *)notification
{
    self.qyParm_memoryWarningCount++;
    
    [NSObject cancelPreviousPerformRequestsWithTarget:self.qyParm_weakProxy selector:@selector(growFrameCacheSizeAfterMemoryWarning:) object:@(FLAnimatedImageFrameCacheSizeGrowAfterMemoryWarning)];
    [NSObject cancelPreviousPerformRequestsWithTarget:self.qyParm_weakProxy selector:@selector(resetQyParm_frameCacheSizeMaxInternal) object:nil];
    
    FLLog(FLLogLevelDebug, @"Attempt setting frame cache size max to %lu (previous was %lu) after memory warning #%lu for animated image: %@", (unsigned long)FLAnimatedImageFrameCacheSizeLowMemory, (unsigned long)self.qyParm_frameCacheSizeMaxInternal, (unsigned long)self.qyParm_memoryWarningCount, self);
    self.qyParm_frameCacheSizeMaxInternal = FLAnimatedImageFrameCacheSizeLowMemory;
    
    const NSUInteger kGrowAttemptsMax = 2;
    const NSTimeInterval kGrowDelay = 2.0;
    if ((self.qyParm_memoryWarningCount - 1) <= kGrowAttemptsMax) {
        [self.qyParm_weakProxy performSelector:@selector(growFrameCacheSizeAfterMemoryWarning:) withObject:@(FLAnimatedImageFrameCacheSizeGrowAfterMemoryWarning) afterDelay:kGrowDelay];
    }
    
    // Note: It's not possible to get the level of a memory warning with a public API: http://stackoverflow.com/questions/2915247/iphone-os-memory-warnings-what-do-the-different-levels-mean/2915477#2915477
}



// First inspired by & good Karma to: https://gist.github.com/steipete/1144242
+ (UIImage *)predrawnImageFromImage:(UIImage *)imageToPredraw
{
    CGColorSpaceRef colorSpaceDeviceRGBRef = CGColorSpaceCreateDeviceRGB();
    if (!colorSpaceDeviceRGBRef) {
        FLLog(FLLogLevelError, @"Failed to `CGColorSpaceCreateDeviceRGB` for image %@", imageToPredraw);
        return imageToPredraw;
    }
    
    size_t numberOfComponents = CGColorSpaceGetNumberOfComponents(colorSpaceDeviceRGBRef) + 1; 
    
    void *data = NULL;
    size_t width = imageToPredraw.size.width;
    size_t height = imageToPredraw.size.height;
    size_t bitsPerComponent = CHAR_BIT;
    
    size_t bitsPerPixel = (bitsPerComponent * numberOfComponents);
    size_t bytesPerPixel = (bitsPerPixel / BYTE_SIZE);
    size_t bytesPerRow = (bytesPerPixel * width);
    
    CGBitmapInfo bitmapInfo = kCGBitmapByteOrderDefault;
    
    CGImageAlphaInfo alphaInfo = CGImageGetAlphaInfo(imageToPredraw.CGImage);
    if (alphaInfo == kCGImageAlphaNone || alphaInfo == kCGImageAlphaOnly) {
        alphaInfo = kCGImageAlphaNoneSkipFirst;
    } else if (alphaInfo == kCGImageAlphaFirst) {
        alphaInfo = kCGImageAlphaPremultipliedFirst;
    } else if (alphaInfo == kCGImageAlphaLast) {
        alphaInfo = kCGImageAlphaPremultipliedLast;
    }
    bitmapInfo |= alphaInfo;
    
    CGContextRef bitmapContextRef = CGBitmapContextCreate(data, width, height, bitsPerComponent, bytesPerRow, colorSpaceDeviceRGBRef, bitmapInfo);
    CGColorSpaceRelease(colorSpaceDeviceRGBRef);
    if (!bitmapContextRef) {
        FLLog(FLLogLevelError, @"Failed to `CGBitmapContextCreate` with color space %@ and parameters (width: %zu height: %zu bitsPerComponent: %zu bytesPerRow: %zu) for image %@", colorSpaceDeviceRGBRef, width, height, bitsPerComponent, bytesPerRow, imageToPredraw);
        return imageToPredraw;
    }
    
    CGContextDrawImage(bitmapContextRef, CGRectMake(0.0, 0.0, imageToPredraw.size.width, imageToPredraw.size.height), imageToPredraw.CGImage);
    CGImageRef predrawnImageRef = CGBitmapContextCreateImage(bitmapContextRef);
    UIImage *predrawnImage = [UIImage imageWithCGImage:predrawnImageRef scale:imageToPredraw.scale orientation:imageToPredraw.imageOrientation];
    CGImageRelease(predrawnImageRef);
    CGContextRelease(bitmapContextRef);
    
    if (!predrawnImage) {
        FLLog(FLLogLevelError, @"Failed to `imageWithCGImage:scale:orientation:` with image ref %@ created with color space %@ and bitmap context %@ and properties and properties (scale: %f orientation: %ld) for image %@", predrawnImageRef, colorSpaceDeviceRGBRef, bitmapContextRef, imageToPredraw.scale, (long)imageToPredraw.imageOrientation, imageToPredraw);
        return imageToPredraw;
    }
    
    return predrawnImage;
}



- (NSString *)description
{
    NSString *description = [super description];
    
    description = [description stringByAppendingFormat:@" size=%@", NSStringFromCGSize(self.size)];
    description = [description stringByAppendingFormat:kHMD(" xqttPrepty_frameCount=%lu"), (unsigned long)self.qyParm_frameCount];

    
    return description;
}


@end


@implementation QYCLA_FLAnimatedImage (Logging)

static void (^_logBlock)(NSString *logString, FLLogLevel logLevel) = nil;
static FLLogLevel _logLevel;

+ (void)setLogBlock:(void (^)(NSString *logString, FLLogLevel logLevel))logBlock logLevel:(FLLogLevel)logLevel
{
    _logBlock = logBlock;
    _logLevel = logLevel;
}

+ (void)logStringFromBlock:(NSString *(^)(void))stringBlock withLevel:(FLLogLevel)level
{
    if (level <= _logLevel && _logBlock && stringBlock) {
        _logBlock(stringBlock(), level);
    }
}

@end



@interface FLWeakProxy ()

@property (nonatomic, weak) id target;

@end


@implementation FLWeakProxy


+ (instancetype)weakProxyForObject:(id)targetObject
{
    FLWeakProxy *qyParm_weakProxy = [FLWeakProxy alloc];
    qyParm_weakProxy.target = targetObject;
    return qyParm_weakProxy;
}



- (id)forwardingTargetForSelector:(SEL)selector
{
    return _target;
}



- (void)forwardInvocation:(NSInvocation *)invocation
{
    void *nullPointer = NULL;
    [invocation setReturnValue:&nullPointer];
}


- (NSMethodSignature *)methodSignatureForSelector:(SEL)selector
{
    // See https://www.mikeash.com/pyblog/friday-qa-2010-02-26-futures.html and https://github.com/steipete/PSTDelegateProxy/issues/1 for examples of using a method qyParm_signature cache.
    return [NSObject instanceMethodSignatureForSelector:@selector(init)];
}


@end
