
#import "QYCLA_WQWHomeRecomdVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_DiscoveryBaseSectionView.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_DiscoveryBaseOnlineView.h"
#import "UIViewController+Extension.h"

#import "QYCLA_HomeRecomdFriendCell.h"
#import "QYCLA_HomePlayingModel.h"

#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_CZHPopView.h"


#import "QYCLA_WQWHomeDoughnutColletionCell.h"


#import "QYCLA_DiscoveryBaseHeaderView.h"
#import "LEEAlert.h"
#import "QYCLA_YZEHomeGodPlayView.h"
#import "QYCLA_YZESkillSharingCategoryListVC.h"
#import "QYCLA_YZESkillSharingIndexController.h"
#import "QYCLA_HomeBasePlayingViewController.h"
#import "QYCLA_VoiceCardController.h"

#import "QYCLA_QuickMatchVC.h"



@interface WQWNewBaseHeaderCell : UICollectionViewCell

@property (nonatomic, weak) UILabel *titleLabel;

@property (nonatomic, strong) QYCLA_BUserBoxImageView *qyParm_titleImgView;
@property (nonatomic, strong) UIImageView *iconImageView;
@end

@implementation WQWNewBaseHeaderCell

- (instancetype)initWithFrame:(CGRect)frame{
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;
        [iconImageView whc_AutoSize:0 top:0 right:0 bottom:0];
        

        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textColor = kColor(0xffffff);
        titleLabel.font = kGlobelRegularFont(12);
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        titleLabel.whc_LeftSpace(kScaleWidth(5)).whc_TopSpace(kScaleWidth(8));
        
        self.qyParm_titleImgView = [QYCLA_BUserBoxImageView new];
        [self.contentView addSubview:self.qyParm_titleImgView];
        
        [self.qyParm_titleImgView whc_AutoSize:0 top:0 right:0 bottom:0];
    }
    return self;
}



@end



@interface QYCLA_WQWHomeRecomdVC ()<YZEDiscoveryBaseHeaderViewDataSource,UITableViewDelegate,UITableViewDataSource,UICollectionViewDelegate,UICollectionViewDataSource>
@property (nonatomic, copy) NSString *gender;

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, weak) QYCLA_DiscoveryBaseHeaderView *qyParm_headerView;

@property (nonatomic, strong) QYCLA_YZEHomeGodPlayView *qyParm_godPlayView;

@property (nonatomic, weak) QYCLA_DiscoveryBaseOnlineView *qyParm_doughnutView;
@property (nonatomic, strong) NSMutableArray *qyParm_doughnutDataSourceArray;

@property (strong, nonatomic) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *qyParm_hotChatArray;

@property (nonatomic, strong) UIView *qyParm_headView;


@end

@implementation QYCLA_WQWHomeRecomdVC

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("first_page_recommend");

}


- (void)viewToTop {
    [self.tableView scrollToTop];
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView{
}



- (void)viewDidLoad {
    [super viewDidLoad];
    


    
    
    
    
    [self setupUI];
    [self qyFunc_getData];
    self.view.backgroundColor = [UIColor clearColor];
    self.tableView.backgroundColor = [UIColor clearColor];
}

- (void)qyFunc_getData {
    [self getDetailData];
    
}

- (void)getDetailData {

    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/indexV290") pamameters:@{@"page":@(self.page),kHMD("gender"):self.gender,kHMD("has_quick_match"):@"1"} qySucHandler:^(id  _Nonnull responseObject) {



        kStrongObj(self);

        NSDictionary *d = [responseObject valueForKey:@"d"];



        
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_HomePlayingModel class] json:[[d valueForKey:kHMD("user_room_list")] yy_modelToJSONString]];

        if (self.page == 1) {
            [self.dataSourceArray removeAllObjects];
            NSArray *arr2 = [NSArray yy_modelArrayWithClass:[QYCLA_HomeCategoryModel class] json:[[d valueForKey:kHMD("recommend_list")] yy_modelToJSONString]];

            if (arr2.count > 0) {
                [self.qyParm_doughnutDataSourceArray removeAllObjects];
                [self.qyParm_doughnutView qyFunc_setViewDataWithArray:arr2];
                [self.qyParm_doughnutDataSourceArray addObjectsFromArray:arr2];
            }
            NSArray *arr3 = [NSArray yy_modelArrayWithClass:[HomeRecommdTopListModel class] json:[[d valueForKey:kHMD("top_list")] yy_modelToJSONString]];

            if (arr3.count > 0) {
                [self.qyParm_hotChatArray removeAllObjects];
                [self.qyParm_hotChatArray addObjectsFromArray:arr3];
                [self.collectionView reloadData];
            }
        }
        if (arr.count == 0) {
            [self.tableView.mj_footer endRefreshingWithNoMoreData];
        }else{
            [self.dataSourceArray addObjectsFromArray:arr];
            [self.tableView reloadData];
        }
        if (arr.count < 20) {
            self.tableView.mj_footer.hidden = true;
        }else{
            self.tableView.mj_footer.hidden = false;
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:false];

    }





     







