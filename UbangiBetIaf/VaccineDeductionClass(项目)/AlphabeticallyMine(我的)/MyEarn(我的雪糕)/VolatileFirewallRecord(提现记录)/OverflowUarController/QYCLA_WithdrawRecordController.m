
#import "QYCLA_WithdrawRecordController.h"
#import "QYCLA_WithdrawRecordModel.h"
#import "QYCLA_WithdrawRecordLayout.h"
#import "QYCLA_WithdrawRecordCell.h"

@interface QYCLA_WithdrawRecordController ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, assign) BOOL qyParm_isRefeshing;
@end

@implementation QYCLA_WithdrawRecordController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    self.gk_navTitle = @"提现记录";
    self.view.backgroundColor = kBackgroundColor;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    
}
- (void)qyFunc_setUpView {
    
 
    UITableView *tableView = [[UITableView alloc] init];
    self.qyParm_associatedScollView = tableView;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorColor = kLineColor;
    tableView.contentInset = UIEdgeInsetsMake(0, 0, kScaleWidth(15), 0);
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        
        if (self.qyParm_isRefeshing == YES) {
            return ;
        }
        self.qyParm_isRefeshing = YES;
        self.page = 1;
        [self qyFunc_getData];
    }];
    
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        if (self.qyParm_isRefeshing == YES) {
            return ;
        }
        self.qyParm_isRefeshing = YES;
        self.page++;
        [self qyFunc_getData];
    }];
}


- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = kHMD("all");




    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/withdraw/log") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        
  
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        
        if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        for (NSDictionary *dic in list) {
            
            QYCLA_WithdrawRecordModel *model = [QYCLA_WithdrawRecordModel qyFunc_modelWithJson:dic];
            
            QYCLA_WithdrawRecordLayout *layout = [[QYCLA_WithdrawRecordLayout alloc] init];
            
            [layout qyFunc_layoutWithModel:model];
            
            [self.dataSourceArray addObject:layout];
            
        }
   
    
        [self.tableView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    


        self.qyParm_isRefeshing = NO;
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        self.qyParm_isRefeshing = NO;
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    }  qyFiaHandler:^(NSError * _Nonnull error) {
        self.qyParm_isRefeshing = NO;
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
    
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(100) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WithdrawRecordCell *cell = [QYCLA_WithdrawRecordCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_WithdrawRecordLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WithdrawRecordLayout *layout = self.dataSourceArray[indexPath.row];
    
    return layout.cellHeight;
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
