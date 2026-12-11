
#import "QYCLA_WQWLiveRankVC.h"


#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_WQWRankSubVC.h"
#import "QYCLA_PKRankListVC.h"
#import "QYCLA_PKRulePopView.h"
#import "LEEAlert.h"
#import "QYCLA_CharmRankController.h"
#import "QYCLA_RichRankController.h"
#import "QYCLA_LoveRankViewController.h"

@interface QYCLA_WQWLiveRankVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate> 
{
    QYCLA_CharmRankController *charm;
    QYCLA_RichRankController *rich;
}
@property (nonatomic, weak) UIImageView *backgroundView;
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) NSArray *qyParm_categoryArr;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;


@end

@implementation QYCLA_WQWLiveRankVC

- (NSString *)voicepp_pointUpLoadPage_id {
    if (self.qyParm_isLive) {
        return kHMD("hothat_hotchat_list");

    }
    return kHMD("party_list");

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;

    self.view.backgroundColor = kWhiteColor;
    if (self.qyParm_isLive) {
        self.titles = @[@"直播间周榜", @"直播间月榜"];
    }else{
        self.titles = @[@"魅力榜",@"财富榜",@"真爱榜"];
        self.qyParm_categoryView.cellSpacing = kScaleWidth(25);
    }
    [self setupUI];
    
}



- (void)setupUI {
    
    UIImageView *backgroundView = [[UIImageView alloc] init];
    [self.view addSubview:backgroundView];
    self.backgroundView = backgroundView;
    self.backgroundView.image = [UIImage imageNamed:@"rank_charm_background"];
    [self.backgroundView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.offset(0);
        make.height.offset(kScaleWidth(420));
    }];
    
    self.gk_navTitleView = self.qyParm_categoryView;
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_listContainerView whc_AutoSize:0 top:0 right:0 bottom:0];
}

- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(280), 44)];//,kScaleWidth(100)
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kWhiteColor;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleColor = [UIColor ls_colorWithHexString:@"#FFFFFF" alpha:0.7];
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1;
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;

        _qyParm_categoryView.cellSpacing = 5;
        
        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = [UIColor whiteColor];
        qyParm_lineView.indicatorWidth = kScaleWidth(10);
        qyParm_lineView.indicatorHeight = kScaleWidth(3);
        qyParm_lineView.verticalMargin = kScaleWidth(3);

        _qyParm_categoryView.indicators = @[qyParm_lineView];


    }
    return _qyParm_categoryView;
}



- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    if (!self.qyParm_isLive) {

        if(index == 0){
            self.backgroundView.image = [UIImage imageNamed:@"rank_charm_background"];
            self.gk_navRightBarButtonItem = [UIBarButtonItem new];
            [self.backgroundView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.height.offset(kScaleWidth(420));
            }];
            
        }else if (index == 1) {
            
            self.backgroundView.image = [UIImage imageNamed:@"rank_all_background"];            self.gk_navRightBarButtonItem = [UIBarButtonItem new];
            [self.backgroundView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.height.offset(kScaleWidth(420));
            }];
        }else{
            [self.backgroundView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.height.offset(kScaleWidth(168));
            }];
            self.backgroundView.image = [UIImage imageNamed:@"rank_love_background"];
            self.gk_navRightBarButtonItem = [UIBarButtonItem new];
        }
    }
}






- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

        if(index == 0){
            charm = [QYCLA_CharmRankController new];
            return charm;
        }else if(index == 1){
            rich = [QYCLA_RichRankController new];
            return rich;
        }else if (index == 2){
            QYCLA_LoveRankViewController *love = [QYCLA_LoveRankViewController new];
            love.room_id = @"0";
            return love;
        }

    
    return nil;
    
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}

@end
