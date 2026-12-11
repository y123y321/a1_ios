
#import "QYCLA_RankBaseController.h"
#import "QYCLA_RankCategoryController.h"
#import "QYCLA_RichRankController.h"
#import "QYCLA_CharmRankController.h"
#import "QYCLA_SegmentTitleModel.h"
#import "QYCLA_HomePageBaseController.h"
#import "QYCLA_GradientView.h"
#import "QYCLA_LoveRankViewController.h"
#import "QYCLA_GuardRankViewController.h"

@interface QYCLA_RankBaseController ()<UIScrollViewDelegate>
@property (nonatomic, weak) UIImageView *backgroundView;
@property (nonatomic, weak) UIView *qyParm_buttonView;
@property (nonatomic, weak) UIView *qyParm_indicatorView;
@property (nonatomic, strong) UIButton *selectedButton;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, strong) NSMutableArray *qyParm_buttonArray;
@property (nonatomic, strong) NSArray <QYCLA_SegmentTitleModel *> *qyParm_segmentArrays;

@end

@implementation QYCLA_RankBaseController

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("first_page_list");

}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;

    
    [self eiliao_setUpNavigationBar];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setTitleView];
    
    [self qyFunc_addChildController];
    
}




- (void)eiliao_setUpNavigationBar {
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
}


- (void)qyFunc_setTitleView {
    
    CGRect rectOfNavigationbar = self.navigationController.navigationBar.frame;
    CGFloat buttonViewY = rectOfNavigationbar.origin.y;
    CGFloat buttonViewW = kScaleWidth(300);
    CGFloat buttonViewH = rectOfNavigationbar.size.height;
    CGRect buttonViewF = CGRectMake(0, buttonViewY, buttonViewW, buttonViewH);
    UIView *qyParm_buttonView = [[UIView alloc] init];
    qyParm_buttonView.frame = buttonViewF;
    self.gk_navTitleView = qyParm_buttonView;
    self.qyParm_buttonView = qyParm_buttonView;
    
    NSUInteger count = self.qyParm_segmentArrays.count;
    CGFloat titleButtonW = qyParm_buttonView.width / count;
    CGFloat titleButtonH = qyParm_buttonView.height;
    
    UIButton *firstTitleButton = nil;
    
    for (NSUInteger i = 0; i < count; i++) {
        QYCLA_SegmentTitleModel *model = self.qyParm_segmentArrays[i];
        UIButton *titleButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [titleButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
        titleButton.selected = NO;
        titleButton.tag = i;
        titleButton.titleLabel.font = kGlobelMediumFont(17);
        [titleButton addTarget:self action:@selector(titleClick:) forControlEvents:UIControlEventTouchUpInside];
        [titleButton setTitle:model.title forState:UIControlStateNormal];
        titleButton.frame = CGRectMake(i * titleButtonW, 0, titleButtonW, titleButtonH);
        
        [qyParm_buttonView addSubview:titleButton];
        
        [self.qyParm_buttonArray addObject:titleButton];
        
        if (i == 0) {
            firstTitleButton = titleButton;
        }
        
        
        Class class = NSClassFromString(model.className);
        UIViewController *vc = class.new;
        if([vc isKindOfClass:[QYCLA_RankCategoryController class]]) {
            QYCLA_RankCategoryController *catogory = (QYCLA_RankCategoryController *)vc;
            catogory.room_id = self.room_id;
        }else if ([vc isKindOfClass:[QYCLA_LoveRankViewController class]]){
            QYCLA_LoveRankViewController *love = (QYCLA_LoveRankViewController *)vc;
            love.room_id = self.room_id;
        }else if ([vc isKindOfClass:[QYCLA_GuardRankViewController class]]){
            QYCLA_GuardRankViewController *love = (QYCLA_GuardRankViewController *)vc;
            love.room_id = self.room_id;
        }
        [self addChildViewController:vc];
        
    }
    

    
    UIView *qyParm_indicatorView = [[UIView alloc] init];
    qyParm_indicatorView.backgroundColor = kColor(0xFFFFFF);
    qyParm_indicatorView.height = kScaleWidth(3);
    qyParm_indicatorView.top = qyParm_buttonView.height - qyParm_indicatorView.height -  kScaleWidth(5);
    qyParm_indicatorView.width = kScaleWidth(31);
    qyParm_indicatorView.centerX = firstTitleButton.centerX;
    [qyParm_buttonView addSubview:qyParm_indicatorView];
    [qyParm_indicatorView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(1.25)];
    self.qyParm_indicatorView = qyParm_indicatorView;
    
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
    
    
    if (!self.room_id.isNotBlank) {
        return;
    }
    if (sender.tag == 0) {
        
        self.backgroundView.image = [UIImage imageNamed:@"rank_charm_background"];
        [self.backgroundView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(420));
        }];
    } else if (sender.tag == 1) {
        
        self.backgroundView.image = [UIImage imageNamed:@"rank_all_background"];
        [self.backgroundView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(420));
        }];

    } else if (sender.tag == 2) {
        
        self.backgroundView.image = [UIImage imageNamed:@"rank_love_background"];
        [self.backgroundView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(168));
        }];
        
    } else {
        
        self.backgroundView.image = [UIImage imageNamed:@"rank_guard_background"];
        [self.backgroundView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(237));
        }];
    }
    
}

