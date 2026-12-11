
#import "QYCLA_HNMyZoneBaseController.h"
#import "QYCLA_HNMyZoneCommentController.h"
#import "QYCLA_HNZoneCategoryController.h"

@interface QYCLA_HNMyZoneBaseController ()<UIScrollViewDelegate>
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) UIScrollView *qyParm_titlesView;
@property (nonatomic, weak) UIView *qyParm_indicatorView;
@property (nonatomic, strong) UIButton *selectedButton;
@property (nonatomic, strong) NSMutableArray *qyParm_buttonArray;
@end

@implementation QYCLA_HNMyZoneBaseController

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("mine_dynamic");

}

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = kBackgroundColor;
    
    [self hn_setUpTitleView];
    
    [self hn_setupScrollView];
    
    [self hn_setupChildViewControllers];
}

- (void)hn_setupScrollView{
    self.automaticallyAdjustsScrollViewInsets = NO;
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.backgroundColor = kBackgroundColor;
    scrollView.frame = CGRectMake(0, kNavigationBarHeight, self.view.width, self.view.height - kNavigationBarHeight);
    scrollView.pagingEnabled = YES;
    scrollView.showsHorizontalScrollIndicator = NO;
    scrollView.showsVerticalScrollIndicator = NO;
    scrollView.delegate = self;
    scrollView.bounces = NO;
    
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
}

- (void)hn_setupChildViewControllers {
    
    QYCLA_HNZoneCategoryController *publish = [[QYCLA_HNZoneCategoryController alloc] init];
    publish.position = kHMD("mine");

    [self addChildViewController:publish];
    
    QYCLA_HNMyZoneCommentController *comment = [[QYCLA_HNMyZoneCommentController alloc] init];
    [self addChildViewController:comment];
    
    QYCLA_HNZoneCategoryController *qyParm_like = [[QYCLA_HNZoneCategoryController alloc] init];
    qyParm_like.position = kHMD("like");

    [self addChildViewController:qyParm_like];
    
    QYCLA_HNZoneCategoryController *collect = [[QYCLA_HNZoneCategoryController alloc] init];
    collect.position = kHMD("collect");

    [self addChildViewController:collect];
    
    
    self.scrollView.contentSize = CGSizeMake(self.childViewControllers.count * self.scrollView.width, 0);

    [self hn_addChildVcView];
    
}

