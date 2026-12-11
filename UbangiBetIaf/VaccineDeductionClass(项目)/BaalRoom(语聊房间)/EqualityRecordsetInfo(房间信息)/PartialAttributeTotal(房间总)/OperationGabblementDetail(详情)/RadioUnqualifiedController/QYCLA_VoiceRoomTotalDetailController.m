
#import "QYCLA_VoiceRoomTotalDetailController.h"
#import "QYCLA_VoiceRoomTotalHeaderBaseView.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomTotalDetailCell.h"
#import "QYCLA_VoiceRoomTotalDetailModel.h"
#import "QYCLA_MyEarningSectionView.h"
#import "QYCLA_VoiceRoomTotalHourDetailCell.h"

@interface QYCLA_VoiceRoomTotalDetailController ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) QYCLA_VoiceRoomTotalHeaderBaseView *qyParm_headerView;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@end

@implementation QYCLA_VoiceRoomTotalDetailController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"房间流水";
    self.view.backgroundColor = kBackgroundColor;
    self.page = 1;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)qyFunc_setUpView {
    
    QYCLA_VoiceRoomTotalHeaderBaseView *qyParm_headerView = [[QYCLA_VoiceRoomTotalHeaderBaseView alloc] init];

    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    [self.qyParm_headerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.equalTo(self.view);
        make.height.mas_equalTo(kScaleWidth(94));
    }];
    
    UITableView *tableView = [[UITableView alloc] init];
    self.qyParm_associatedScollView = tableView;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.bounces = YES;
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorColor = kLineColor;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_headerView.mas_bottom).offset(10);
        make.left.right.bottom.equalTo(self.view);
     
    }];
  
    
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
    
    NSString *path = kHMD("live/room/waterList");
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = JPSEInstance.qyParm_currentSuspensionId;


    parameters[kHMD("start_date")] = self.startDate;

    parameters[kHMD("end_date")] = self.endDate;

    
    if(self.isHour){
        parameters[@"hour"] = @"0";
        path = @"live/room/waterHour";
    }else{
        parameters[@"page"] = @(self.page);
        parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);
    }
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:path pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [data valueForKey:@"list"];

        if(self.isHour){
            NSString *stat_coin = [NSString stringWithFormat:@"%@", [data[@"stat"] valueForKey:@"room_stat_consume_coin"]];
            [self.qyParm_headerView qyFunc_updateDetailWithTotal:stat_coin];

        }else{
            NSString *stat_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"stat_coin"]];
            [self.qyParm_headerView qyFunc_updateDetailWithTotal:stat_coin];
        }
        
        
        if(self.isHour){
            self.tableView.mj_footer.hidden = YES;
            [self.dataSourceArray removeAllObjects];
            NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_VoiceRoomTotalDetailHourModel class] json:list];
            [self.dataSourceArray addObjectsFromArray:arr];
            
        }else{
            if (self.page == 1) {
                [self.dataSourceArray removeAllObjects];
                self.tableView.mj_footer.hidden = NO;
            }
            
            if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
                self.tableView.mj_footer.hidden = YES;
            }
            for (NSDictionary *dic in list) {
                QYCLA_VoiceRoomTotalDetailModel *model = [QYCLA_VoiceRoomTotalDetailModel qyFunc_modelWithJson:dic];
                [self.dataSourceArray addObject:model];
            }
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
    
    if(self.isHour){
        QYCLA_VoiceRoomTotalHourDetailCell *cell = [QYCLA_VoiceRoomTotalHourDetailCell qyFunc_cellWithTableView:tableView];
        
        QYCLA_VoiceRoomTotalDetailHourModel *model = self.dataSourceArray[indexPath.row];
        
        [cell qyFunc_setCellDataWithModel:model];
        
        return cell;
    }
    
    QYCLA_VoiceRoomTotalDetailCell *cell = [QYCLA_VoiceRoomTotalDetailCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_VoiceRoomTotalDetailModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    if(self.isHour){
        return kScaleWidth(120);
    }
    return kScaleWidth(79);
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    
    
    return kScaleWidth(44);
    
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
    QYCLA_MyEarningSectionView *sectionView = [[QYCLA_MyEarningSectionView alloc] init];
    sectionView.lineColor = [UIColor clearColor];
    sectionView.titleLabel.text = @"全部记录";
    
    return sectionView;
}




- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


@end
