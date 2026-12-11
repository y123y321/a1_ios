
#import "QYCLA_PlayerControlView.h"

@implementation QYCLA_PlayerControlView

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat bottomPgrogressH = 1;
    CGFloat bottomPgrogressX = 0;
    CGFloat bottomPgrogressY = self.height - bottomPgrogressH - kSafeAreaBottomHeight;
    CGFloat bottomPgrogressW = self.width - bottomPgrogressX * 2;
    self.bottomPgrogress.frame = CGRectMake(bottomPgrogressX, bottomPgrogressY, bottomPgrogressW, bottomPgrogressH);
    
   
    
}

@end
