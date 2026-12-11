
#import "QYCLA_HS_MyDecorateController.h"
#import "JXCategoryListContainerView.h"
#import "JXCategoryView.h"
#import "QYCLA_HS_MyDecorateListController.h"
#import "QYCLA_HS_DecorateConfigure.h"
#import "QYCLA_HS_DecorationMallController.h"
#import "QYCLA_HS_MyDecorateCollectController.h"


@interface QYCLA_HS_MyDecorateController ()<JXCategoryListContainerViewDelegate, JXCategoryViewDelegate, QYCLA_HS_MyDecorateChildControllerDelegate>

@property (nonatomic, strong) JXCategoryListContainerView *listContainerView;

@property (nonatomic, strong) JXCategoryTitleView *categoryView;

@property (nonatomic, strong) NSArray <NSString *> *titles;

@property (nonatomic, strong) NSArray <QYCLA_HS_MyDecorateBaseController *> *listControllers;

@property (nonatomic, assign) NSInteger currentIndex;

@end

@implementation QYCLA_HS_MyDecorateController


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.gk_navTitle = @"我的装扮";
    self.gk_navBackgroundColor = [UIColor clearColor];
    
    UIButton *cancleButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(cancelAction) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:self.isFromRoom?@"装饰商城":@"恢复默认"];
    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithCustomView:cancleButton];
    self.gk_navRightBarButtonItem = item;
    
    [self configUI];
}

- (void)configUI {
    self.view.backgroundColor = kBackgroundColor;
    [self.view addSubview:self.listContainerView];
    [self.listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.left.right.equalTo(self.view);
        make.top.offset(kNavigationBarHeight + kScaleWidth(30.0));
    }];
    self.categoryView.listContainer = self.listContainerView;
    [self.view addSubview:self.categoryView];
}

-(void)cancelAction{
    if (self.isFromRoom) {
        QYCLA_HS_DecorationMallController *vc = [QYCLA_HS_DecorationMallController new];
        vc.qyParm_forMine = true;
        [self.navigationController pushViewController:vc animated:true];
    }else{
        NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
        parametes[kHMD("user_avatar_frame")] = @"0";
        parametes[kHMD("user_bubble")] = @"0";
        parametes[kHMD("user_mount")] = @"0";
        parametes[kHMD("user_sound_wave")] = @"0";
        parametes[kHMD("user_entrance_effects")] = @"0";
        parametes[kHMD("user_title_id")] = @"0";
        parametes[kHMD("user_profile_effects")] = @"0";
        parametes[kHMD("user_host_seat")] = @"0";
        @weakify(self)
        [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
            @strongify(self)
            for (NSInteger i = 0; i < self.listControllers.count; i++) {
                if (i != self.currentIndex) {
                    self.listControllers[i].needReloadDataWhenAppear = YES;
                }else{
                    [self.listControllers[i] requestData];
                }
            }
        }];
    }
}

-(void)backDefault{
    
}



- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    return self.listControllers[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}

-(void)listContainerViewDidScroll:(UIScrollView *)scrollView{
    self.currentIndex = scrollView.contentOffset.x / kWidth;
}


- (NSArray<NSString *> *)titles {
    
    if (!_titles) {       
        _titles = @[@"个性头饰", @"发言光波", @"头衔",@"座驾", @"主持头饰", @"入场特效",@"主页特效",@"炫彩气泡"];
    }
    return _titles;
}

-(NSArray<QYCLA_HS_MyDecorateBaseController *> *)listControllers{
    if (!_listControllers) {
        NSMutableArray *vcArr = [NSMutableArray array];
        for (NSInteger i = 0; i < HSDecorationCateScore; i++) {
            
            
            if (i == HSDecorationCateHold ||
                i == HSDecorationCateEntrance) {
                QYCLA_HS_MyDecorateCollectController *vc = [QYCLA_HS_MyDecorateCollectController new];
                vc.delegate = self;
                vc.cate = i;
                [vcArr addObject:vc];
            }else{
                QYCLA_HS_MyDecorateListController *vc = [QYCLA_HS_MyDecorateListController new];
                vc.delegate = self;
                vc.cate = i;
                [vcArr addObject:vc];
            }
            
        }
        
        _listControllers = [vcArr copy];
    }
    return _listControllers;
}

- (JXCategoryListContainerView *)listContainerView {
    if (_listContainerView == nil) {
        _listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _listContainerView;
}


- (JXCategoryTitleView *)categoryView {
    if (!_categoryView) {
        
        JXCategoryTitleView *categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, kNavigationBarHeight, self.view.width, kScaleWidth(30.0))];
        
        categoryView.backgroundColor = kBackgroundColor;
        categoryView.titles = self.titles;
        categoryView.delegate = self;
        categoryView.titleSelectedColor = kTitleColor222;
        categoryView.titleSelectedFont = kGlobelMediumFont(14);
        categoryView.titleFont = kGlobelRegularFont(14);
        categoryView.titleLabelVerticalOffset = kScaleWidth(-2.5);
        categoryView.titleColor = kTitleColor666;
        categoryView.titleColorGradientEnabled = YES;
        
        
        categoryView.cellSpacing = kScaleWidth(30);
        categoryView.contentEdgeInsetLeft = kScaleWidth(22);
        categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        categoryView.cellWidthIncrement = kScaleWidth(3);
        categoryView.averageCellSpacingEnabled = NO;
        
        
        JXCategoryIndicatorImageView *indicatorImageView = [[JXCategoryIndicatorImageView alloc] init];
        indicatorImageView.indicatorImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("dress_indicator_image")];
        

        JXCategoryIndicatorLineView *lineView = [[JXCategoryIndicatorLineView alloc] init];
        lineView.indicatorColor = kThemeColor;
        lineView.indicatorWidth = kScaleWidth(20);
        lineView.indicatorHeight = 2;
        lineView.verticalMargin = 2;
        lineView.indicatorCornerRadius = 1;
        categoryView.indicators = @[lineView];
        _categoryView = categoryView;
        

    }
    return _categoryView;
}

@end
