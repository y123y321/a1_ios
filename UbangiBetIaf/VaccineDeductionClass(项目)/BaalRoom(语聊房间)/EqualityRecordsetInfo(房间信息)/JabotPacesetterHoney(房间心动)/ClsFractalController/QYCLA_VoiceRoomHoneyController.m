
#import "QYCLA_VoiceRoomHoneyController.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_VoiceRoomHoneyCell.h"
#import "QYCLA_VoiceRoomHoneyModel.h"
#import "QYCLA_VoiceRoomCardView.h"

@interface QYCLA_VoiceRoomHoneyController ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UIView *qyParm_footerView;
@property (nonatomic, weak) YYLabel *label;
@end

@implementation QYCLA_VoiceRoomHoneyController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"麦位收益";
    self.view.backgroundColor = kColor(0xffffff);

    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    
    [self qyFunc_addRouter];
}


- (void)qyFunc_addRouter {
    kWeakObj(self);
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomHoneyViewUserRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        NSDictionary *info = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [info valueForKey:@"user_id"];



        
        QYCLA_VoiceRoomCardView *cardView = [[QYCLA_VoiceRoomCardView alloc] initWithFrame:self.view.bounds];
        [cardView qyFunc_setViewDataWithModel:self.qyParm_baseModel data:info];
        [self.view addSubview:cardView];
        
    }];
    
}

- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    self.qyParm_associatedScollView = tableView;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.bounces = YES;
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorColor = kLineColor;
    tableView.rowHeight = kScaleWidth(75);
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.mas_equalTo(kNavigationBarHeight);
    }];
    UIView *qyParm_footerView = [[UIView alloc] init];
    tableView.tableFooterView = qyParm_footerView;
    self.qyParm_footerView = qyParm_footerView;
    
    YYLabel *label = [[YYLabel alloc] init];
    [qyParm_footerView addSubview:label];
    self.label = label;
    
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"注：\n1.开启甜心值后开始累计在麦位礼物收益（1%@=1甜心值）\n2.关闭甜心值或手动清空甜心值时，对应累计收益重置为0",kCoinName]];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(12);
    string.yy_lineSpacing = kScaleWidth(5);
    
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(343, 9999) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:string];
    
    label.textLayout = layout;
    
    
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        [self qyFunc_getData];
    }];
    
    
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



   
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/seatHeartValueStat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSString *reset_flg = [data valueForKey:kHMD("reset_flg")];

        NSString *reset_notice_content = [data valueForKey:kHMD("reset_notice_content")];

        
    
        if ([reset_flg isEqualToString:@"Y"]) {

            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:reset_notice_content leftTitle:@"关闭" rightRititle:@"我知道了" rightAction:^{
            }];
        }
        
        
        NSArray *list = [data valueForKey:@"list"];



        
       [self.dataSourceArray removeAllObjects];
        
     
        for (NSDictionary *dic in list) {
            
            QYCLA_VoiceRoomHoneyModel *model = [QYCLA_VoiceRoomHoneyModel qyFunc_modelWithJson:dic];
            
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
    
    QYCLA_VoiceRoomHoneyCell *cell = [QYCLA_VoiceRoomHoneyCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_VoiceRoomHoneyModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return 0.01;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 0.01;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
  
    
    
    CGFloat labelX = kScaleWidth(16);
    CGFloat labelY = kScaleWidth(19);
    CGFloat labelW = self.label.textLayout.textBoundingSize.width;
    CGFloat labelH = self.label.textLayout.textBoundingSize.height;
    self.label.frame = CGRectMake(labelX, labelY, labelW, labelH);
    
    CGFloat footerViewX = 0;
    CGFloat footerViewY = 0;
    CGFloat footerViewW = self.view.width - footerViewX * 2;
    CGFloat footerViewH = self.label.bottom + kScaleWidth(19) + kSafeAreaBottomHeight;
    self.qyParm_footerView.frame = CGRectMake(footerViewX, footerViewY, footerViewW, footerViewH);
   
    self.tableView.tableFooterView = self.qyParm_footerView;
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
}

@end