- (void)hn_setUpTitleView {
    
    NSArray *titleArray = @[@"发布", @"评论", @"点赞", @"收藏"];
    
    CGRect rectOfNavigationbar = self.navigationController.navigationBar.frame;
    CGFloat titleButtonW = kScaleWidth(45);
    NSUInteger count = titleArray.count;
    
    CGFloat qyParm_contentWidth = titleButtonW * count;
    
    CGFloat maxWidth = kScaleWidth(225);
    
    CGFloat titlesViewWith = MIN(qyParm_contentWidth, maxWidth);
    
    UIScrollView *qyParm_titlesView = [[UIScrollView alloc] init];
    qyParm_titlesView.frame = CGRectMake(0, kStatusBarHeight, titlesViewWith, rectOfNavigationbar.size.height);
    qyParm_titlesView.centerX = self.view.centerX;
    qyParm_titlesView.showsHorizontalScrollIndicator = NO;
    qyParm_titlesView.backgroundColor = [UIColor clearColor];
    self.gk_navTitleView = qyParm_titlesView;
    self.qyParm_titlesView = qyParm_titlesView;
    
    qyParm_titlesView.contentSize = CGSizeMake(titleButtonW * count, 0);
    
    
    CGFloat titleButtonH = qyParm_titlesView.height;
    
    for (NSUInteger i = 0; i < count; i++) {
        
        UIButton *titleButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [titleButton setTitleColor:kTitleColor222 forState:UIControlStateSelected];
        [titleButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
        titleButton.selected = NO;
        titleButton.tag = i;
        titleButton.titleLabel.font = kGlobelRegularFont(14);
        [titleButton addTarget:self action:@selector(titleClick:) forControlEvents:UIControlEventTouchUpInside];
        [qyParm_titlesView addSubview:titleButton];
        
        [titleButton setTitle:titleArray[i] forState:UIControlStateNormal];
        
        titleButton.frame = CGRectMake(i * titleButtonW, 0, titleButtonW, titleButtonH);
        
        [self.qyParm_buttonArray addObject:titleButton];
    }
    
    UIButton *firstTitleButton = self.qyParm_buttonArray.firstObject;
    
    UIView *qyParm_indicatorView = [[UIView alloc] init];
    qyParm_indicatorView.backgroundColor = [UIColor clearColor];
    qyParm_indicatorView.height = kScaleWidth(3);
    qyParm_indicatorView.top = qyParm_titlesView.height - qyParm_indicatorView.height -  kScaleWidth(8);
    qyParm_indicatorView.width = kScaleWidth(10);
    qyParm_indicatorView.centerX = firstTitleButton.centerX;
    qyParm_indicatorView.layer.cornerRadius = kScaleWidth(1.5);
    [qyParm_titlesView addSubview:qyParm_indicatorView];
    self.qyParm_indicatorView = qyParm_indicatorView;
    
    firstTitleButton.selected = YES;
    [self titleClick:firstTitleButton];
    self.selectedButton = firstTitleButton;
    
    
}

- (void)titleClick:(UIButton *)sender {
    if (sender == self.selectedButton) {
        
        return;
    }
    self.selectedButton.selected = NO;
    sender.selected = YES;
    self.selectedButton = sender;
    
    for (UIButton *btn in self.qyParm_buttonArray) {
        btn.titleLabel.font = kGlobelRegularFont(14);
    }
    sender.titleLabel.font = kGlobelMediumFont(16);
    
    CGFloat titleButtonCenterX = sender.centerX;
    CGFloat titleViewCenterX = self.qyParm_titlesView.width * 0.5;
    CGFloat titleButtonRight = self.qyParm_titlesView.contentSize.width - titleButtonCenterX;
    
    if (titleButtonCenterX < titleViewCenterX) {
        [self.qyParm_titlesView setContentOffset:CGPointMake(0, 0) animated:YES];
    } else if (titleButtonCenterX > titleViewCenterX && titleButtonRight > titleViewCenterX) {
        [self.qyParm_titlesView setContentOffset:CGPointMake(titleButtonCenterX - titleViewCenterX, 0) animated:YES];
    } else if (titleButtonCenterX > titleViewCenterX && titleButtonRight < titleViewCenterX) {
        [self.qyParm_titlesView setContentOffset:CGPointMake(self.qyParm_titlesView.contentSize.width - self.qyParm_titlesView.width, 0) animated:YES];
    }
    
    
    [UIView animateWithDuration:0.25 animations:^{
        self.qyParm_indicatorView.centerX = sender.centerX;
    }];
    
    CGPoint offset = self.scrollView.contentOffset;
    offset.x = (sender.tag) * self.scrollView.width;
    [self.scrollView setContentOffset:offset animated:YES];
    
}

- (void)hn_addChildVcView {
    NSUInteger index = self.scrollView.contentOffset.x / self.scrollView.width;
    
    
    UIViewController *childVc = self.childViewControllers[self.selectedButton.tag];
    if ([childVc isViewLoaded]) return;
    
    childVc.view.frame = self.scrollView.bounds;
    [self.scrollView addSubview:childVc.view];
}


- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView
{
    
    [self hn_addChildVcView];
}





- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    
    NSUInteger index = scrollView.contentOffset.x / scrollView.width;
    UIButton *titleButton = self.qyParm_buttonArray[index];
    [self titleClick:titleButton];
    
    [self hn_addChildVcView];
}


- (NSMutableArray *)qyParm_buttonArray {
    
    
    if (!_qyParm_buttonArray) {
        _qyParm_buttonArray = [NSMutableArray array];
    }
    return _qyParm_buttonArray;
}


@end