- (void)qyFunc_addChildController {
    
    self.scrollView.contentSize = CGSizeMake(self.view.width * self.childViewControllers.count, 0);
    
    [self hn_addChildView];
    
}


- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)qyFunc_setUpView {
    
    
    UIImageView *backgroundView = [[UIImageView alloc] init];
    [self.view addSubview:backgroundView];
    self.backgroundView = backgroundView;
    backgroundView.image = [UIImage imageNamed:@"rank_charm_background"];
    [self.backgroundView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.offset(0);
        make.height.offset(kScaleWidth(420));
    }];

    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.bounces = NO;
    scrollView.pagingEnabled = YES;
    scrollView.delegate = self;
    scrollView.showsHorizontalScrollIndicator = NO;
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    self.scrollView.frame = self.view.bounds;

}

- (void)hn_addChildView {
    NSUInteger index = self.scrollView.contentOffset.x / self.scrollView.width;
   
    UIViewController *childVc = self.childViewControllers[index];
    if ([childVc isViewLoaded]) return;
    
    childVc.view.frame = self.scrollView.bounds;
    [self.scrollView addSubview:childVc.view];
}

- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView{
    [self hn_addChildView];
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
    
    NSUInteger index = scrollView.contentOffset.x / scrollView.width;
    UIButton *titleButton = self.qyParm_buttonView.subviews[index];
    [self titleClick:titleButton];
    [self hn_addChildView];
}



- (NSArray<QYCLA_SegmentTitleModel *> *)qyParm_segmentArrays {
    
    if (!_qyParm_segmentArrays) {
        
        if (self.room_id.isNotBlank) {
            NSString *rank1 = @"魅力榜";
            NSString *rank2 = @"财富榜";
            NSString *rank3 = @"真爱榜";
            NSString *rank4 = @"守护榜";
            QYCLA_SegmentTitleModel *qyParm_charm = [QYCLA_SegmentTitleModel qyFunc_modelWithTitle:rank1 className:@"QYCLA_CharmRankController"];
            QYCLA_SegmentTitleModel *qyParm_rich = [QYCLA_SegmentTitleModel qyFunc_modelWithTitle:rank2 className:@"QYCLA_RichRankController"];
            QYCLA_SegmentTitleModel *qyParm_love = [QYCLA_SegmentTitleModel qyFunc_modelWithTitle:rank3 className:@"QYCLA_LoveRankViewController"];
            QYCLA_SegmentTitleModel *qyParm_guard = [QYCLA_SegmentTitleModel qyFunc_modelWithTitle:rank4 className:@"QYCLA_GuardRankViewController"];

            _qyParm_segmentArrays = @[qyParm_charm, qyParm_rich, qyParm_love, qyParm_guard];
        }else{
            NSString *rank1  = @"总魅力榜";
            NSString *rank2  = @"总贡献榜";
            QYCLA_SegmentTitleModel *qyParm_charm = [QYCLA_SegmentTitleModel qyFunc_modelWithTitle:rank1 className:@"QYCLA_CharmRankController"];
            QYCLA_SegmentTitleModel *qyParm_rich = [QYCLA_SegmentTitleModel qyFunc_modelWithTitle:rank2 className:@"QYCLA_RichRankController"];
            _qyParm_segmentArrays = @[qyParm_charm, qyParm_rich];
        }
    }
    return _qyParm_segmentArrays;
}
@end
