
#import "QYCLA_MyInvitationRecordController.h"
#import "QYCLA_MyInvitationRecordHeaderView.h"
#import "QYCLA_MyInvitationRecordModel.h"
#import "QYCLA_MyInvitationRecordCell.h"
#import "QYCLA_MyEarningSectionView.h"
#import "QYCLA_HomePageBaseController.h"
@interface QYCLA_MyInvitationRecordController ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, weak) QYCLA_MyInvitationRecordHeaderView *qyParm_headerView;
@end

@implementation QYCLA_MyInvitationRecordController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"邀请记录";
    self.view.backgroundColor = kBackgroundColor;
    self.page = 1;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    
    [self qyFunc_getData];
}


- (void)qyFunc_setUpView {
    
    QYCLA_MyInvitationRecordHeaderView *qyParm_headerView = [[QYCLA_MyInvitationRecordHeaderView alloc] init];
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    
    UITableView *tableView = [[UITableView alloc] init];
    self.qyParm_associatedScollView = tableView;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.bounces = YES;
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorColor = kLineColor;
    tableView.rowHeight = kScaleWidth(71);
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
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



    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/inviteDetail") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSString *user_invite_total = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_invite_total"]];
        NSString *user_invite_affect_total = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_invite_affect_total"]];
        
        [self.qyParm_headerView qyFunc_setViewDataWithTotal:user_invite_total effective:user_invite_affect_total];
        
        
        NSArray *list = [data valueForKey:@"list"];



        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        
        if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        for (NSDictionary *dic in list) {
            
            QYCLA_MyInvitationRecordModel *model = [QYCLA_MyInvitationRecordModel qyFunc_modelWithJson:dic];
            
            [self.dataSourceArray addObject:model];
            
        }
        
        [self.tableView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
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
    
    QYCLA_MyInvitationRecordCell *cell = [QYCLA_MyInvitationRecordCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_MyInvitationRecordModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyInvitationRecordModel *model = self.dataSourceArray[indexPath.row];
    
    QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
    homePage.user_id = model.user_id;
    [self.navigationController pushViewController:homePage animated:YES];
    
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    
    return kScaleWidth(44);
    
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
    QYCLA_MyEarningSectionView *sectionView = [[QYCLA_MyEarningSectionView alloc] init];
    sectionView.imageName = kHMD("my_invitation_section");

    sectionView.titleLabel.text = @"邀请记录";
    return sectionView;
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.view.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(180);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    CGFloat tableViewX = headerViewX;
    CGFloat tableViewY = self.qyParm_headerView.bottom;
    CGFloat tableViewW = headerViewW;
    CGFloat tableViewH = self.view.height - tableViewY;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}





@end
