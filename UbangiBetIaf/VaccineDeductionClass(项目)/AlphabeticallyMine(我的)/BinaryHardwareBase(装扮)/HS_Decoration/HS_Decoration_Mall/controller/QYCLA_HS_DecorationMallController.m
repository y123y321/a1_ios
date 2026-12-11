
#import "QYCLA_HS_DecorationMallController.h"

#import "QYCLA_HS_DecorationMalListController.h"
#import "QYCLA_HS_DecorationMallScoreController.h"
#import "QYCLA_HS_DecorationPersonalNumController.h"
#import "QYCLA_HS_DecorationRoomNumController.h"
#import "QYCLA_UserNumberController.h"
#import "QYCLA_RoomNumberController.h"
#import "JXCategoryListContainerView.h"
#import "JXCategoryView.h"
#import "QYCLA_HS_DecorationMallHeaderView.h"
#import "QYCLA_HS_MyDecorateController.h"

#import "QYCLA_HS_DecorationMallController.h"
#import "QYCLA_HS_DecorationFullPreview.h"
#import "QYCLA_HS_MalTreasureListController.h"

#define JXheightForHeaderInSection  kScaleWidth(30)

@interface QYCLA_HS_DecorationMallController ()<JXCategoryListContainerViewDelegate, JXCategoryViewDelegate, QYCLA_HS_DecorationMalListControllerDelegate>
@property (nonatomic, strong) QYCLA_HS_DecorationMallHeaderView *qyParm_headerView;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSArray <NSString *> *titles;

@property (nonatomic, strong) NSArray <id<JXCategoryListContentViewDelegate>> *qyParm_controllers;

@property (nonatomic, strong) QYCLA_HS_DecorationFullPreview *fullPreview;


@end

@implementation QYCLA_HS_DecorationMallController




- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitle = @"装饰商城";
    if (!self.qyParm_forMine) {
        UIBarButtonItem *qyParm_decoration = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_myDecoration) titleColor:kTitleColor999 titleFont:kGlobelMediumFont(14) title:@"我的装扮"];
        self.gk_navRightBarButtonItem = qyParm_decoration;
    }
    [self qyFunc_setUpView];
    
}
- (void)qyFunc_setUpView {
    
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_headerView];
    [self.view addSubview:self.qyParm_listContainerView];
    
    [self.qyParm_headerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.height.offset(kScaleWidth(186.0) + kNavigationBarHeight);
    }];
    
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_headerView.mas_bottom);
        make.left.right.equalTo(self.view);
        make.height.offset(JXheightForHeaderInSection);
    }];
    
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.left.right.equalTo(self.view);
        make.top.equalTo(self.qyParm_categoryView.mas_bottom);
    }];
}


