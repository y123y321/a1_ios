
#import "QYCLA_XZMainFansListVC.h"
#import "QYCLA_FollowListController.h"
#import "QYCLA_FansListController.h"

@interface QYCLA_XZMainFansListVC ()<UIScrollViewDelegate>

@property (nonatomic, weak) UIView *qyParm_buttonView;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, strong) UIButton *selectedButton;
@property (nonatomic, strong) NSMutableArray *qyParm_buttonArray;

@property (nonatomic, weak) UIView *qyParm_indicatorView;



@end

@implementation QYCLA_XZMainFansListVC

- (NSString *)voicepp_pointUpLoadPage_id {
    return self.qyParm_vcType == XZMainFansListVCTypeFans ? kHMD("mine_fans"):kHMD("mine_focus_on");

}


- (void)viewDidLoad {
    [super viewDidLoad];

    self.gk_navTitle = _qyParm_vcType == XZMainFansListVCTypeFans ? @"粉丝" : @"关注";
    
    self.view.backgroundColor = kBackgroundColor;
    
    [self wt_addChildControllers];
    
    [self wt_setTitleView];
    
    [self setupUI];
    
    [self wt_addChildVcView];
    
    
    CGPoint offset = self.scrollView.contentOffset;
    offset.x = _qyParm_vcType * self.scrollView.width;
    [self.scrollView setContentOffset:offset animated:YES];
}

- (void)setupUI {
    
    CGFloat buttonViewX = 0;
    CGFloat buttonViewY = 0;
    CGFloat buttonViewW = self.view.width - buttonViewX * 2;
    CGFloat buttonViewH = kScaleWidth(39);
    self.qyParm_buttonView.frame = CGRectMake(buttonViewX, buttonViewY, buttonViewW, buttonViewH);
    
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    self.automaticallyAdjustsScrollViewInsets = NO;
    scrollView.showsVerticalScrollIndicator = false;
    scrollView.showsHorizontalScrollIndicator = false;
    scrollView.backgroundColor = [UIColor clearColor];
    scrollView.pagingEnabled = YES;
    scrollView.bounces = NO;
    scrollView.delegate = self;
    scrollView.contentSize = CGSizeMake(self.childViewControllers.count * self.view.width, 0);
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    CGFloat scrollViewX = 0;
    CGFloat scrollViewY = kNavigationBarHeight;
    CGFloat scrollViewW = self.view.width - scrollViewX * 2;
    CGFloat scrollViewH = self.view.height - scrollViewY;
    self.scrollView.frame = CGRectMake(scrollViewX, scrollViewY, scrollViewW, scrollViewH);
}