- (void)qyFunc_getCatoryDataWithLocation:(NSString *)location pagesize:(NSString *)pagesize qySucHandler:(void (^)(NSArray <QYCLA_HomeCategoryModel *>* array))qySucHandler {
    MJWeakSelf
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("location")] = location;

    parameters[@"page"] = @(1);


    parameters[kHMD("pagesize")] = pagesize;



    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOHomeCategory pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        NSMutableArray *array = [NSMutableArray array];
        for (NSDictionary *dic in list) {
            QYCLA_HomeCategoryModel *model = [QYCLA_HomeCategoryModel qyFunc_modelWithJson:dic];
            model.proportion = 0.783;
            [array addObject:model];
        }
        if (qySucHandler) {
            qySucHandler(array);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
    
}




- (void)updateGender:(NSString *)gender {
    self.gender = gender;
    self.page = 1;
    [self getDetailData];
}
- (void)clickSeting:(UIButton *)sender {
    CGRect absoluteRect = [sender convertRect:sender.bounds toView:[UIApplication sharedApplication].keyWindow];
    CGPoint refPoint = CGPointMake(absoluteRect.origin.x + absoluteRect.size.width / 2 - kScaleWidth(65), absoluteRect.origin.y +absoluteRect.size.height + kScaleWidth(10));
    QYCLA_CZHPopView *popView = [QYCLA_CZHPopView czh_popUpWithPoint:refPoint];
    UIColor *color1 = [self.gender isEqualToString:kHMD("all")]?kTitleColor222: kTitleColor999;



    UIColor *color2 = [self.gender isEqualToString:kMale]?kTitleColor222:kTitleColor999;


    UIColor *color3 = [self.gender isEqualToString:kFemale]?kTitleColor222:kTitleColor999;


    [popView czh_addItemWithImageName:@"" title:@"查看全部" titleColor:color1 qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        [self updateGender:kHMD("all")];



    }];
    [popView czh_addItemWithImageName:@"" title:@"只看男生" titleColor:color2 qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        [self updateGender:kMale];


    }];
    [popView czh_addItemWithImageName:@"" title:@"只看女生" titleColor:color3 qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        [self updateGender:kFemale];


    }];
    [popView qyFunc_showView];
}


- (void)setupUI {
    MJWeakSelf
    
    
    [self.view addSubview:self.tableView];
    self.tableView.whc_TopSpace(15).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    self.page = 1;
    
    
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [weakSelf qyFunc_getData];
    }];
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf getDetailData];
    }];

    
    self.tableView.tableHeaderView = self.qyParm_headView;
}


- (UIView *)listView{
    return self.view;
}

