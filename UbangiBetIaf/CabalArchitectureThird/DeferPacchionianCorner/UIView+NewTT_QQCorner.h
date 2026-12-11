
#import <UIKit/UIKit.h>
@class QQCorner;

@interface UIView (QQCorner)




- (void)updateCornerRadius:(void(^)(QQCorner *corner))handler;

@end
