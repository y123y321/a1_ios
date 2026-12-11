
#import "QYCLA_HNMyZoneCommentController.h"
#import "QYCLA_HNZoneDetailPageController.h"
#import "QYCLA_HNMyZoneCommentCell.h"

@interface QYCLA_HNMyZoneCommentController ()<UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@end

@implementation QYCLA_HNMyZoneCommentController



- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    self.view.backgroundColor = kBackgroundColor;
  
    [self hn_setUpView];
    
    [self hn_createRefresh];
    
    [self qyFunc_getData];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];
    
}

- (void)hn_setUpView {
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
    self.qyParm_associatedScollView = tableView;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.backgroundColor = kBackgroundColor;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.view addSubview:tableView];
    tableView.tableFooterView = [[UIView alloc] init];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)hn_createRefresh {
    
    kWeakObj(self);
    
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        
        kStrongObj(self);
        self.page = 1;
        [self.dataSourceArray removeAllObjects];
        self.tableView.mj_footer.hidden = NO;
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


    parameters[kHMD("pagesize")] = @"10";




    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/myComment") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        NSInteger qyParm_total = [[d valueForKey:kHMD("pagetotal")] integerValue];

        
        NSArray *items = [d valueForKey:kHMD("items")];

  
        if (self.page == 1) {
            self.tableView.mj_footer.hidden = NO;
            [self.dataSourceArray removeAllObjects];
            
        }
        
        if (qyParm_total <= self.page) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        for (NSDictionary *dic in items) {
            
            HNMyZoneCommentModel *qyParm_commentModel = [HNMyZoneCommentModel qyFunc_modelWithJson:dic];
            
            QYCLA_HNMyZoneCommentLayout *qyParm_commentLayout = [[QYCLA_HNMyZoneCommentLayout alloc] init];
            
            [qyParm_commentLayout qyFunc_layoutWithModel:qyParm_commentModel];
            
            [self.dataSourceArray addObject:qyParm_commentLayout];
            
        }
        
        [self.tableView reloadData];
        
        [self hn_showEmptyStatusWithNetworkStatus:YES];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [self hn_showEmptyStatusWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self hn_showEmptyStatusWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
    
}

- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self.dataSourceArray removeAllObjects];
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNMyZoneCommentLayout *qyParm_commentLayout = self.dataSourceArray[indexPath.row];
    
    QYCLA_HNMyZoneCommentCell *cell = [QYCLA_HNMyZoneCommentCell qyFunc_cellWithTableView:tableView];
    
    [cell qyFunc_setCellDataWithLayout:qyParm_commentLayout];
    
    kWeakObj(self);
    cell.qyParm_avatarHandler = ^(QYCLA_HNMyZoneCommentLayout * _Nonnull qyParm_commentLayout) {
        kStrongObj(self);
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: qyParm_commentLayout.qyParm_commentModel.user_id];

    };
    
    return cell;
    
}




- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNMyZoneCommentLayout *qyParm_commentLayout = self.dataSourceArray[indexPath.row];
    
    return qyParm_commentLayout.cellHeight;
    
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HNMyZoneCommentLayout *qyParm_commentLayout = self.dataSourceArray[indexPath.row];
    
    HNMyZoneCommentModel *qyParm_commentModel = qyParm_commentLayout.qyParm_commentModel;
    
    QYCLA_HNZoneDetailPageController *qyParm_detail = [[QYCLA_HNZoneDetailPageController alloc] init];
    qyParm_detail.qyParm_posts_id = qyParm_commentModel.short_posts_id;
    [self.navigationController pushViewController:qyParm_detail animated:YES];
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}
@end
