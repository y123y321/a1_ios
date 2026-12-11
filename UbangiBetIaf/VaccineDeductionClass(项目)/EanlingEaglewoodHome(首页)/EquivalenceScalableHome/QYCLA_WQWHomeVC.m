
#import "QYCLA_WQWHomeVC.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_DiscoveryBaseExpressionWallView.h"
#import "JXPagerView.h"
#import "JXCategoryView.h"
#import "LEEAlert.h"
#import "QYCLA_VoiceRoomTool.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_HNPublishZoneController.h"
#import "QYCLA_XZConfessionMainVC.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZHeaderTopCell.h"
#import "QYCLA_DiscoveryBaseSectionView.h"
#import "QYCLA_HNZoneCategoryController.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import "QYCLA_TopicListVC.h"
#import "SDCycleScrollView.h"
#import "UIViewController+Extension.h"
#import "QYCLA_XZTagBottomView.h"
#import "QYCLA_WSLWaterFlowLayout.h"
#import "QYCLA_HNZoneTopicListVC.h"
#import "QYCLA_SVGPas.h"
#import "QYCLA_GifFaceTool.h"
#import "QYCLA_GrabSingViewModel.h"


@interface QYCLA_WQWHomeVC ()<JXPagerViewDelegate,JXCategoryViewDelegate,JXCategoryListContainerViewDelegate,UICollectionViewDataSource,UICollectionViewDelegate,SDCycleScrollViewDelegate,WSLWaterFlowLayoutDelegate>

@property (nonatomic, strong) UIView *navigationView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) NSMutableArray <NSString *> *titles;




@property(nonatomic, strong) NSMutableArray <UILabel *> *labArray;


@end

@implementation QYCLA_WQWHomeVC

- (void)viewToTop {
    UIViewController *category = [self.qyParm_listContainerView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)];
    [category performSelector:@selector(viewToTop)];
}

-(UIView *)navigationView{
    if (!_navigationView){
        _navigationView = [[UIView alloc] init];
        _navigationView.backgroundColor = [UIColor clearColor];
        [self.view addSubview:_navigationView];
        [_navigationView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.equalTo(self.view);
            make.height.mas_equalTo(kNavigationBarHeight);
        }];
    }
    return _navigationView;
}

-(void)setupNavigationView{
    UIImageView *bgUmg = [UIImageView qyFunc_markImageByName:@"login_bgn2"];
    [self.view addSubview:bgUmg];
    [bgUmg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.height.offset(kScaleWidth(168));
    }];
    
    [self.navigationView addSubview:self.qyParm_categoryView];
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(44));
        make.bottom.equalTo(self.navigationView);
    }];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;

    [self.view addSubview:self.qyParm_listContainerView];
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.navigationView.mas_bottom);
        make.left.right.equalTo(self.view);
        make.bottom.offset(-kTabbarHeight);
    }];
    
    UIButton *qyParm_dynamicAddButton = [[UIButton alloc] init];
    [qyParm_dynamicAddButton setImage:[UIImage imageNamed:@"icon_dynamic_publish"] forState:UIControlStateNormal];
    
    [qyParm_dynamicAddButton addTarget:self action:@selector(hn_publish) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_dynamicAddButton];
    
    [qyParm_dynamicAddButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(48), kScaleWidth(62)));
        make.bottom.offset(-kScaleWidth(100));
        make.right.offset(-kScaleWidth(15));
    }];
}



- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.gk_navigationBar.hidden = true;
    self.gk_statusBarStyle = UIStatusBarStyleDefault;
    self.view.backgroundColor = kColor(0xF8F9FA);
    [self setupNavigationView];
    
    
    [[QYCLA_GifFaceTool shareInstance] qyFunc_downloadGifFace];
    [QYCLA_MGJRouter openURL:kHMD("appdelegate_all_start_heart")];
    [QYCLA_GrabSingViewModel checkSelfISRoom];
    
}

- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    if(index == 2){
        QYCLA_HNZoneTopicListVC *vc = [QYCLA_HNZoneTopicListVC new];
        return vc;;
    }
    
    MJWeakSelf;
    QYCLA_HNZoneCategoryController *vc = [[QYCLA_HNZoneCategoryController alloc] init];
    vc.position = index == 0?kHMD("selection"):@"time";
 
    return vc;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}
- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, kScaleWidth(44))];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = [UIColor clearColor];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kColor(0x181818);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleSelectedFont = kGlobelSemiboldFont(20);
        _qyParm_categoryView.titleColor = [UIColor ls_colorWithHexString:@"0x181818" alpha:0.5];
        _qyParm_categoryView.cellWidthIncrement = kScaleWidth(8);
        _qyParm_categoryView.cellSpacing = kScaleWidth(15);
        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(20);
        _qyParm_categoryView.averageCellSpacingEnabled = NO;
        
        JXCategoryIndicatorImageView *indicatorImageView = [[JXCategoryIndicatorImageView alloc] init];
        indicatorImageView.indicatorImageView.image = kIMAGEMake(kHMD("line_blue"));
        indicatorImageView.indicatorImageViewSize = CGSizeMake(kScaleWidth(34), kScaleWidth(10));
        indicatorImageView.verticalMargin = 0;
        _qyParm_categoryView.indicators = @[indicatorImageView];

        
    }
    return _qyParm_categoryView;
}

- (NSMutableArray<NSString *> *)titles {
    
    if (!_titles) {
        _titles = [NSMutableArray arrayWithArray:@[@"热门",@"最新",@"话题"]];
    }
    return _titles;
}





- (UIView *)listView{
    return self.view;
}


- (void)hn_publish {
    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneReleaseNews]) {
        return;
    }
    [self qyFunc_didTouchToPublishNormal];
}
- (void)qyFunc_didTouchToPublishNormal {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/checkRule") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        QYCLA_HNPublishZoneController *publish = [[QYCLA_HNPublishZoneController alloc] init];
        [weakSelf.navigationController pushViewController:publish animated:YES];
        publish.qyParm_publishSuccessHandler = ^{
        };
       } otherCodeHandler:^(id  _Nonnull responseObject) {
       } qyFiaHandler:^(NSError * _Nonnull error) {
       } qyParm_endRefresh:^{
       } showLoading:YES];
}


@end
