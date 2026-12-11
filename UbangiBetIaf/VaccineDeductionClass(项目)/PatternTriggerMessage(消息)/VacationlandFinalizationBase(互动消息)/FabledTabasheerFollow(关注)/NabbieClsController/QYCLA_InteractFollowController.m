
#import "QYCLA_InteractFollowController.h"
#import "QYCLA_InteractMessageCell.h"
#import "QYCLA_InteractMessageModel.h"

@interface QYCLA_InteractFollowController ()<UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, assign) NSInteger page;

@end

@implementation QYCLA_InteractFollowController



- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.page = 1;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.rowHeight = kScaleWidth(83);
    tableView.separatorColor = kLineColor;;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    tableView.tableFooterView = [UIView new];
    
    
}


- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
    }];
    
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self qyFunc_getData];
    }];
    
}


- (void)qyFunc_getData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/notification") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *qyParm_listArray = [data valueForKey:@"list"];



        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        
        if (qyParm_listArray.count <= 0 || qyParm_listArray.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        for (NSDictionary *dic in qyParm_listArray) {
            
            QYCLA_InteractMessageModel *model = [QYCLA_InteractMessageModel qyFunc_modelWithJson:dic];
            
            [self.dataSourceArray addObject:model];
            
        }
        
        [self.tableView reloadData];
        
        
        
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
        
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
    
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_InteractMessageCell *cell = [QYCLA_InteractMessageCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_InteractMessageModel *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:layout];
    
    return cell;
    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}


@end