- (UIView *)qyParm_headView{
    if (!_qyParm_headView) {
        MJWeakSelf
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(430 - 90))];


        [view addSubview:self.collectionView];

        
        self.collectionView.whc_LeftSpace(0).whc_TopSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(95));
        weakSelf.qyParm_headerView.dataSource = weakSelf;

        
        QYCLA_DiscoveryBaseSectionView *qyParm_doughnutSectionView = [[QYCLA_DiscoveryBaseSectionView alloc] init];
        [qyParm_doughnutSectionView qyFunc_dSetimg:@"icon-派对"];
        [qyParm_doughnutSectionView qyFunc_setTitle:@"语音派对"];
        [view addSubview:qyParm_doughnutSectionView];
        
        QYCLA_DiscoveryBaseOnlineView *qyParm_doughnutView = [[QYCLA_DiscoveryBaseOnlineView alloc] init];
        [view addSubview:qyParm_doughnutView];
        self.qyParm_doughnutView = qyParm_doughnutView;
        [qyParm_doughnutView setQyParm_rightJump:^{
            [weakSelf jumpTabIndex:1];
        }];
        
        
        QYCLA_DiscoveryBaseSectionView *friendView = [[QYCLA_DiscoveryBaseSectionView alloc] init];
        [friendView qyFunc_dSetimg:@"icon-扩列"];
        [friendView qyFunc_setTitle:@"扩列交友"];
        [view addSubview:friendView];

        UIButton *btn = [[UIButton alloc]init];
        [btn setBackgroundColor:[UIColor whiteColor]];
        [btn setImage:kIMAGEMake(kHMD("home_category_seting_icon")) forState:UIControlStateNormal];

        [btn addTarget:self action:@selector(clickSeting:) forControlEvents:UIControlEventTouchUpInside];
        [btn setEnlargeEdgeWithTop:20 right:20 bottom:20 left:20];
        [view addSubview:btn];
        
        
        qyParm_doughnutSectionView.whc_TopSpaceToView(kScaleWidth(2), self.collectionView).whc_Height(kScaleWidth(45)).whc_LeftSpace(0).whc_RightSpace(0);
        qyParm_doughnutView.whc_TopSpaceToView(0, qyParm_doughnutSectionView).whc_Height(kScaleWidth(145)).whc_LeftSpace(0).whc_RightSpace(0);


        friendView.whc_TopSpaceToView(kScaleWidth(5), qyParm_doughnutView).whc_Height(kScaleWidth(45)).whc_LeftSpace(0).whc_RightSpace(0);
        btn.whc_CenterYToView(0, friendView).whc_RightSpace(kMargin16);
        _qyParm_headView = view;
    }
    return _qyParm_headView;
}



- (UITableView *)tableView{
    if (!_tableView) {
        _tableView = [[UITableView alloc]init];
        _tableView.delegate = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.dataSource = self;
        _tableView.showsVerticalScrollIndicator = false;
        

        
    }
    return _tableView;;
}

- (void)qyFunc_pushRoom:(NSString *)room_id {
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomFriendEnter];
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel *qyParm_baseModel) {




    }];
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(105);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HomePlayingModel *model = self.dataSourceArray[indexPath.row];
    static NSString *identifier = @"QYCLA_HomeRecomdFriendCell";
    QYCLA_HomeRecomdFriendCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_HomeRecomdFriendCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    [cell setModel:model];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_HomePlayingModel *model = self.dataSourceArray[indexPath.row];
    [self qyFunc_pushRoom:model.user_enter_room_id];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}

    

- (void)jumpTabIndex:(NSInteger)index {
    [self.tabBarController setSelectedIndex:index];
}




- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.itemSize = CGSizeMake(kScaleWidth(74), kScaleWidth(84));
        layout.minimumLineSpacing = kScaleWidth(7);
        layout.minimumInteritemSpacing = 0;
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));

        
        
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = false;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView registerClass:[WQWNewBaseHeaderCell class] forCellWithReuseIdentifier:kHMD("WQWNewBaseHeaderCell")];




        _collectionView = collectionView;
    }
    return _collectionView;
}




- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.qyParm_hotChatArray.count;;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    WQWNewBaseHeaderCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WQWNewBaseHeaderCell") forIndexPath:indexPath];


    HomeRecommdTopListModel *model = self.qyParm_hotChatArray[indexPath.row];
    [cell.iconImageView qyFunc_setImageWithUrl:model.icon];
    if (model.gif_url.isNotBlank) {
        [cell.qyParm_titleImgView qyFunc_setImageWithUrl:model.gif_url];
    }else{
        cell.qyParm_titleImgView.image = [UIImage new];
    }
    return cell;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomRecommend];
    HomeRecommdTopListModel *model = self.qyParm_hotChatArray[indexPath.row];
    [self headerClick:model];
}


