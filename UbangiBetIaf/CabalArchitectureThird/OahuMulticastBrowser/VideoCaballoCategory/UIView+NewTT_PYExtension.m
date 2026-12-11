//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "UIView+NewTT_PYExtension.h"

@implementation UIView (PYExtension)

- (void)setQyParm_py_x:(CGFloat)qyParm_py_x
{
    CGRect frame = self.frame;
    frame.origin.x = qyParm_py_x;
    self.frame = frame;
}

- (CGFloat)qyParm_py_x
{
    return self.qyParm_py_origin.x;
}

- (void)setQyParm_py_centerX:(CGFloat)qyParm_py_centerX
{
    CGPoint center = self.center;
    center.x = qyParm_py_centerX;
    self.center = center;
}

- (CGFloat)qyParm_py_centerX
{
    return self.center.x;
}

-(void)setQyParm_py_centerY:(CGFloat)qyParm_py_centerY
{
    CGPoint center = self.center;
    center.y = qyParm_py_centerY;
    self.center = center;
}

- (CGFloat)qyParm_py_centerY
{
    return self.center.y;
}

- (void)setQyParm_py_y:(CGFloat)qyParm_py_y
{
    CGRect frame = self.frame;
    frame.origin.y = qyParm_py_y;
    self.frame = frame;
}

- (CGFloat)qyParm_py_y
{
    return self.frame.origin.y;
}

- (void)setQyParm_py_size:(CGSize)qyParm_py_size
{
    CGRect frame = self.frame;
    frame.size = qyParm_py_size;
    self.frame = frame;

}

- (CGSize)qyParm_py_size
{
    return self.frame.size;
}

- (void)setQyParm_py_height:(CGFloat)qyParm_py_height
{
    CGRect frame = self.frame;
    frame.size.height = qyParm_py_height;
    self.frame = frame;
}

- (CGFloat)qyParm_py_height
{
    return self.frame.size.height;
}

- (void)setQyParm_py_width:(CGFloat)qyParm_py_width
{
    CGRect frame = self.frame;
    frame.size.width = qyParm_py_width;
    self.frame = frame;

}
- (CGFloat)qyParm_py_width
{
    return self.frame.size.width;
}

- (void)setQyParm_py_origin:(CGPoint)qyParm_py_origin
{
    CGRect frame = self.frame;
    frame.origin = qyParm_py_origin;
    self.frame = frame;
}

- (CGPoint)qyParm_py_origin
{
    return self.frame.origin;
}

@end
