
#import "UIScrollView+NewTT_Helper.h"

@implementation UIScrollView (Helper)

- (BOOL)isScrolling {
    return (self.isDragging && !self.isDecelerating) || self.isTracking;
}

@end
