

#import <UIKit/UIKit.h>

@class QYCLA_FLAnimatedImage;
@protocol FLAnimatedImageViewDebugDelegate;


@interface QYCLA_FLAnimatedImageView : UIImageView

@property (nonatomic, strong) QYCLA_FLAnimatedImage *animatedImage;
@property (nonatomic, copy) void(^qyParm_loopCompletionBlock)(NSUInteger loopCountRemaining);

@property (nonatomic, strong, readonly) UIImage *qyParm_currentFrame;
@property (nonatomic, assign, readonly) NSUInteger qyParm_currentFrameIndex;

@property (nonatomic, copy) NSString *qyParm_runLoopMode;

@end
