
#import "QYCLA_UserRoomController.h"

#import "QYCLA_VoiceRoomTool.h"

@interface QYCLA_UserRoomController ()
@property (nonatomic, assign) NSInteger page;

@end

@implementation QYCLA_UserRoomController

- (NSString *)qyFunc_userRoomType {
    return @"";




}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.page = 1;

    self.parameters[kHMD("location")] = [self qyFunc_userRoomType];;

    self.parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    if (self.qyParm_donotNeedFirstRequest != YES) {
        [self qyFunc_getData];
    }
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.rowHeight = CELL_HEIGHT;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.dataSource = self;
    tableView.delegate = self;
    self.qyParm_associatedScollView = tableView;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.backgroundColor = kColor(0xffffff);
    [self.view addSubview:tableView];
    self.tableView = tableView;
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
    
    
    self.parameters[@"page"] = @(self.page);



    [[RequestManager shareInstance] qyFunc_requestWithPath:self.url.isNotBlank?self.url:qyParm_MCOHomeCategory pamameters:self.parameters qySucHandler:^(id  _Nonnull responseObject) {
        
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
            QYCLA_UserRoomLayout *layout = [[QYCLA_UserRoomLayout alloc] init];
            QYCLA_HomeCategoryModel *model = [QYCLA_HomeCategoryModel qyFunc_modelWithJson:dic];
            [layout qyFunc_layoutWithModel:model];
            [self.dataSourceArray addObject:layout];
        }
        [self.tableView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        
        [self qyFunc_endRefresh];
        
    } showLoading:NO];
    
}

- (void)qyFunc_endRefresh {
    
}


- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(200) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_UserRoomCell *cell = [QYCLA_UserRoomCell qyFunc_cellWithTableView:tableView];
    QYCLA_UserRoomLayout *layout = self.dataSourceArray[indexPath.row];
    cell.selectionStyle =  UITableViewCellSelectionStyleNone;

    [cell qyFunc_setCellDataWithLayout:layout];
    
    [cell qyFunc_serarchStr:self.parameters[kHMD("keyword")]];


    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_UserRoomLayout *layout = self.dataSourceArray[indexPath.row];
    
    NSString *room_id = layout.model.room_id;

    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        
    }];
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSMutableDictionary *)parameters {
    
    if (!_parameters) {
        _parameters = [NSMutableDictionary dictionary];
    }
    return _parameters;
}

@end
