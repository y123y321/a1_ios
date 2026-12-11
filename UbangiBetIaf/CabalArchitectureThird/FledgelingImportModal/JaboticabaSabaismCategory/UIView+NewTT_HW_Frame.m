
#import "UIView+NewTT_HW_Frame.h"

@implementation UIView (HW_Frame)

- (CGFloat)qyParm_hw_left {
	return self.frame.origin.x;
}

- (void)setQyParm_hw_left:(CGFloat)hwLeft {
	CGRect frame = self.frame;
    frame.origin.x = hwLeft;
    self.frame = frame;
}

- (CGFloat)qyParm_hw_top {
	return self.frame.origin.y;
}

- (void)setQyParm_hw_top:(CGFloat)hwTop {
    CGRect frame = self.frame;
    frame.origin.y = hwTop;
    self.frame = frame;
}

- (CGFloat)qyParm_hw_right {
	return self.frame.origin.x + self.frame.size.width;
}

- (void)setQyParm_hw_right:(CGFloat)hwRight {
    CGRect frame = self.frame;
    frame.origin.x = hwRight - self.frame.size.width;
    self.frame = frame;
}

- (CGFloat)qyParm_hw_bottom {
	return self.frame.origin.y + self.frame.size.height;
}

- (void)setQyParm_hw_bottom:(CGFloat)hwBottom {
    CGRect frame = self.frame;
    frame.origin.y = hwBottom - self.frame.size.height;
    self.frame = frame;
}

- (CGFloat)qyParm_hw_width {
	return self.frame.size.width;
}

- (void)setQyParm_hw_width:(CGFloat)hwWidth {
    CGRect frame = self.frame;
    frame.size.width = hwWidth;
    self.frame = frame;
}

- (CGFloat)qyParm_hw_height {
	return self.frame.size.height;
}

- (void)setQyParm_hw_height:(CGFloat)hwHeight {
    CGRect frame = self.frame;
    frame.size.height = hwHeight;
    self.frame = frame;
}

- (CGFloat)qyParm_hw_centerX {
	return self.center.x;
}

- (void)setQyParm_hw_centerX:(CGFloat)hwCenterX {
    self.center = CGPointMake(hwCenterX, self.center.y);
}

- (CGFloat)qyParm_hw_centerY {
	return self.center.y;
}

- (void)setQyParm_hw_centerY:(CGFloat)hwCenterY {
    self.center = CGPointMake(self.center.x, hwCenterY);
}

- (CGPoint)qyParm_hw_origin {
	return self.frame.origin;
}

- (void)setQyParm_hw_origin:(CGPoint)hwOrigin {
    CGRect frame = self.frame;
    frame.origin = hwOrigin;
    self.frame = frame;
}

- (CGSize)qyParm_hw_size {
	return self.frame.size;
}

- (void)setQyParm_hw_size:(CGSize)hwSize {
    CGRect frame = self.frame;
    frame.size = hwSize;
    self.frame = frame;
}


@end
