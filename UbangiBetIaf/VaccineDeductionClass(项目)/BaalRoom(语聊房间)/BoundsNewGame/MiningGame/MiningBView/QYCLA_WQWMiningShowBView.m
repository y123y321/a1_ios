
#import "QYCLA_WQWMiningShowBView.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_WQWMiningShowBView()<UIGestureRecognizerDelegate>

@end


@implementation QYCLA_WQWMiningShowBView

- (void)qyFunc_addGesture {
    MJWeakSelf
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}

- (instancetype)initWithDream:(BOOL)isDream
{
    self = [super init];
    if (self) {
        self.isDream = isDream;
        [self qyFunc_addGesture];
        [self setupUI];
        MJWeakSelf
        [UIView animateWithDuration:0.3 animations:^{
            weakSelf.containerView.alpha = 1;
            weakSelf.backgroundColor = kRGBColor(0x000000, 0.4);
        }];
    }
    return self;
}

- (void)setupUI {
    UIView *conView = [UIView new];
    conView.alpha = 0;
    
    [self addSubview:conView];
    
    
    UIImageView *ibgimg = [UIImageView new];
    ibgimg.image = [self.isDream?kHMD("mining_buy_bg2"):kHMD("mining_buy_bg1") qyFunc_defaultCapInsetsResizableImage];

    ibgimg.tag = 8888888;
    [conView addSubview:ibgimg];
    [ibgimg whc_AutoSize:0 top:0 right:0 bottom:0];
    self.containerView = conView;

    UIImageView *topImg = [UIImageView new];
    [conView addSubview:topImg];
    self.containerTopImg = topImg;
    topImg.whc_CenterX(0).whc_TopSpace(kScaleWidth(28));

}

- (void)qyFunc_hideView {
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.alpha = 0;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}

- (void)setInfoModel:(WMiningInfoModel *)infoModel{
    _infoModel = infoModel;
}


@end

