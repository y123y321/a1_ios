
#import "QYCLA_WQWMiningShowBtmView.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_WQWMiningShowBtmView()<UIGestureRecognizerDelegate>

@end


@implementation QYCLA_WQWMiningShowBtmView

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
        
    }
    return self;
}
- (instancetype)initWithDream:(BOOL)isDream url:(NSString *)url
{
    self = [super init];
    if (self) {
        self.isDream = isDream;
        [self qyFunc_addGesture];
        [self setupUI];
    }
    return self;
}

- (void)setFrame:(CGRect)frame{
    [super setFrame:frame];
    MJWeakSelf
    weakSelf.containerView.top = weakSelf.height;
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.bottom = weakSelf.height;
        weakSelf.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
}

- (void)setupUI {
    CGFloat containerViewW = kWidth;
    CGFloat containerViewH = kScaleWidth(455);
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;

    UIView *conView = [[UIView alloc] init];
    [self addSubview:conView];
    self.containerView = conView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);

    
    UIImageView *ibgimg = [UIImageView new];
    ibgimg.image = [self.isDream?kHMD("miing_jop_conbg2"):kHMD("miing_jop_conbg1") qyFunc_defaultCapInsetsResizableImage];

    [conView addSubview:ibgimg];
    [ibgimg whc_AutoSize:0 top:0 right:0 bottom:0];
    self.containerView = conView;
    self.containerBGImg = ibgimg;
    
    UIImageView *topImg = [UIImageView new];
    [conView addSubview:topImg];
    self.containerTopImg = topImg;
    topImg.whc_CenterX(0).whc_TopSpace(0);

    
    
    UIButton *backBtn = [UIButton new];
    [backBtn setImage:kIMAGEMake(self.isDream?kHMD("miing_back2"):kHMD("miing_back1")) forState:UIControlStateNormal];

    [conView addSubview:backBtn];
    backBtn.tag = 99999;
    backBtn.whc_SizeWH(kScaleWidth(32)).whc_LeftSpace(13).whc_TopSpace(15);
    self.containerBackBtn = backBtn;
    
    MJWeakSelf
    [backBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }];

}

- (void)qyFunc_hideView {
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.top = weakSelf.height;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}


@end

