
#import "QYCLA_WQWMusicSearchView.h"
#import "QYCLA_WQWMusicAllListVC.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_WQWMusicSearchView ()<UIGestureRecognizerDelegate>
@property (nonatomic, weak) UIView *containerView;

@property(nonatomic, strong) QYCLA_WQWMusicAllListVC *vc;
@end

@implementation QYCLA_WQWMusicSearchView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = YES;
        [self qyFunc_addGesture];
        [self setupUI];
        [self qyFunc_showView];
    }
    return self;
}

- (void)setupUI {
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(410);
    UIView *containerView = [UIView new];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    self.containerView.backgroundColor = [UIColor whiteColor];
    [containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight cornerRadius:kScaleWidth(18)];

    QYCLA_WQWMusicAllListVC *vc = [QYCLA_WQWMusicAllListVC new];
    vc.isSearch = true;
    self.vc = vc;

    [containerView addSubview:vc.view];
    vc.view.whc_TopSpace(kScaleWidth(8)).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    
    
    [containerView addSubview:vc.qyParm_search];
    vc.qyParm_search.whc_Height(kScaleWidth(32)).whc_TopSpace(5 + kScaleWidth(8)).whc_LeftSpace(kScaleWidth(36)).whc_RightSpace(0);

    UIButton *lefBtn = [UIButton new];
    [lefBtn setImage:[UIImage backNavBlack] forState:UIControlStateNormal];
    [containerView addSubview:lefBtn];

    lefBtn.whc_SizeWH(kScaleWidth(24)).whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    MJWeakSelf
    [lefBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }];
}


- (void)dealloc {
    
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = NO;
    
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    kLog(@"音乐销毁22");

}



- (void)qyFunc_addGesture {
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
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


- (void)qyFunc_hideView {
    [self.vc.qyParm_search.qyParm_searchTF resignFirstResponder];
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.top = weakSelf.height;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}

- (void)qyFunc_showView {
    MJWeakSelf
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.bottom = weakSelf.height;
        weakSelf.backgroundColor = kRGBColor(0x000000, 0.4);
        [weakSelf.vc.qyParm_search.qyParm_searchTF becomeFirstResponder];
    }];
}





@end
