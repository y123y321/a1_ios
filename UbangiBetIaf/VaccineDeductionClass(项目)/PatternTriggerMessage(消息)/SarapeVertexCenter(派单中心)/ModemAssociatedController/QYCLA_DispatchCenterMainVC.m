
#import "QYCLA_DispatchCenterMainVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWDispatchCenterMainCell.h"
#import "QYCLA_DispathcCenterModel.h"
#import "QYCLA_YZESkillSharingUserDetailController.h"
#import "QYCLA_DispatchCenterSettingVC.h"
#import "QYCLA_VoiceRoomTool.h"


#import "QYCLA_BeckoningVM.h"


@interface QYCLA_DispatchCenterMainVC ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UITableView *tableView;

@property (nonatomic, weak) UILabel *qyParm_msgLabel;


@property(nonatomic, copy) NSString *last_log_id;
@property (assign, nonatomic) NSInteger qyParm_msgCount;

@property (nonatomic, strong) YYTimer *yy_timer;
@end

static NSString * const qyParm_MCODispatchCenterMainCellID = @"QYCLA_WQWDispatchCenterMainCell";

@implementation QYCLA_DispatchCenterMainVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"派单中心";
    self.last_log_id = @"0";

    self.qyParm_msgCount = 0;
    [self qyFunc_setUpView];
    [self Refresh];
    [self qyFunc_getData];
    self.gk_navRightBarButtonItem =  [[UIBarButtonItem alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("dispatchCenter_setting_right")] style:UIBarButtonItemStyleDone target:self action:@selector(push)];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(orderDemandMsg:) name:qyParm_MCOOrderDemandMsgNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didReceiveNormalMessage:) name:qyParm_MCOPrivateChatSendByOtherSuccessNotification object:nil];
    
    kAdd_Observer(@"kmatch_technician_voice_calls", self, newMatchCallsNotif:, nil);

}

- (void)newMatchCallsNotif:(NSNotification *)infoCenter {
    NSDictionary *d = infoCenter.userInfo;
//    QYCLA_XdlmCardOrderModel *model = [QYCLA_XdlmCardOrderModel yy_modelWithDictionary:data];
//    self.xdlmModel = model;
    QYCLA_DispathcCenterModel *model = [QYCLA_DispathcCenterModel yy_modelWithDictionary:d];
    model.order_category = @"heartbeat_order";
    model.countdown = 0;
    [self reloadModel:model];
}

- (void)qyFunc_didReceiveNormalMessage:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    if ([[data objectForKey:@"msgType"] isEqualToString: @"order"]) {

        if ([[[data objectForKey:kHMD("toUser")] objectForKey:@"user_id"] isEqualToString: [QYCLA_UserDefaults qyFunc_getUserModel].user_id] && [[[data objectForKey:@"order"] objectForKey:kHMD("order_status")]integerValue]==2) {

            NSDictionary *fromuser = [data objectForKey:@"fromUser"];

            [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:[fromuser objectForKey:@"user_id"]];

            
            [self qyFunc_getData];
        }
    }
}

- (void)push {
    QYCLA_DispatchCenterSettingVC *vc = [QYCLA_DispatchCenterSettingVC new];
    [self.navigationController pushViewController:vc animated:true];
}

- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.dataSource = self;
    tableView.delegate = self;
    self.qyParm_associatedScollView = tableView;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.backgroundColor = kBackgroundColor;
    [tableView registerClass:[QYCLA_WQWDispatchCenterMainCell class] forCellReuseIdentifier:qyParm_MCODispatchCenterMainCellID];
    self.view.backgroundColor = kBackgroundColor;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    [self hn_showEmptyStatusWithNetworkStatus:YES];
    tableView.whc_TopSpace(kNavigationBarHeight).whc_RightSpace(0).whc_LeftSpace(0).whc_BottomSpace(0);
}

- (void)startTime {
    if (self.dataSourceArray.count > 0) {
        [self qyFunc_addTimer];
    }
}

