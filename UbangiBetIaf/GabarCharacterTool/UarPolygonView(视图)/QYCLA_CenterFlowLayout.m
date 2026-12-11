
#import "QYCLA_CenterFlowLayout.h"
#import <objc/message.h>


@implementation QYCLA_CenterFlowLayout

+ (CGFloat)itemWidth {
    return kScaleWidth(327);
}
+ (CGFloat)collectionViewWidth {
    return [[UIScreen mainScreen] bounds].size.width;
}

- (void)prepareLayout{
    [super prepareLayout];
    
    CGFloat contentInset = QYCLA_CenterFlowLayout.collectionViewWidth - QYCLA_CenterFlowLayout.itemWidth;
    self.collectionView.decelerationRate = UIScrollViewDecelerationRateFast;
    if ([self.collectionView respondsToSelector:NSSelectorFromString(kHMD("_setInterpageSpacing:"))]) {

        ((void(*)(id,SEL,CGSize))objc_msgSend)(self.collectionView, NSSelectorFromString(@"_setInterpageSpacing:"), CGSizeMake(-(contentInset-self.minimumLineSpacing), 0));
    }
    if ([self.collectionView respondsToSelector:NSSelectorFromString(kHMD("_setPagingOrigin:"))]) {

        ((void(*)(id,SEL,CGPoint))objc_msgSend)(self.collectionView, NSSelectorFromString(@"_setPagingOrigin:"), CGPointMake(0, 0));
    }
}

@end
