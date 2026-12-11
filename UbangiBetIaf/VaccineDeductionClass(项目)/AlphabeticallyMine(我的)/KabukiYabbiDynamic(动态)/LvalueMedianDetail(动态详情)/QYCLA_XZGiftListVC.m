
#import "QYCLA_XZGiftListVC.h"
#import "QYCLA_XZRankBaseCell.h"
#import "QYCLA_GiftListModel.h"
#import "QYCLA_BaseGiftMaskView.h"
#import "HNZoneModel.h"

@interface QYCLA_XZGiftListVC ()<UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, weak) QYCLA_BaseGiftMaskView *qyParm_giftView;

@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) UIView *qyParm_headerView;

@property (nonatomic, strong) XZMyGiftFoodView *qyParm_myFoodView;

@property (nonatomic, strong) NSMutableArray <QYCLA_GiftListModel *>*qyParm_userLists;

@property (nonatomic, strong) QYCLA_GiftListModel *qyParm_myModel;

@property (nonatomic, strong) UILabel *qyParm_totalLabel;

@end

@implementation QYCLA_XZGiftListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    [self setupUI];
    
    [self initData];
}

- (void)setupUI {
    
    self.view.backgroundColor = [UIColor whiteColor];
    
    [self.qyParm_headerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.height.offset(180 + kStatusBarHeight);
    }];
    
    [self.tableView registerClass:[QYCLA_XZRankBaseCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZRankBaseCell")];


    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_headerView.mas_bottom).offset(-22);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.qyParm_myFoodView.mas_top);
    }];
    
    [self.tableView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:12];
    
    MJWeakSelf;
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [weakSelf initData];
    }];

    self.gk_backStyle = GKNavigationBarBackStyleWhite;


}


- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)initData {
    
    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/giftlist_260") pamameters:@{kHMD("posts_id") : self.qyParm_dynamicID} qySucHandler:^(id  _Nonnull responseObject) {


        [weakSelf.qyParm_userLists removeAllObjects];
        NSDictionary *d = responseObject[@"d"];




        NSArray *list = responseObject[@"d"][@"list"];




        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_GiftListModel class] json:list.yy_modelToJSONString];
        [weakSelf.qyParm_userLists addObjectsFromArray:arr];
        [weakSelf.tableView reloadData];
        
        weakSelf.qyParm_totalLabel.text = [NSString stringWithFormat:@"%@人送礼 %@助力值",d[@"total_user_num"],d[@"total_coin"]];
        weakSelf.qyParm_myModel = [QYCLA_GiftListModel yy_modelWithDictionary:d[@"my"]];




        weakSelf.qyParm_myFoodView.qyParm_rankModel = weakSelf.qyParm_myModel;
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf.tableView.mj_header endRefreshing];
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
    } showLoading:true];
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.qyParm_userLists.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_XZRankBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZRankBaseCell")];


    cell.index = indexPath.row + 1;
    cell.qyParm_rankModel = self.qyParm_userLists[indexPath.row];
    return cell;
    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: self.qyParm_userLists[indexPath.row].user_id];
    
}

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.rowHeight = 77;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 10)];
        _tableView.backgroundColor = [UIColor whiteColor];
        [self.view addSubview:_tableView];
    }
    return _tableView;
}

- (UIView *)qyParm_headerView {
    if (!_qyParm_headerView) {
        _qyParm_headerView = [[UIView alloc] init];
        [self.view addSubview:_qyParm_headerView];
        
        UIImageView *bgimgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_bg-1")]];

        [_qyParm_headerView addSubview:bgimgView];
        [_qyParm_headerView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.equalTo(self.view);
            make.height.offset(kScaleWidth(220));
        }];
        [bgimgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(_qyParm_headerView);
        }];
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.text = @"礼物榜";
        titleLabel.textColor = kColor(0xFFFFFF);
        titleLabel.font = kGlobelMediumFont(36);
        [bgimgView addSubview:titleLabel];
        
        [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kNavigationBarHeight + 20);
            make.left.offset(kMargin15);
        }];
        
        self.qyParm_totalLabel = [[UILabel alloc] init];
        self.qyParm_totalLabel.textColor = kColor(0xFFFFFF);
        self.qyParm_totalLabel.font = kGlobelRegularFont(14);
        [bgimgView addSubview:self.qyParm_totalLabel];
        [self.qyParm_totalLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(titleLabel.mas_bottom).offset(6);
            make.left.offset(kMargin15);
        }];
    }
    return _qyParm_headerView;
}

- (XZMyGiftFoodView *)qyParm_myFoodView {
    if (!_qyParm_myFoodView) {
        _qyParm_myFoodView = [[XZMyGiftFoodView alloc] init];
        [self.view addSubview:_qyParm_myFoodView];
        
        MJWeakSelf;
        _qyParm_myFoodView.qyParm_callBack = ^{
          [weakSelf.qyParm_giftView qyFunc_showView];
        };
        
        [_qyParm_myFoodView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.offset(-kSafeAreaBottomHeight);
            make.left.right.equalTo(self.view);
            make.height.offset(kScaleWidth(77));
        }];
    }
    return _qyParm_myFoodView;
}

- (QYCLA_BaseGiftMaskView *)qyParm_giftView {
    
    if (!_qyParm_giftView) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        qyParm_giftView.qyParm_posts_id = self.qyParm_listZoneModel.short_posts_id;
        qyParm_giftView.user_id = self.qyParm_listZoneModel.user_id;
        qyParm_giftView.qyParm_onlyShowPack = YES;
        [qyParm_giftView qyFunc_recieveUserWithUser_avatar:self.qyParm_listZoneModel.user_avatar user_nickname:self.qyParm_listZoneModel.user_nickname];
        [self.view addSubview:qyParm_giftView];
        kWeakObj(self);
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
            kStrongObj(self);
            [self initData];
            
        };
        _qyParm_giftView = qyParm_giftView;
    }
    return _qyParm_giftView;
}

- (NSMutableArray *)qyParm_userLists {
    if (!_qyParm_userLists) {
        _qyParm_userLists = @[].mutableCopy;
    }
    return _qyParm_userLists;
}



@end

