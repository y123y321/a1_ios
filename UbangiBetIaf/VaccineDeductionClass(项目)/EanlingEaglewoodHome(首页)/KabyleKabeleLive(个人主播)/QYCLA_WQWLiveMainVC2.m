
#import "QYCLA_WQWLiveMainVC2.h"
#import "QYCLA_SearchBaseController.h"
#import "QYCLA_WQWLiveNewRankVC.h"
#import "QYCLA_WQWLiveRankVC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWLiveListVC.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_SearchBaseController.h"
#import "QYCLA_CreateLiveRoomVC.h"

#import "QYCLA_SetRoomController.h"
#import "QYCLA_CreateLiveRoomVC.h"
#import "QYCLA_UserCertificationController.h"
#import "QYCLA_HomeNewbieGuidanceView.h"

@implementation WQWLiveCategoryTypeModel

@end


@interface QYCLA_WQWLiveMainVC2 ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) NSArray *qyParm_categoryArr;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) UIView *navigationView;

@end

@implementation QYCLA_WQWLiveMainVC2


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
    
    UIButton *rankbtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [rankbtn setImage:[UIImage imageNamed:@"icon-热聊榜"] forState:UIControlStateNormal];
    [rankbtn addTarget:self action:@selector(qyFunc_room) forControlEvents:UIControlEventTouchUpInside];
    [self.navigationView addSubview:rankbtn];
    [rankbtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.navigationView).offset(-12);
        make.bottom.equalTo(self.navigationView);
        make.height.mas_equalTo(44);
        make.width.mas_equalTo(60);
    }];
    
    UIButton *btn = [UIButton newBtnByPram:kTitleColor222 font:kGlobelSemiboldFont(17) title:@"电台"];
    [self.navigationView addSubview:btn];
    [btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(12);
        make.bottom.equalTo(self.navigationView);
        make.height.mas_equalTo(44);
    }];
    
    UIImageView *img = [[UIImageView alloc] init];
    img.backgroundColor = kColor(0x6346EF);
    img.layer.cornerRadius = 2;
    img.layer.masksToBounds = true;
    [btn addSubview:img];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(btn);
        make.bottom.equalTo(btn).offset(-kScaleWidth(3));
        make.width.mas_equalTo(kScaleWidth(17));
        make.height.mas_equalTo(kScaleWidth(3));
    }];
    
    
    UIButton *searchBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [searchBtn setImage:[UIImage imageNamed:@"home_search"] forState:UIControlStateNormal];
    [searchBtn setImage:[UIImage imageNamed:@"home_search"] forState:UIControlStateHighlighted];

    [searchBtn addTarget:self action:@selector(qyFunc_search) forControlEvents:UIControlEventTouchUpInside];
    [searchBtn setTitle:@"房间" forState:UIControlStateNormal];
    [searchBtn setTitleColor:kColor(0xA1A1A1) forState:UIControlStateNormal];
    [searchBtn setTitleEdgeInsets:UIEdgeInsetsMake(0, kScaleWidth(12), 0, 0)];
      
    searchBtn.titleLabel.font = kGlobelSemiboldFont(13);
    searchBtn.backgroundColor = [kWhiteColor colorWithAlphaComponent:0.4];
    searchBtn.layer.cornerRadius = kScaleWidth(15);
    searchBtn.layer.masksToBounds = true;
    searchBtn.layer.borderWidth = kScaleWidth(0.5);
    searchBtn.layer.borderColor = kColor(0x282727).CGColor;
      
    [self.view addSubview:searchBtn];
    [searchBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(kScaleWidth(12));
        make.right.equalTo(self.view).offset(-kScaleWidth(12));
        make.height.mas_equalTo(kScaleWidth(30));
        make.top.equalTo(self.navigationView.mas_bottom);
    }];

    
    
    [self.view addSubview:self.qyParm_categoryView];
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.equalTo(searchBtn.mas_bottom).offset(10);
        make.height.mas_equalTo(kScaleWidth(36));
    }];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
        
    [self.view addSubview:self.qyParm_listContainerView];
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_categoryView.mas_bottom);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view);
    }];
}



- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navigationBar.hidden = true;
    [self setupNavigationView];
    [self qyFunc_getCategory];
    
}




- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if (self.titles.count == 0) {
        [self qyFunc_getCategory];
    }


}