- (NSMutableArray *)qyParm_hotChatArray {
    if (!_qyParm_hotChatArray) {
        _qyParm_hotChatArray = @[].mutableCopy;
    }
    return _qyParm_hotChatArray;
}




- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;;
}



- (NSArray<YZEDiscoveryBaseFunctionModel *> *)qyFunc_modelInheaderView:(QYCLA_DiscoveryBaseHeaderView *)qyParm_headerView {
    MJWeakSelf;

    YZEDiscoveryBaseFunctionModel *leader = [YZEDiscoveryBaseFunctionModel qyFunc_modelWithIcon:@"discovery_2" title:@"放肆歌唱" qyParm_subTitle:@"唱你想唱" type:YZEDiscoveryFunctionShowDetailType qyParm_touchHandler:^{
        [QYCLA_BuriedPointTool insertPointType:PointFindSing];
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].music_game_show_flg isEqualToString:@"N"]) {




            return;
        }
        [QYCLA_MGJRouter openURL:kHMD("yze_/openPop")];



    }];

    YZEDiscoveryBaseFunctionModel *rank = [YZEDiscoveryBaseFunctionModel qyFunc_modelWithIcon:@"discovery_1" title:@"游戏开黑" qyParm_subTitle:@"" type:YZEDiscoveryFunctionShowIconType qyParm_touchHandler:^{
        [QYCLA_BuriedPointTool insertPointType:PointFindGame];

        LEEAlert.actionsheet.config.
        LeeHeaderColor([UIColor clearColor]).
        LeeCornerRadii(CornerRadiiMake(10, 10, 0, 0)).
        LeeActionSheetHeaderCornerRadii(CornerRadiiZero()).
        LeeCustomView(weakSelf.qyParm_godPlayView).
        LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0))
        .
        LeeHeaderColor([UIColor clearColor])
        .LeeActionSheetBottomMargin(0.0f)
        .LeeActionSheetBackgroundColor([UIColor whiteColor])
        .LeeCornerRadius(kScaleWidth(12)).
        LeeMaxWidth(kWidth).
        LeeShow();
    }];

    YZEDiscoveryBaseFunctionModel *friend = [YZEDiscoveryBaseFunctionModel qyFunc_modelWithIcon:@"discovery_4" title:@"找朋友" qyParm_subTitle:@"偶遇对的TA" type:YZEDiscoveryFunctionShowDetailType qyParm_touchHandler:^{
        QYCLA_VoiceCardController *collect = [[QYCLA_VoiceCardController alloc] init];
        [weakSelf.navigationController pushViewController:collect animated:YES];
    }];

    YZEDiscoveryBaseFunctionModel *recharge = [YZEDiscoveryBaseFunctionModel qyFunc_modelWithIcon:@"discovery_3" title:@"动态广场" qyParm_subTitle:@"找玩伴 不孤单" type:YZEDiscoveryFunctionShowIconSVGA qyParm_touchHandler:^{
        QYCLA_HomeBasePlayingViewController *vc = [QYCLA_HomeBasePlayingViewController new];

        vc.qyParm_isOnline = true;
        [weakSelf.navigationController pushViewController:vc animated:YES];
    }];

    return @[leader,rank, friend, recharge];
}


     
     
     
- (QYCLA_YZEHomeGodPlayView *)qyParm_godPlayView{
    if (!_qyParm_godPlayView) {
        MJWeakSelf
        _qyParm_godPlayView = [QYCLA_YZEHomeGodPlayView new];
        [_qyParm_godPlayView setBlock:^(NSString * _Nonnull room_id) {
            [QYCLA_BuriedPointTool insertPointType:PointGameQuickOrder];
            [LEEAlert closeWithCompletionBlock:^{
                if (room_id.isNotBlank) {
                    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:weakSelf inviteUserId:[QYCLA_UserDefaults qyFunc_getUserModel].user_id room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




                    }];
                }
            }];
        } qyParm_allBlock:^{
            [LEEAlert closeWithCompletionBlock:^{
                QYCLA_YZESkillSharingIndexController *vc = [QYCLA_YZESkillSharingIndexController new];
                [weakSelf.navigationController pushViewController:vc animated:true];
            }];
        } qyParm_detailBlock:^(YZESkillSharingHomeCategoryModel * _Nonnull model) {
            [LEEAlert closeWithCompletionBlock:^{
                QYCLA_YZESkillSharingCategoryListVC *vc = [QYCLA_YZESkillSharingCategoryListVC new];
                vc.qyParm_skill_id = model.skill_id;
                vc.titleName = model.skill_name;
                [weakSelf.navigationController pushViewController:vc animated:true];
            }];
        }];
    }
    return _qyParm_godPlayView;
}


