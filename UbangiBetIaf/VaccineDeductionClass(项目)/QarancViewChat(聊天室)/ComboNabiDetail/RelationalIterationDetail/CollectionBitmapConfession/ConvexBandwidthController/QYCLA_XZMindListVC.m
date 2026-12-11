
#import "QYCLA_XZMindListVC.h"
#import "QYCLA_XZMindListHeaderView.h"
#import "QYCLA_MindModel.h"
#import "QYCLA_XZMindCell.h"
#import "QYCLA_XZMyReceiveMainVC.h"

@interface QYCLA_XZMindListVC ()<UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, strong) UITableView *tableView;

@property (assign, nonatomic) NSInteger page;

@property (nonatomic, strong) NSMutableArray<QYCLA_MindModel *> *qyParm_confessionDatas;

@property (nonatomic, strong) QYCLA_XZMindListHeaderView *qyParm_headerView;

@end

@implementation QYCLA_XZMindListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;

    [self setupUI];
    
    [self eiliao_setUpNavigationBar];
    
    [self Refresh];
    
    [self initData];

    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)setupUI {
    
    self.gk_navTitle = @"心意榜";
    self.view.backgroundColor = [UIColor whiteColor];
    
    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
        
    }
    
    [self.tableView registerClass:[QYCLA_XZMindCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZMindCell")];


    
    self.qyParm_associatedScollView = self.tableView;
}

- (void)eiliao_setUpNavigationBar {
    
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    UIBarButtonItem *rigthItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_wd) titleColor:[UIColor whiteColor] title:@"我的"];;
    self.gk_navRightBarButtonItem = rigthItem;
}

- (void)qyFunc_back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)qyFunc_wd {
    QYCLA_XZMyReceiveMainVC *vc = [[QYCLA_XZMyReceiveMainVC alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.qyParm_confessionDatas.count > 0 ? NO : YES qyParm_startY:kScaleWidth(350 + kNavigationBarHeight) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        
        [self initData];
    
    } qyParm_hideHandler:nil];

}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/rank") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = responseObject[@"d"][@"list"];




        [self.qyParm_confessionDatas removeAllObjects];
        [self.qyParm_confessionDatas addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_MindModel class] json:[list yy_modelToJSONString]]];
        
        self.qyParm_headerView.datas = self.qyParm_confessionDatas.copy;
        
        [self.tableView reloadData];
        
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
        [self.tableView.mj_header endRefreshing];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self.tableView.mj_header endRefreshing];
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    } showLoading:YES];
    
    
}


-(void)Refresh{
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        [self initData];
    }];
    
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    if (indexPath.row == 0) {
        return kScaleWidth(100);
    }
    return kScaleWidth(70);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    MJWeakSelf;
    QYCLA_XZMindCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZMindCell")];


    QYCLA_MindModel *model = self.qyParm_confessionDatas[indexPath.row+3];
    model.index = indexPath.row + 4;
    cell.model = model;
    cell.qyParm_iconUserAction = ^(NSString * _Nonnull userId) {
        if (userId.intValue != 0) {
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: userId];

        }
     };
    if (indexPath.row == 0) {
        [cell.qyParm_bgImg setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("confession_list_cell_bg0")]];

    }else{
        [cell.qyParm_bgImg setImage:[QYCLA_Image qyFunc_imageNamed:indexPath.row%2==0?kHMD("confession_list_cell_bg2"):kHMD("confession_list_cell_bg1")]];

    }
    
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.qyParm_confessionDatas.count > 3 ? self.qyParm_confessionDatas.count - 3 : 0;
}

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.tableHeaderView = self.qyParm_headerView;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 10)];
        _tableView.showsVerticalScrollIndicator = false;
        [self.view addSubview:_tableView];
        
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.view);
        }];
    }
    return _tableView;
}

- (NSMutableArray *)qyParm_confessionDatas {
    if (!_qyParm_confessionDatas) {
        _qyParm_confessionDatas = [@[] mutableCopy];
    }
    return _qyParm_confessionDatas;
}

- (QYCLA_XZMindListHeaderView *)qyParm_headerView {
    if (!_qyParm_headerView) {
        _qyParm_headerView = [[QYCLA_XZMindListHeaderView alloc] initWithFrame:CGRectMake(0, 0, kWidth,  kNavigationBarHeight + 290)];
    }
    return _qyParm_headerView;
}



@end
