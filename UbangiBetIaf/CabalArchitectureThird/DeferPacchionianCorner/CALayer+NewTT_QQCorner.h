
#import <QuartzCore/QuartzCore.h>
@class QQCorner;

@interface CALayer (QQCorner)

@property (nonatomic, strong) QQCorner *qyParm_qq_corner;




- (void)updateCornerRadius:(void(^)(QQCorner *corner))handler;

@end