- (void)headerClick:(HomeRecommdTopListModel *)model {
    if ([model.target_type isEqualToString:kHMD("quick_match")]) {


        QYCLA_QuickMatchVC *vc = [QYCLA_QuickMatchVC new];
        vc.modalPresentationStyle = UIModalPresentationFullScreen;
        [self presentViewController:vc animated:true completion:^{
            
        }];
    }else if ([model.target_type isEqualToString:kHMD("skill")]) {


        QYCLA_YZESkillSharingIndexController *vc = [QYCLA_YZESkillSharingIndexController new];
        vc.targetId = model.category_id;
        [self.navigationController pushViewController:vc animated:true];
    }else if ([model.target_type isEqualToString:kHMD("friend")]) {

        QYCLA_VoiceCardController *collect = [[QYCLA_VoiceCardController alloc] init];
        [self.navigationController pushViewController:collect animated:YES];
    }else if ([model.target_type isEqualToString:kHMD("online_new_user_list")]) {

        QYCLA_HomeBasePlayingViewController *vc = [QYCLA_HomeBasePlayingViewController new];
        vc.qyParm_isOnline = true;
        [self.navigationController pushViewController:vc animated:YES];
    }else if ([model.target_type isEqualToString:kHMD("music_game")]) {

        [self pushMusic];
    }else if ([model.target_type isEqualToString:kHMD("room")]){


        [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/Room/getMostHotValueRoomId") pamameters:@{kHMD("target_type"):kHMD("room"),kHMD("category_id"):model.category_id} qySucHandler:^(id  _Nonnull responseObject) {


            NSString *roomid = [NSString stringWithFormat:@"%@",[[responseObject objectForKey:@"d"] objectForKey:@"room_id"]];
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:roomid room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {



            }];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    }else{
        [QYCLA_BuriedPointTool insertData:model.page_id];
        YZEAppTargetType type = [QYCLA_YZEGlobalTool returnTargetType:model.target_type];
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] qyFunc_gotoTargetWithTargetType:(type) targetUrl:model.category_id targetID:@"" shareFlg:@"" webCategory:nil];



    }
}



- (UIViewController *)getCurrentVC {
    UIViewController  * currentVC = nil;
    UIViewController  * rootVC = [[UIApplication sharedApplication].delegate window].rootViewController;
    if([rootVC isKindOfClass:[UINavigationController class]]){
        currentVC = ((UINavigationController *) rootVC).topViewController;
    }else if ([rootVC isKindOfClass:[UITabBarController class]]){
        UIViewController  * tabBarVC = ((UITabBarController *)rootVC).selectedViewController;
        if([tabBarVC isKindOfClass:[UINavigationController class]]){
            currentVC = ((UINavigationController *) tabBarVC).topViewController;
        }else{
            currentVC = tabBarVC;
        }
    }else{
        currentVC = rootVC;
    }
    return currentVC;
}

- (void)pushMusic {
    [QYCLA_BuriedPointTool insertPointType:PointFindSing];
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].music_game_show_flg isEqualToString:@"N"]) {





        return;
    }
    [QYCLA_MGJRouter openURL:kHMD("yze_/openPop")];



}




@end
