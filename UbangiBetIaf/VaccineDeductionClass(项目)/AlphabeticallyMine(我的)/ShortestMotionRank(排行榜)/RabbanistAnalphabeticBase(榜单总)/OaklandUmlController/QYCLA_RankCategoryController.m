
#define TITLEVIEW_HEIGHT kScaleWidth(29)
//#define TITLEVIEW_WIDTH kScaleWidth(288)
#define TITLE_BUTTON_WIDTH kScaleWidth(70)

#define TITLE_BUTTON_MARGIN kScaleWidth(2)

#import "QYCLA_RankCategoryController.h"
#import "QYCLA_SonRankController.h"
#import "DDPopupView.h"
#import "QYCLA_CharmRankController.h"
#import "QYCLA_RichRankController.h"
#import "QYCLA_CharmSonRankController.h"

@interface QYCLA_RankCategoryController ()<UIScrollViewDelegate>
@property (nonatomic, weak) UIView *qyParm_buttonView;
@property (nonatomic, strong) UIButton *selectedButton;
@property (nonatomic, weak) UIScrollView *scrollView;


@end

@implementation QYCLA_RankCategoryController

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.scrollView.contentSize = CGSizeMake(self.view.frame.size.width * self.childViewControllers.count, 0);
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    [self qyFunc_setUpView];
    [self qyFunc_setTitleView];
    
    CGFloat buttonViewY = kNavigationBarHeight + kScaleWidth(10);
    
    if (!kIsiPhoneX && kStatusBarHeight > 20) {
        buttonViewY = kNavigationBarHeight + kScaleWidth(10) - 20;
        
    }
    
    CGFloat buttonViewW = (self.qyParm_segmentArrays.count * TITLE_BUTTON_WIDTH) + (self.qyParm_segmentArrays.count + 1) * TITLE_BUTTON_MARGIN;//TITLEVIEW_WIDTH;
    CGFloat buttonViewH = TITLEVIEW_HEIGHT;
    CGFloat buttonViewX = (self.view.width - buttonViewW) * 0.5;
    self.qyParm_buttonView.frame = CGRectMake(buttonViewX, buttonViewY, buttonViewW, buttonViewH);
    
    
    CGFloat scrollViewX = 0;
    CGFloat scrollViewY = self.qyParm_buttonView.bottom + kScaleWidth(10);
    CGFloat scrollViewW = self.view.width;
    CGFloat scrollViewH = self.view.height - scrollViewY;
    self.scrollView.frame = CGRectMake(scrollViewX, scrollViewY, scrollViewW, scrollViewH);

    
    
    [self qyFunc_addChildController];

}

- (void)qyFunc_setUpView {
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.bounces = NO;
    scrollView.pagingEnabled = YES;
    scrollView.delegate = self;
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    scrollView.showsHorizontalScrollIndicator = NO;
    scrollView.contentSize = CGSizeMake(self.view.width * 3, 0);
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
  

}

- (void)qyFunc_setTitleView {
    
    
    CGFloat titleButtonW = TITLE_BUTTON_WIDTH;
    NSUInteger count = self.qyParm_segmentArrays.count;
    
    
    UIView *qyParm_buttonView = [[UIView alloc] init];
    qyParm_buttonView.backgroundColor = kRGBColor(0xF1DFFF, 0.2);
    qyParm_buttonView.layer.cornerRadius = TITLEVIEW_HEIGHT * 0.5;
    qyParm_buttonView.layer.masksToBounds = YES;
    [self.view addSubview:qyParm_buttonView];
    self.qyParm_buttonView = qyParm_buttonView;
    
    

    CGFloat titleButtonH = kScaleWidth(25);
    CGFloat titleButtonY = (TITLEVIEW_HEIGHT - titleButtonH) * 0.5;
    
    CGFloat margin = TITLE_BUTTON_MARGIN;
    
    UIButton *firstTitleButton = nil;
    
    for (NSUInteger i = 0; i < count; i++) {
        
        QYCLA_SonRankSegmentTitleModel *model = self.qyParm_segmentArrays[i];
        UIButton *titleButton = [UIButton buttonWithType:UIButtonTypeCustom];
        titleButton.layer.cornerRadius = titleButtonH * 0.5;
        titleButton.layer.masksToBounds = YES;
        [titleButton setBackgroundImage:[UIImage new] forState:UIControlStateNormal];
        [titleButton setBackgroundImage:[UIImage imageNamed:@"rank_selete_day"] forState:UIControlStateSelected];
        [titleButton setTitleColor:kColor(0xffffff) forState:UIControlStateSelected];
        [titleButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
        
        titleButton.selected = NO;
        titleButton.tag = i;
        titleButton.titleLabel.font = kGlobelMediumFont(13);
        [titleButton addTarget:self action:@selector(titleClick:) forControlEvents:UIControlEventTouchUpInside];
        [titleButton setTitle:model.title forState:UIControlStateNormal];
        titleButton.frame = CGRectMake(i * titleButtonW + (i + 1) * margin, titleButtonY, titleButtonW, titleButtonH);
        
        [qyParm_buttonView addSubview:titleButton];
        
        if (i == 0) {
            firstTitleButton = titleButton;
        }
        
        
        Class class = NSClassFromString(model.className);
       
        
        UIViewController *vc = class.new;
        
        if([vc isKindOfClass:[QYCLA_SonRankController class]]) {
            QYCLA_SonRankController *rank = (QYCLA_SonRankController *)vc;
            rank.room_id = self.room_id;
            rank.category = model.category;
        }
        [self addChildViewController:vc];
    }
    
    
    
    firstTitleButton.selected = YES;
    [self titleClick:firstTitleButton];
    self.selectedButton = firstTitleButton;
    
}






- (void)titleClick:(UIButton *)sender {
    if (sender == self.selectedButton) {
        return;
    }
    sender.selected = YES;
    self.selectedButton.selected = NO;
    self.selectedButton = sender;
    
    CGFloat targetX = sender.tag * self.scrollView.frame.size.width;
    if (targetX < 0) targetX = 0;
    if (targetX > self.scrollView.contentSize.width) {
        targetX = self.scrollView.contentSize.width - self.scrollView.frame.size.width;
    }
    
    [self.scrollView setContentOffset:CGPointMake(targetX, 0) animated:YES];
}

- (void)qyFunc_addChildController {
    
    self.scrollView.contentSize = CGSizeMake(self.view.width * self.childViewControllers.count, 0);
    
    [self hn_addChildView];
    
}

- (void)hn_addChildView {
    NSUInteger index = self.scrollView.contentOffset.x / self.scrollView.width;
    
    UIViewController *childVc = self.childViewControllers[index];
    if ([childVc isViewLoaded]) return;
    
    childVc.view.frame = self.scrollView.bounds;
    [self.scrollView addSubview:childVc.view];
}

// MARK: UIScrollViewDelegate
- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView
{
    
    
    [self hn_addChildView];
    
    NSUInteger index = scrollView.contentOffset.x / scrollView.width;
}





- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    
    NSUInteger index = scrollView.contentOffset.x / scrollView.width;
    UIButton *titleButton = self.qyParm_buttonView.subviews[index];
    [self titleClick:titleButton];
    
    [self hn_addChildView];
    
}




@end
