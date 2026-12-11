
#import "QYCLA_BaseGiftDetailCell.h"

@implementation QYCLA_BaseGiftDetailCell

- (void)qyFunc_upDate {
    
    
    
    CAKeyframeAnimation *rotateAnimation = [CAKeyframeAnimation animationWithKeyPath:kHMD("transform.rotation")];

    rotateAnimation .values = @[[NSNumber numberWithFloat:0.0],[NSNumber numberWithFloat:0.2],[NSNumber numberWithFloat:-0.2],[NSNumber numberWithFloat:0.0]];

   rotateAnimation.duration = 0.3;

   rotateAnimation.removedOnCompletion = NO;
   
   rotateAnimation.fillMode = kCAFillModeForwards;
   

   [self.iconImageView.layer addAnimation:rotateAnimation forKey:@""];


    
}

@end