- (void)qyFunc_getData {
    NSDictionary *pamameters = @{@"last_log_id" : self.last_log_id.isNotBlank?self.last_log_id:@"0", @"pageSize" : @"20",@"heartbeat_signal" : @"Y"};

    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/releaseOrderCenter") pamameters:pamameters qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *data = [responseObject valueForKey:@"d"];


        NSArray *list = [data valueForKey:@"list"];



        if ([weakSelf.last_log_id isEqualToString:@"0"]) {

            [weakSelf.dataSourceArray removeAllObjects];
            
            weakSelf.qyParm_msgCount = 0;
            [weakSelf setupHeaderView];
        }
        [weakSelf.dataSourceArray addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_DispathcCenterModel class] json:[list yy_modelToJSONString]]];
        
        
        if (list.count <= 20) {
            weakSelf.tableView.mj_footer.hidden = true;
        }else{
            weakSelf.tableView.mj_footer.hidden = false;
        }

        [weakSelf.tableView reloadData];
        [weakSelf startTime];
        [weakSelf hn_showEmptyStatusWithNetworkStatus:YES];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [weakSelf hn_showEmptyStatusWithNetworkStatus:NO];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf hn_showEmptyStatusWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
    } showLoading:NO];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return [QYCLA_WQWDispatchCenterMainCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_WQWDispatchCenterMainCell *cell = [tableView dequeueReusableCellWithIdentifier:qyParm_MCODispatchCenterMainCellID];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    QYCLA_DispathcCenterModel *model = self.dataSourceArray[indexPath.row];
    [cell setDataModel:model];
    MJWeakSelf
    [cell setClickQiangdan:^(NSString * _Nonnull order_id) {
        [weakSelf touchQiangdan:order_id model:model index:indexPath];
    }];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_DispathcCenterModel *model = self.dataSourceArray[indexPath.row];
    if (model.room_id.isNotBlank) {
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel *qyParm_baseModel) {
        }];
    }else{
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:model.user_id];
    }
}

- (void)touchQiangdan:(NSString *)order_id model:(QYCLA_DispathcCenterModel *)model index:(NSIndexPath *)indexPath{
    if ([model.order_category isEqualToString:@"heartbeat_order"]) {
        QYCLA_XdlmCardOrderModel *model2 = [QYCLA_XdlmCardOrderModel yy_modelWithJSON:[model yy_modelToJSONString]];
        MJWeakSelf
        [QYCLA_BeckoningVM qyFunc_xdlmAcceptOrderWithOrder:model2 qySucHandler:^(id  _Nonnull responseObject) {
            [weakSelf.navigationController popViewControllerAnimated:false];
        } otherCodeHandler:^(id  _Nonnull responseObject) {
            model.countdown = 0;
            model.status = @"已失效";
            model.accept_status = kHMD("unacceptable");
            [weakSelf.tableView reloadData];
        }];
        return;;
    }

    model.accept_status = kHMD("accepted");

    MJWeakSelf
    [[RequestManager
      shareInstance]qyFunc_requestWithPath:kHMD("technician/order/acceptReleaseOrder") pamameters:@{kHMD("release_order_id"):order_id} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dat =  responseObject[@"d"];

        if ([dat objectForKey:kHMD("status")]) {
            model.status = [dat objectForKey:kHMD("status")];
        }
        if ([dat objectForKey:kHMD("countdown")]) {
            model.countdown = [dat integerValueForKey:kHMD("countdown") default:0];
        }
        [weakSelf.tableView reloadData];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        model.status = @"已失效";
        model.accept_status = kHMD("unacceptable");
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true ];

}


- (void)orderDemandMsg:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    QYCLA_DispathcCenterModel *model = [QYCLA_DispathcCenterModel yy_modelWithDictionary:data];
    [self reloadModel:model];
}

- (void)reloadModel:(QYCLA_DispathcCenterModel *) model {
    [self.tableView scrollToTop];

    
    NSMutableArray *arr = [NSMutableArray arrayWithArray:self.dataSourceArray];
    [arr insertObject:model atIndex:0];
    [self.dataSourceArray removeAllObjects];
    [self.tableView reloadData];

    self.dataSourceArray = arr;
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [weakSelf.tableView reloadData];
    });
}