- (void)wt_addChildControllers {
    
    QYCLA_FansListController *user = [[QYCLA_FansListController alloc] init];
    user.user_id = self.user_id.length>0?self.user_id :[QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    [self addChildViewController:user];
    
    QYCLA_FollowListController *room = [[QYCLA_FollowListController alloc] init];
    room.user_id = self.user_id.length>0?self.user_id :[QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    [self addChildViewController:room];
    
}

- (void)wt_setTitleView{
    
    CGFloat navigationViewY = kStatusBarHeight;
    
    if (kStatusBarHeight > 20 && !kIsiPhoneX) {
        navigationViewY = 20;
    }
    
    CGFloat navigationViewH = kNoStatusNavigationBarHeight;
    
    
    CGFloat buttonViewX = 0;
    CGFloat buttonViewY = navigationViewY + navigationViewH;
    CGFloat buttonViewW = self.view.width - kScaleWidth(120);
    CGFloat buttonViewH =  kNoStatusNavigationBarHeight;
    CGRect buttonViewF = CGRectMake(buttonViewX, buttonViewY, buttonViewW, buttonViewH);
    UIView *qyParm_buttonView = [[UIView alloc] init];
    qyParm_buttonView.frame = buttonViewF;
    [self.view addSubview:qyParm_buttonView];
    self.qyParm_buttonView = qyParm_buttonView;
    
    self.gk_navTitleView = qyParm_buttonView;

    NSArray *titles = @[@"粉丝", @"关注"];
    NSUInteger count = titles.count;
    CGFloat titleButtonW = (buttonViewW - kScaleWidth(32)) / count;
    CGFloat titleButtonH = qyParm_buttonView.height;
    for (NSUInteger i = 0; i < count; i++) {
        UIButton *titleButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [titleButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
        [titleButton setTitleColor:kTitleColor222 forState:UIControlStateSelected];
        titleButton.selected = NO;
        titleButton.tag = i;
        titleButton.titleLabel.font = kGlobelRegularFont(14);
        [titleButton addTarget:self action:@selector(titleClick:) forControlEvents:UIControlEventTouchUpInside];
        [titleButton setTitle:titles[i] forState:UIControlStateNormal];
        titleButton.frame = CGRectMake(i * titleButtonW + kScaleWidth(16), 0, titleButtonW, titleButtonH);
        
        [qyParm_buttonView addSubview:titleButton];
        
        [self.qyParm_buttonArray addObject:titleButton];
        
    }
    
    UIButton *firstTitleButton;
    if (_qyParm_vcType == XZMainFansListVCTypeFans) {
        firstTitleButton = self.qyParm_buttonArray.firstObject;
    } else if (_qyParm_vcType == XZMainFansListVCTypeConcern) {
        firstTitleButton = self.qyParm_buttonArray.lastObject;
    }
    
    UIView *qyParm_indicatorView = [[UIView alloc] init];
    qyParm_indicatorView.backgroundColor = kThemeColor;
    qyParm_indicatorView.height = kScaleWidth(2);
    qyParm_indicatorView.top = qyParm_buttonView.height - qyParm_indicatorView.height - 2;
    qyParm_indicatorView.width = kScaleWidth(14);
    qyParm_indicatorView.centerX = firstTitleButton.centerX;
    qyParm_indicatorView.layer.cornerRadius = 1;
    [qyParm_buttonView addSubview:qyParm_indicatorView];
    self.qyParm_indicatorView = qyParm_indicatorView;
    [self titleClick:firstTitleButton];
}

- (void)wt_addChildVcView {
    
    for (NSInteger i = 0; i < self.childViewControllers.count; i++) {
        UIViewController *childVc = self.childViewControllers[i];
        
        if ([childVc isViewLoaded]) return;
        
        CGFloat childVcW = self.view.width;
        CGFloat childVcX = childVcW * i;
        CGFloat childVcY = 0;
        CGFloat childVcH = self.view.height - kNavigationBarHeight - kScaleWidth(39);
        CGRect childVcF = CGRectMake(childVcX, childVcY, childVcW, childVcH);
        
        childVc.view.frame = childVcF;
        [self.scrollView addSubview:childVc.view];
        
    }
}

- (void)titleClick:(UIButton *)sender {
    
    if (sender == self.selectedButton) {
        return;
    }
    
    self.selectedButton.selected = NO;
    self.selectedButton.titleLabel.font = kGlobelRegularFont(14);
    sender.selected = YES;
    sender.titleLabel.font = kGlobelMediumFont(16);
    self.selectedButton = sender;
    
    
    [UIView animateWithDuration:0.25 animations:^{
        self.qyParm_indicatorView.centerX = sender.centerX;
    }];
    
    CGPoint offset = self.scrollView.contentOffset;
    offset.x = sender.tag * self.scrollView.width;
    [self.scrollView setContentOffset:offset animated:YES];
    
    self.gk_navTitle = sender.tag == 1 ? @"关注" : @"粉丝";
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    NSUInteger index = scrollView.contentOffset.x / scrollView.width;
    UIButton *titleButton = self.qyParm_buttonArray[index];
    [self titleClick:titleButton];
}




- (NSMutableArray *)qyParm_buttonArray {
    
    if (!_qyParm_buttonArray) {
        _qyParm_buttonArray = [NSMutableArray array];
    }
    return _qyParm_buttonArray;
}

- (NSString *)user_id{
    if (!_user_id) {
        _user_id = @"";




    }
    return _user_id;
}

@end
