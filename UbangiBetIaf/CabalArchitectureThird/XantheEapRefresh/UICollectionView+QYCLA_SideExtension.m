

#import "UICollectionView+QYCLA_SideExtension.h"

@implementation UICollectionView (QYCLA_SideExtension)
static BOOL respondsToAdjustedContentInset_;

+ (void)initialize
{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        respondsToAdjustedContentInset_ = [self instancesRespondToSelector:@selector(adjustedContentInset)];
    });
}

- (UIEdgeInsets)qyParm_side_inset
{
#ifdef __IPHONE_11_0
    if (respondsToAdjustedContentInset_) {
        return self.adjustedContentInset;
    }
#endif
    return self.contentInset;
}

- (CGFloat)qyParm_side_insetL
{
    return self.qyParm_side_inset.left;
}

- (void)setQyParm_side_insetL:(CGFloat)qyParm_side_insetL
{
    UIEdgeInsets inset = self.contentInset;
    inset.left = qyParm_side_insetL;
#ifdef __IPHONE_11_0
    if (respondsToAdjustedContentInset_) {
        inset.left -= (self.adjustedContentInset.left - self.contentInset.left);
    }
#endif
    self.contentInset = inset;
}

- (CGFloat)qyParm_side_insetR {
    return self.qyParm_side_inset.right;
}

- (void)setQyParm_side_insetR:(CGFloat)qyParm_side_insetR {
    UIEdgeInsets inset = self.contentInset;
    inset.right = qyParm_side_insetR;
#ifdef __IPHONE_11_0
    if (respondsToAdjustedContentInset_) {
        inset.right -= (self.adjustedContentInset.right - self.contentInset.right);
    }
#endif
    self.contentInset = inset;
}

@end