- (void)setupHeaderView {
    if (self.qyParm_msgCount == 0) {
        self.tableView.tableHeaderView = [UIView new];
        self.qyParm_msgLabel = nil;
        return;
    }
    if (self.qyParm_msgLabel != nil) {
        [self.qyParm_msgLabel setAttributedText:[self returnAttr:@(self.qyParm_msgCount).stringValue]];
        return;
    }
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(45 + 12 + 6))];
    [view setBackgroundColor:kBackgroundColor];
    UIView *body = [UIView new];
    [body setBackgroundColor:[UIColor whiteColor]];
    [view addSubview:body];

    UILabel *lab = [UILabel new];
    [lab setFont:kGlobelRegularFont(12)];
    [lab setTextAlignment:NSTextAlignmentCenter];
    [body addSubview:lab];
    [lab whc_AutoSize:0 top:0 right:0 bottom:0];
    self.qyParm_msgLabel = lab;
    body.whc_LeftSpace(kScaleWidth(5)).whc_RightSpace(kScaleWidth(5)).whc_TopSpace(kScaleWidth(12)).whc_Height(kScaleWidth(45));
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [body qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    });
    [self.qyParm_msgLabel setAttributedText:[self returnAttr:@(self.qyParm_msgCount).stringValue]];
    self.tableView.tableHeaderView = view;
    [view addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(headClick)]];
}
- (NSAttributedString *)returnAttr :(NSString *)count{
    NSMutableAttributedString *qyParm_str = [[NSMutableAttributedString alloc]initWithString:[NSString stringWithFormat:@"有 %@ 条新的派单消息",count]];
    NSRange rg = NSMakeRange(1,count.length + 2);
    [qyParm_str setYy_color:kTitleColor222];
    [qyParm_str setYy_font:kGlobelRegularFont(12)];
    [qyParm_str yy_setColor:kRedColor range:rg];
    [qyParm_str yy_setFont:kGlobelMediumFont(14) range:rg];
    return qyParm_str;
}

- (void)headClick {
    [self.tableView.mj_header beginRefreshing];
}

- (void)Refresh{
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.last_log_id = @"0";

        [self qyFunc_getData];
    }];

    self.tableView.mj_footer = [MJRefreshBackNormalFooter footerWithRefreshingBlock:^{
         kStrongObj(self);
        QYCLA_DispathcCenterModel *model = self.dataSourceArray.lastObject;
        self.last_log_id = model.order_center_id;
        [self qyFunc_getData];
    }];
    
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
}


- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeOrderNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(100) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}

- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    [self qyFunc_removeTimer];
    if (self.qyParm_backHandler) {
        self.qyParm_backHandler();
    }
}
- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [self startTime];
}
- (void)refreshTab {
    NSArray *visiblePaths = [self.tableView indexPathsForVisibleRows];
    for (NSIndexPath *indexPath in visiblePaths){
        QYCLA_DispathcCenterModel *model = self.dataSourceArray[indexPath.row];
        
        if (model.room_id.isNotBlank || [model.order_category isEqualToString:@"heartbeat_order"]) {
            continue;;
        }
        NSTimeInterval date1 = [[NSDate date] timeIntervalSince1970];
        
        if (model.countdown > 0) {
            QYCLA_WQWDispatchCenterMainCell *cell = [self.tableView cellForRowAtIndexPath:indexPath];
            if (model.countdown > date1) {
                NSString *str = [@(model.countdown - date1).stringValue qyFunc_returnDateFromTimeStampByDateFormat:kHMD("mm:ss")];

                if ([model.accept_status isEqualToString:kHMD("accepted")]) {

                    [cell setQyParm_timeString:[NSString stringWithFormat:@"%@ %@",model.status,str]];
                }else{
                    [cell setQyParm_timeString:kstrForMat(@"倒计时 ", str)];
                }
            }else{
                model.status = @"已过期";
                model.accept_status = kHMD("unacceptable");

                [cell setQyParm_timeString:model.status];
            }
        }




    }
}

- (void)qyFunc_addTimer {
    if (!self.yy_timer) {
        self.yy_timer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(refreshTab) repeats:YES];
    }
}


- (void)qyFunc_removeTimer {
    [self.yy_timer timeInterval];
    self.yy_timer = nil;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView{
}



- (void)dealloc{
    [[NSNotificationCenter defaultCenter]removeObserver:self];
}



@end
