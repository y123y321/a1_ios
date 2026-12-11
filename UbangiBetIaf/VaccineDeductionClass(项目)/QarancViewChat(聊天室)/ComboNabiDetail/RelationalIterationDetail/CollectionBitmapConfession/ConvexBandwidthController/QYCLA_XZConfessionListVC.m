
#import "QYCLA_XZConfessionListVC.h"
#import "QYCLA_XZConfessionCell.h"
#import "QYCLA_ConfessionModel.h"
#import "QYCLA_XZConfessionDetailVC.h"

@interface QYCLA_XZConfessionListVC ()<UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, strong) UITableView *tableView;

@property (assign, nonatomic) NSInteger page;

@property (strong, nonatomic) NSMutableArray <QYCLA_ConfessionModel *> *qyParm_confessionDatas;

@property (copy, nonatomic) NSString *qyParm_urlString;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@property (nonatomic, copy) void (^qyParm_refreshEndHandler)();

@end

@implementation QYCLA_XZConfessionListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    _page = 1;
    
    [self Refresh];
    
    [self initData];
    
    [self.tableView registerClass:[QYCLA_XZConfessionCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZConfessionCell")];


    
    self.qyParm_associatedScollView = self.tableView;
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}


- (void)initData {
    NSString *location = @"";




    switch (self.qyParm_vcType) {
        case XZConfessionListVCTypeHot:
            location = kHMD("hot");


            break;
        case XZConfessionListVCTypeNew:
            location = kHMD("new");

            break;
        case XZConfessionListVCTypeMySend:
            location = kHMD("my_send");

            break;
        case XZConfessionListVCTypeMyGet:
            location = kHMD("my_get");

            break;
        default:
            break;
    }
    
    NSDictionary *qyParm_dict = @{
        @"location" : location,
        @"page" : @(_page),
        @"pagesize" : @10
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/list") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        self.qyParm_urlString = data[kHMD("rule_href")];

        
        if (self.qyParm_callBackUrl) {
            self.qyParm_callBackUrl(self.qyParm_urlString);
        }
        
        NSArray *list = [data valueForKey:@"list"];



        if (self.page == 1) {
            [self.qyParm_confessionDatas removeAllObjects];
        }
        
        [self.qyParm_confessionDatas addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_ConfessionModel class] json:[list yy_modelToJSONString]]];
        [self.tableView reloadData];
        
        if (list.count < 10) {
            self.tableView.mj_footer.hidden = true;
        }else{
            self.tableView.mj_footer.hidden = false;
        }
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self.tableView.mj_footer endRefreshing];
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        [self.tableView.mj_footer endRefreshing];
        if (self.qyParm_refreshEndHandler) {
            self.qyParm_refreshEndHandler();
        }
    } showLoading:YES];
    
}

-(void)Refresh{
    kWeakObj(self);
    self.tableView.mj_footer = [MJRefreshBackNormalFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self initData];
    }];
    
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.qyParm_confessionDatas.count > 0 ? NO : YES qyParm_startY:kScaleWidth(100) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        
        [self initData];
    
    } qyParm_hideHandler:nil];

}

- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)())qyParm_refreshEndHandler {
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    
    self.page = 1;
    
    [self initData];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    MJWeakSelf;
    QYCLA_XZConfessionCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZConfessionCell")];


    cell.model = self.qyParm_confessionDatas[indexPath.row];
    cell.qyParm_iconUserAction = ^(NSString * _Nonnull userId) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: userId];

    };
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.qyParm_confessionDatas.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_XZConfessionDetailVC *vc = [[QYCLA_XZConfessionDetailVC alloc] init];
    vc.qyParm_love_wall_id = self.qyParm_confessionDatas[indexPath.row].love_wall_id;
    vc.model = self.qyParm_confessionDatas[indexPath.row];
    [self.navigationController pushViewController:vc animated:YES];
}


- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.rowHeight = kScaleWidth(260);
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 10)];
        [self.view addSubview:_tableView];
        
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.view);
        }];
    }
    return _tableView;
}

- (NSMutableArray<QYCLA_ConfessionModel *> *)qyParm_confessionDatas {
    if (!_qyParm_confessionDatas) {
        _qyParm_confessionDatas = [@[] mutableCopy];
    }
    return _qyParm_confessionDatas;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    self.scrollCallback(scrollView);
}

- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}


@end
