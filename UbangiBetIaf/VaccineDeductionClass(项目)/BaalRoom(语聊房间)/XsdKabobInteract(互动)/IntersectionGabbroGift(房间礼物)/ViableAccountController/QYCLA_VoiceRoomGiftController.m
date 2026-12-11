
#import "QYCLA_VoiceRoomGiftController.h"
#import "QYCLA_VoiceRoomGiftCell.h"
#import "QYCLA_LiveRoomGiftCell.h"
#import "QYCLA_VoiceRoomGiftModel.h"
@interface QYCLA_VoiceRoomGiftController ()<UITableViewDataSource>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@end

@implementation QYCLA_VoiceRoomGiftController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitle = @"房间礼物";
    
    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        [self qyFunc_getData];
    }];
}


- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] init];
    self.qyParm_associatedScollView = tableView;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.bounces = YES;
    tableView.dataSource = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorStyle = UITableViewScrollPositionNone;
    tableView.rowHeight = kScaleWidth(90);
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
    }];
}



- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.room_id;;



    parameters[@"page"] = @(1);


    parameters[kHMD("pagesize")] = @(100);



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/giftList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        [self.dataSourceArray removeAllObjects];
        
        for (NSDictionary *dic in list) {
            
            QYCLA_VoiceRoomGiftModel *model = [QYCLA_VoiceRoomGiftModel qyFunc_modelWithJson:dic];
            
            [self.dataSourceArray addObject:model];
            
        }

         [self.tableView reloadData];
         [self qyFunc_showDefaultPageWithNetworkStatus:YES];
     } qyFiaHandler:^(NSError * _Nonnull error) {
         [self qyFunc_showDefaultPageWithNetworkStatus:NO];
     } qyParm_endRefresh:^{
         [self.tableView.mj_header endRefreshing];
     } showLoading:NO];
    
}


- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(100) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
       
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}



- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_VoiceRoomGiftModel *model = self.dataSourceArray[indexPath.row];
    if (self.qyParm_isMyLife) {
        QYCLA_LiveRoomGiftCell *cell = [QYCLA_LiveRoomGiftCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithModel:model];
        return cell;

    }else{
        QYCLA_VoiceRoomGiftCell *cell = [QYCLA_VoiceRoomGiftCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithModel:model];
        return cell;
    }
}



- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


@end
