
#import "QYCLA_LiveNewbieGuideView.h"

@implementation QYCLA_LiveNewbieGuideView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupView];
    }
    return self;
}

- (void)setupView {
    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("first_live_inSeat"))];

    [self addSubview:img];
    
    CGFloat navigationViewY = kStatusBarHeight;
    
    if (kStatusBarHeight > 20 && !kIsiPhoneX) {
        navigationViewY = 20;
    }
    img.frame = CGRectMake(kScaleWidth(48), navigationViewY + kScaleWidth(70 + 110 + 60), kScaleWidth(167), kScaleWidth(79));
    
    self.userInteractionEnabled = true;
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        if (self.first) {
            [UIView animateWithDuration:0.2 animations:^{
                img.alpha = 0;
            } completion:^(BOOL finished) {
                [self removeFromSuperview];
            }];
        }else{
            [UIView animateWithDuration:0.3 animations:^{
                img.image = kIMAGEMake(kHMD("first_live_music"));

                img.frame = CGRectMake(kScaleWidth(121), navigationViewY + kScaleWidth(70 + 20 + 70), kScaleWidth(143), kScaleWidth(61));
                self.first = true;
            }];
        }
    }]];
}


@end
