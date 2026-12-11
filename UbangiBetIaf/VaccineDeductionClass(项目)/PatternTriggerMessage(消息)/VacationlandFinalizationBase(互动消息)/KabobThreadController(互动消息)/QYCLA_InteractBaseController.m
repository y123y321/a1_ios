
#import "QYCLA_InteractBaseController.h"
#import "QYCLA_InteractFollowController.h"
#import "QYCLA_HNZoneMessageController.h"
@interface QYCLA_InteractBaseController ()<UIScrollViewDelegate>
@property (nonatomic, weak) UIView *qyParm_buttonView;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, strong) UIButton *selectedButton;
@property (nonatomic, weak) UIView *qyParm_indicatorView;
@property (nonatomic, strong) NSMutableArray *qyParm_buttonArray;
@end

@implementation QYCLA_InteractBaseController
- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("message_interactive_message");

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"互动消息";
    self.view.backgroundColor = kBackgroundColor;
    
    [self wt_addChildControllers];
    
    [self wt_setUpView];
    
    [self wt_setTitleView];
    
    [self wt_addChildVcView];
}


- (void)wt_setTitleView{
    
 
    
    CGFloat buttonViewX = 0;
    CGFloat buttonViewY = 0;
    CGFloat buttonViewW = self.view.width - buttonViewX * 2;
    CGFloat buttonViewH = kScaleWidth(39);
    CGRect buttonViewF = CGRectMake(buttonViewX, buttonViewY, buttonViewW, buttonViewH);
    UIView *qyParm_buttonView = [[UIView alloc] init];
    qyParm_buttonView.backgroundColor = kColor(0xffffff);
    qyParm_buttonView.frame = buttonViewF;
    [self.view addSubview:qyParm_buttonView];
    self.qyParm_buttonView = qyParm_buttonView;
    
    CGFloat lineH = 0.5;
    CGFloat lineX = 0;
    CGFloat lineY = buttonViewH - lineH;
    CGFloat lineW = buttonViewW - lineX * 2;
    CGRect lineF = CGRectMake(lineX, lineY, lineW, lineH);
    UIView *line = [[UIView alloc] init];
    line.frame = lineF;
    line.backgroundColor = kLineColor;
    [qyParm_buttonView addSubview:line];
    
    NSArray *titles = @[@"关注", @"动态"];
    NSUInteger count = titles.count;
    CGFloat titleButtonW = (buttonViewW - kScaleWidth(32)) / count;
    CGFloat titleButtonH = qyParm_buttonView.height;
    for (NSUInteger i = 0; i < count; i++) {
        UIButton *titleButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [titleButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
        [titleButton setTitleColor:kTitleColor222 forState:UIControlStateSelected];
        titleButton.selected = NO;
        titleButton.tag = i;
        titleButton.titleLabel.font = kGlobelRegularFont(16);
        [titleButton addTarget:self action:@selector(titleClick:) forControlEvents:UIControlEventTouchUpInside];
        [titleButton setTitle:titles[i] forState:UIControlStateNormal];
        titleButton.frame = CGRectMake(i * titleButtonW + kScaleWidth(16), 0, titleButtonW, titleButtonH);
        
        [qyParm_buttonView addSubview:titleButton];
        
        [self.qyParm_buttonArray addObject:titleButton];
        
    }
    
    UIButton *firstTitleButton = self.qyParm_buttonArray.firstObject;
    
    UIView *qyParm_indicatorView = [[UIView alloc] init];
    qyParm_indicatorView.backgroundColor = kTitleColor222;
    qyParm_indicatorView.height = kScaleWidth(2);
    qyParm_indicatorView.top = qyParm_buttonView.height - qyParm_indicatorView.height - lineH;
    qyParm_indicatorView.width = kScaleWidth(13);
    qyParm_indicatorView.centerX = firstTitleButton.centerX;
    [qyParm_buttonView addSubview:qyParm_indicatorView];
    self.qyParm_indicatorView = qyParm_indicatorView;
    [qyParm_indicatorView qyFunc_cornerAllCornersWithCornerRadius:qyParm_indicatorView.height * 0.5];
    
    [self titleClick:firstTitleButton];
    
}

- (void)titleClick:(UIButton *)sender {
    
    if (sender == self.selectedButton) {
        return;
    }
    
    self.selectedButton.selected = NO;
    sender.selected = YES;
    self.selectedButton = sender;
    
    
    [UIView animateWithDuration:0.25 animations:^{
        self.qyParm_indicatorView.centerX = sender.centerX;
    }];
    
    CGPoint offset = self.scrollView.contentOffset;
    offset.x = sender.tag * self.scrollView.width;
    [self.scrollView setContentOffset:offset animated:YES];
    
}

- (void)wt_addChildControllers {
    
    QYCLA_InteractFollowController *qyParm_follow = [[QYCLA_InteractFollowController alloc] init];
    [self addChildViewController:qyParm_follow];
    
    QYCLA_HNZoneMessageController *zone = [[QYCLA_HNZoneMessageController alloc] init];
    [self addChildViewController:zone];
    
    
}

- (void)wt_setUpView {
    
    
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    self.automaticallyAdjustsScrollViewInsets = NO;
    scrollView.backgroundColor = [UIColor clearColor];
    scrollView.pagingEnabled = YES;
    scrollView.bounces = NO;
    scrollView.delegate = self;
    scrollView.contentSize = CGSizeMake(self.childViewControllers.count * self.view.width, 0);
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    CGFloat scrollViewX = 0;
    CGFloat scrollViewY = self.qyParm_buttonView.bottom;
    CGFloat scrollViewW = self.view.width - scrollViewX * 2;
    CGFloat scrollViewH = self.view.height - scrollViewY;
    self.scrollView.frame = CGRectMake(scrollViewX, scrollViewY, scrollViewW, scrollViewH);
    
 
}


- (void)wt_addChildVcView {
    
    
    UIViewController *childVc = self.childViewControllers[self.selectedButton.tag];
    if ([childVc isViewLoaded]) return;
    
    childVc.view.frame = self.scrollView.bounds;
    [self.scrollView addSubview:childVc.view];
    
}

-(void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView {
    
    [self wt_addChildVcView];
}





- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    NSUInteger index = scrollView.contentOffset.x / scrollView.width;
    UIButton *titleButton = self.qyParm_buttonArray[index];
    [self titleClick:titleButton];
    
    [self wt_addChildVcView];
}

- (NSMutableArray *)qyParm_buttonArray {
    
    if (!_qyParm_buttonArray) {
        _qyParm_buttonArray = [NSMutableArray array];
    }
    return _qyParm_buttonArray;
}



- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat buttonViewX = 0;
    CGFloat buttonViewY = kNavigationBarHeight;
    CGFloat buttonViewW = self.view.width - buttonViewX * 2;
    CGFloat buttonViewH = kScaleWidth(39);
    self.qyParm_buttonView.frame = CGRectMake(0, buttonViewY, buttonViewW, buttonViewH);

    CGFloat scrollViewX = 0;
    CGFloat scrollViewY = self.qyParm_buttonView.bottom;
    CGFloat scrollViewW = self.view.width - scrollViewX * 2;
    CGFloat scrollViewH = self.view.height - scrollViewY;
    self.scrollView.frame = CGRectMake(scrollViewX, scrollViewY, scrollViewW, scrollViewH);

    
}



@end