- (void)qyFunc_getCategory {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/live/getLiveRoomCategory") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr = [NSArray yy_modelArrayWithClass:[WQWLiveCategoryTypeModel class] json:[[[responseObject valueForKey:@"d"]valueForKey:@"list"] yy_modelToJSONString]];
        if (arr.count == weakSelf.titles.count) {
            return;
        }
        NSMutableArray *titlesArr = [NSMutableArray array];
        NSMutableArray *qyParm_categoryArr = [NSMutableArray array];
        for (WQWLiveCategoryTypeModel *model in arr) {
            [titlesArr addObject:model.category_name];
            [qyParm_categoryArr addObject:model.category_id];
        }
        weakSelf.titles = titlesArr;
        weakSelf.qyParm_categoryArr = qyParm_categoryArr;
        weakSelf.qyParm_categoryView.titles = titlesArr;
        [weakSelf.qyParm_categoryView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:false];
}



- (NSArray *)titles{
    if (!_titles) {
        _titles = @[];
        _qyParm_categoryArr = @[];
    }
    return _titles;
}

- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 10, kWidth, 44)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleFont = kGlobelMediumFont(13);
        _qyParm_categoryView.titleSelectedFont = kGlobelSemiboldFont(15);
        _qyParm_categoryView.titleColor = kTitleColor222;
        
        
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.2;
        _qyParm_categoryView.titleLabelStrokeWidthEnabled = NO;
        _qyParm_categoryView.selectedAnimationEnabled = YES;
        _qyParm_categoryView.cellWidthZoomEnabled = YES;
        _qyParm_categoryView.cellWidthZoomScale = 1.2;
        _qyParm_categoryView.averageCellSpacingEnabled = YES;

        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(20);
        _qyParm_categoryView.cellSpacing = kScaleWidth(24);
        
        JXCategoryIndicatorLineView *lineView = [[JXCategoryIndicatorLineView alloc] init];
        lineView.indicatorColor =  kColor(0x6346EF);
        lineView.indicatorWidth = JXCategoryViewAutomaticDimension;
        lineView.lineStyle = JXCategoryIndicatorLineStyle_Lengthen;
        lineView.verticalMargin = kScaleWidth(4);
        lineView.indicatorWidth = kScaleWidth(17);
        _qyParm_categoryView.indicators = @[lineView];

    }
    return _qyParm_categoryView;
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    QYCLA_WQWLiveListVC *vc2 = [QYCLA_WQWLiveListVC new];
    vc2.qyParm_categoryId = self.qyParm_categoryArr[index];
    vc2.index = index;
    return vc2;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}



- (void)clickLive {
    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneMyRoom]) {
        return;
    }
    if (![[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"Y"]) {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:@"实名认证通过后才能开启直播哦~" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
            QYCLA_UserCertificationController * vc = [[QYCLA_UserCertificationController alloc] init];
            [self.navigationController pushViewController:vc animated:true];
        }];
    }else{
        if ([QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
            QYCLA_CreateLiveRoomVC  *vc = [QYCLA_CreateLiveRoomVC new];
            [self.navigationController pushViewController:vc animated:true];
        }
    }
}
- (void)qyFunc_room {
    QYCLA_WQWLiveNewRankVC *rank = [[QYCLA_WQWLiveNewRankVC alloc] init];
    rank.qyParm_isLive = true;
    [self.navigationController pushViewController:rank animated:YES];
}

- (void)clickRoom {
        if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneMyRoom]) {
            return;
        }
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        if (!qyParm_userModel.user_phone.isNotBlank) {
        }else if ([qyParm_userModel.user_own_room_id integerValue] <= 0 || !qyParm_userModel.user_own_room_id.isNotBlank) {
            QYCLA_SetRoomController  *setRoom = [[QYCLA_SetRoomController alloc] init];
            setRoom.qyParm_donotPop = YES;
            [self.navigationController pushViewController:setRoom animated:YES];
        } else {
            [Toast showTipsViewWithString:@"进入房间"];
            
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:qyParm_userModel.user_own_room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel * _Nonnull qyParm_baseModel) {
            }];
            
        }
}
- (void)qyFunc_search {
    QYCLA_SearchBaseController *search = [[QYCLA_SearchBaseController alloc] init];
    [self.navigationController pushViewController:search animated:YES];
}

- (void)viewToTop {
    QYCLA_WQWLiveListVC *category = [self.qyParm_listContainerView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)];
    [category.collectionView scrollToTop];
}




@end