- (void)qyFunc_myDecoration {
    QYCLA_HS_MyDecorateController *my = [[QYCLA_HS_MyDecorateController alloc] init];
    [self.navigationController pushViewController:my animated:YES];
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    
    return self.qyParm_controllers[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}

-(void)didSelectItem:(QYCLA_DecorationBaseModel *)model category:(HSDecorationCate)cate{
    if (cate == HSDecorationCateAvatar ||
        cate == HSDecorationCateLightWave) {
        [self.qyParm_headerView previewWith:model category:cate];
    }
    
    if (cate == HSDecorationCateHold ||
        cate == HSDecorationCateRide ||
        cate == HSDecorationCateMainPage||
        cate == HSDecorationCateEntrance) {
        [self previewItem:model category:cate];
    }
    
    if (cate == HSDecorationCateScore) {
        if ([model.ornament_category isEqualToString:kHMD("profile_effects")] ||
            [model.ornament_category isEqualToString:kHMD("mount")]) {
            [self previewItem:model category:cate];
        }else{
            [self.qyParm_headerView previewWith:model category:cate];
        }
    }
    
    
}

-(void)previewItem:(QYCLA_DecorationBaseModel *)model category:(HSDecorationCate)cate{
    [self.view addSubview:self.fullPreview];
    [self.fullPreview previewItem:model category:cate];
}



- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (NSArray<id<JXCategoryListContentViewDelegate>> *)qyParm_controllers{
    
    if (!_qyParm_controllers) {
        NSMutableArray *vcArr = [NSMutableArray array];
        
        if([[QYCLA_UserDefaults qyFunc_getConfigModel].mall_treasure_open isEqualToString:@"Y"]){
            QYCLA_HS_MalTreasureListController *baoXiang = [[QYCLA_HS_MalTreasureListController alloc] init];
            //        user.delegate = self;
            [vcArr addObject:baoXiang];
        }
        
        for (NSInteger i = 0; i < HSDecorationCatePersonalNum; i++) {
            QYCLA_HS_DecorationMalListController *vc = [QYCLA_HS_DecorationMalListController new];
            vc.delegate = self;
            vc.cate = i;
            [vcArr addObject:vc];
        }
        
        
        QYCLA_HS_DecorationPersonalNumController *user = [[QYCLA_HS_DecorationPersonalNumController alloc] init];
        user.cate = HSDecorationCatePersonalNum;
        user.delegate = self;
        [vcArr addObject:user];
        
        QYCLA_HS_DecorationRoomNumController *room = [[QYCLA_HS_DecorationRoomNumController alloc] init];
        room.cate = HSDecorationCateRoomNum;
        room.delegate = self;
        [vcArr addObject:room];
        
        _qyParm_controllers = [vcArr copy];
    }
    return _qyParm_controllers;
}


- (NSArray<NSString *> *)titles {
    
    if (!_titles) {
        
        if([[QYCLA_UserDefaults qyFunc_getConfigModel].mall_treasure_open isEqualToString:@"Y"]){
            _titles = @[@"宝箱",@"个性头饰", @"发言光波", @"头衔",@"座驾", @"主持头饰", @"入场特效",@"主页特效",@"炫彩气泡", @"积分兑换", @"个人靓号", @"派对牌照"];
        }else{
            _titles = @[@"个性头饰", @"发言光波", @"头衔",@"座驾", @"主持头饰", @"入场特效",@"主页特效",@"炫彩气泡", @"积分兑换", @"个人靓号", @"派对牌照"];
        }
        
    }
    return _titles;
}

- (QYCLA_HS_DecorationMallHeaderView *)qyParm_headerView {
    
    if (!_qyParm_headerView) {
        _qyParm_headerView = [[QYCLA_HS_DecorationMallHeaderView alloc] init];
        _qyParm_headerView.frame = CGRectMake(0, 0, self.view.width, kScaleWidth(186.0) + kNavigationBarHeight);
    }
    return _qyParm_headerView;
}

- (JXCategoryTitleView *)qyParm_categoryView {
    
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, JXheightForHeaderInSection)];
        
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        _qyParm_categoryView.titleLabelVerticalOffset = kScaleWidth(-2.5);
        _qyParm_categoryView.titleColor = kTitleColor666;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        
        
        _qyParm_categoryView.cellSpacing = kScaleWidth(30);
        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(22);
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        _qyParm_categoryView.cellWidthIncrement = kScaleWidth(3);
        _qyParm_categoryView.averageCellSpacingEnabled = NO;
        
        
        
        

        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor;
        qyParm_lineView.indicatorWidth = kScaleWidth(20);
        qyParm_lineView.indicatorHeight = 2;
        qyParm_lineView.verticalMargin = 2;
        qyParm_lineView.indicatorCornerRadius = 1;
        _qyParm_categoryView.indicators = @[qyParm_lineView];
    
        

    }
    return _qyParm_categoryView;
}


-(QYCLA_HS_DecorationFullPreview *)fullPreview{
    if (!_fullPreview) {
        _fullPreview = [QYCLA_HS_DecorationFullPreview new];
        _fullPreview.frame = CGRectMake(0.0, 0.0, kWidth, kHeight);
        _fullPreview.backgroundColor = [kTitleColor222 colorWithAlphaComponent:0.5];
    }
    return _fullPreview;
}

@end
