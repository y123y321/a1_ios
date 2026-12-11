// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "UIView+NewTT_ZFFrame.h"

@implementation UIView (ZFFrame)

- (CGFloat)qyParm_zf_x {
    return self.frame.origin.x;
}

- (void)setQyParm_zf_x:(CGFloat)qyParm_zf_x {
    CGRect newFrame   = self.frame;
    newFrame.origin.x = qyParm_zf_x;
    self.frame        = newFrame;
}

- (CGFloat)qyParm_zf_y {
    return self.frame.origin.y;
}

- (void)setQyParm_zf_y:(CGFloat)qyParm_zf_y {
    CGRect newFrame   = self.frame;
    newFrame.origin.y = qyParm_zf_y;
    self.frame        = newFrame;
}

- (CGFloat)qyParm_zf_width {
    return CGRectGetWidth(self.bounds);
}

- (void)setQyParm_zf_width:(CGFloat)qyParm_zf_width {
    CGRect newFrame     = self.frame;
    newFrame.size.width = qyParm_zf_width;
    self.frame          = newFrame;
}

- (CGFloat)qyParm_zf_height {
    return CGRectGetHeight(self.bounds);
}

- (void)setQyParm_zf_height:(CGFloat)qyParm_zf_height {
    CGRect newFrame      = self.frame;
    newFrame.size.height = qyParm_zf_height;
    self.frame           = newFrame;
}

- (CGFloat)qyParm_zf_top {
    return self.frame.origin.y;
}

- (void)setQyParm_zf_top:(CGFloat)qyParm_zf_top {
    CGRect newFrame   = self.frame;
    newFrame.origin.y = qyParm_zf_top;
    self.frame        = newFrame;
}

- (CGFloat)qyParm_zf_bottom {
    return self.frame.origin.y + self.frame.size.height;
}

- (void)setQyParm_zf_bottom:(CGFloat)qyParm_zf_bottom {
    CGRect newFrame   = self.frame;
    newFrame.origin.y = qyParm_zf_bottom - self.frame.size.height;
    self.frame        = newFrame;
}

- (CGFloat)qyParm_zf_left {
    return self.frame.origin.x;
}

- (void)setQyParm_zf_left:(CGFloat)qyParm_zf_left {
    CGRect newFrame   = self.frame;
    newFrame.origin.x = qyParm_zf_left;
    self.frame        = newFrame;
}

- (CGFloat)qyParm_zf_right {
    return self.frame.origin.x + self.frame.size.width;
}

- (void)setQyParm_zf_right:(CGFloat)qyParm_zf_right {
    CGRect newFrame   = self.frame;
    newFrame.origin.x = qyParm_zf_right - self.frame.size.width;
    self.frame        = newFrame;
}

- (CGFloat)qyParm_zf_centerX {
    return self.center.x;
}

- (void)setQyParm_zf_centerX:(CGFloat)qyParm_zf_centerX {
    CGPoint newCenter = self.center;
    newCenter.x       = qyParm_zf_centerX;
    self.center       = newCenter;
}

- (CGFloat)qyParm_zf_centerY {
    return self.center.y;
}

- (void)setQyParm_zf_centerY:(CGFloat)qyParm_zf_centerY {
    CGPoint newCenter = self.center;
    newCenter.y       = qyParm_zf_centerY;
    self.center       = newCenter;
}

- (CGPoint)qyParm_zf_origin {
    return self.frame.origin;
}

- (void)setQyParm_zf_origin:(CGPoint)qyParm_zf_origin {
    CGRect newFrame = self.frame;
    newFrame.origin = qyParm_zf_origin;
    self.frame      = newFrame;
}

- (CGSize)qyParm_zf_size {
    return self.frame.size;
}

- (void)setQyParm_zf_size:(CGSize)qyParm_zf_size {
    CGRect newFrame = self.frame;
    newFrame.size   = qyParm_zf_size;
    self.frame      = newFrame;
}

@end
