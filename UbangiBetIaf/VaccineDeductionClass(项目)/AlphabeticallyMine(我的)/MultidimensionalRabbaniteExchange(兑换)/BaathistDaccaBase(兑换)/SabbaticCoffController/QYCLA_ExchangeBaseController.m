
#import "QYCLA_ExchangeBaseController.h"
#import "QYCLA_ExchangeBaseHeaderView.h"
#import "QYCLA_ExchangeBaseCell.h"
#import "QYCLA_ExchangeBaseModel.h"
#import "QYCLA_ExchangeRecordController.h"
#import "QYCLA_MyEarningSectionView.h"


@interface QYCLA_ExchangeBaseController ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, weak) QYCLA_ExchangeBaseHeaderView *qyParm_headerView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UIButton *qyParm_protocolButton;

@property (nonatomic, assign) CGFloat qyParm_exchangeBtnWidth;

@end

@implementation QYCLA_ExchangeBaseController


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);

    self.gk_navBackgroundColor = [UIColor clearColor];
    UIBarButtonItem *recordItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_exchangeRecord) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"兑换记录"];
    self.gk_navRightBarButtonItem = recordItem;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}



- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] init];
    self.qyParm_associatedScollView = tableView;
    tableView.bounces =  NO;
    tableView.backgroundColor = kColor(0xffffff);
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.rowHeight = kScaleWidth(51);
    [self.view addSubview:tableView];
    self.tableView = tableView;
        
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.bottom.right.equalTo(self.view);
    }];

    
    QYCLA_ExchangeBaseHeaderView *qyParm_headerView = [[QYCLA_ExchangeBaseHeaderView alloc] init];
    qyParm_headerView.frame = CGRectMake(0, 0, self.view.width,  kScaleWidth(94));
    tableView.tableHeaderView = qyParm_headerView;
    self.qyParm_headerView = qyParm_headerView;
    

    switch (self.qyParm_exchangeType) {
        case YZEExchangeGift:
        case YZEExchangeDotToTechnician:
            [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:[QYCLA_UserDefaults qyFunc_getUserModel].user_dot];
            break;
        case YZEExchangeShare:
            [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:[QYCLA_UserDefaults qyFunc_getUserModel].user_cash];
        break;
        case YZEExchangeTechnician:
            [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:[QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin];
            break;
        case YZEExchangeCoinToTechnician:
            [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
        break;
        default:
            break;
    }
    switch (self.qyParm_exchangeType) {
        case YZEExchangeGift:
        case YZEExchangeShare:
        case YZEExchangeTechnician:
            self.gk_navTitle = [NSString stringWithFormat:@"兑换%@", kCoinName];
            break;
        case YZEExchangeDotToTechnician:
        case YZEExchangeCoinToTechnician:
            self.gk_navTitle = [NSString stringWithFormat:@"兑换%@", kCoinNameTechnician];
            break;
        default:
            break;
    }
    switch (self.qyParm_exchangeType) {
        case YZEExchangeGift:
        case YZEExchangeShare:
        case YZEExchangeDotToTechnician:
            [self.qyParm_headerView setPriceUnit:kDotName];
            break;
        case YZEExchangeTechnician:
            [self.qyParm_headerView setPriceUnit:kCoinNameTechnician];
            break;
        case YZEExchangeCoinToTechnician:
            [self.qyParm_headerView setPriceUnit:kCoinName];
            break;
        default:
            break;
    }
    
    self.qyParm_protocolButton.frame = CGRectMake(0, 0, self.view.width,  kScaleWidth(30));
    self.tableView.tableFooterView = self.qyParm_protocolButton;
}

- (void)qyFunc_dot {
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[qyParm_MCODotPtotocol qyFunc_returnWebUrl]];

}


- (void)qyFunc_getData {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @"1";




    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    switch (self.qyParm_exchangeType) {
        case YZEExchangeGift:
            parameters[@"category"] = kHMD("dot");



            break;
        case YZEExchangeShare:
            parameters[@"category"] = kHMD("cash");



        break;
        case YZEExchangeTechnician:
            parameters[@"category"] = kHMD("technician");



            break;
        case YZEExchangeCoinToTechnician:
            parameters[@"category"] = kHMD("coin_to_technician");



        break;
        case YZEExchangeDotToTechnician:
            parameters[@"category"] = kHMD("dot_to_technician");



        break;
        default:
            break;
    }

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/exchange/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *list = [data valueForKey:@"list"];



        
        [self.dataSourceArray removeAllObjects];
        
        for (NSDictionary *dic in list) {
            
            QYCLA_ExchangeBaseModel *model = [QYCLA_ExchangeBaseModel qyFunc_modelWithJson:dic];
            
            [self.dataSourceArray addObject:model];
            
        }
        CGFloat width = 0;
        NSString *priceUnit2 = kDotName;
        if (self.dataSourceArray.count > 0) {
            QYCLA_ExchangeBaseModel *model = self.dataSourceArray[0];
            if ([model.category isEqualToString:kHMD("technician")]){


                priceUnit2 = kCoinNameTechnician;
            }else if ([model.category isEqualToString:kHMD("coin_to_technician")]){

                priceUnit2 = kCoinName;
            }
        }
        for (QYCLA_ExchangeBaseModel *model in self.dataSourceArray) {
            NSString *qyParm_str = [NSString stringWithFormat:@"  %@ %@  ", model.consume,priceUnit2];
            CGSize qyParm_titleSize = [qyParm_str qyFunc_sizeWithFont:kGlobelRegularFont(13)];
            if (qyParm_titleSize.width > width) {
                width = qyParm_titleSize.width;
            }
        }
        self.qyParm_exchangeBtnWidth = width;
        
        [self.tableView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    }];
    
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
    
    QYCLA_ExchangeBaseCell *cell = [QYCLA_ExchangeBaseCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_ExchangeBaseModel *model = self.dataSourceArray[indexPath.row];
    
    cell.qyParm_btnWidth = self.qyParm_exchangeBtnWidth;
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}


- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return kScaleWidth(44);
    
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
    QYCLA_MyEarningSectionView *sectionView = [[QYCLA_MyEarningSectionView alloc] init];
    sectionView.lineColor = kThemeColor;
    
    switch (self.qyParm_exchangeType) {
        case YZEExchangeGift:
        case YZEExchangeShare:
        case YZEExchangeTechnician:
            sectionView.titleLabel.text = [NSString stringWithFormat:@"%@兑换", kCoinName];
            break;
        case YZEExchangeDotToTechnician:
        case YZEExchangeCoinToTechnician:
            sectionView.titleLabel.text = [NSString stringWithFormat:@"%@兑换", kCoinNameTechnician];
            break;
        default:
            break;
    }
    return sectionView;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_ExchangeBaseModel *model = self.dataSourceArray[indexPath.row];
    
    
    NSString *user_balance = @"";




    switch (self.qyParm_exchangeType) {
        case YZEExchangeGift:
        case YZEExchangeDotToTechnician:
            user_balance = [QYCLA_UserDefaults qyFunc_getUserModel].user_dot;
            break;
        case YZEExchangeShare:
            user_balance = [QYCLA_UserDefaults qyFunc_getUserModel].user_cash;
        break;
        case YZEExchangeTechnician:
            user_balance = [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin;
            break;
        case YZEExchangeCoinToTechnician:
            user_balance = [QYCLA_UserDefaults qyFunc_getUserModel].user_coin;
        break;
        default:
            break;
    }
    if ([user_balance floatValue] < [model.consume floatValue]) {
        [Toast showTipsViewWithString:@"余额不足,不能兑换"];
        return;
    }
    NSString *priceUnit = @"";




    if ([model.category isEqualToString:kHMD("dot")] || [model.category isEqualToString:kHMD("cash")]) {

        priceUnit = kCoinName;
    }else if ([model.category isEqualToString:kHMD("technician")]){


        priceUnit = kCoinName;
    }else if ([model.category isEqualToString:kHMD("coin_to_technician")]){

        priceUnit = kCoinNameTechnician;
    }else if ([model.category isEqualToString:kHMD("dot_to_technician")]){

        priceUnit = kCoinNameTechnician;
    }
    
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:[NSString stringWithFormat:@"是否确定兑换%@%@",model.coin,priceUnit] leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("combo_id")] = model.combo_id;

        
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/exchange/add") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

            
            NSDictionary *data = [responseObject valueForKey:@"d"];




            
            NSString *user_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_coin"]];
            NSString *user_dot = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_dot"]];
            NSString *user_cash = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_cash"]];
            NSString *user_technician_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_technician_coin"]];
            
            QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
            qyParm_userModel.user_dot = user_dot;
            qyParm_userModel.user_coin = user_coin;
            qyParm_userModel.user_cash = user_cash;
            qyParm_userModel.user_technician_coin = user_technician_coin;
            [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
            
            NSString *balanceStr = @"";




            switch (self.qyParm_exchangeType) {
                case YZEExchangeGift:
                case YZEExchangeDotToTechnician:
                    balanceStr = [QYCLA_UserDefaults qyFunc_getUserModel].user_dot;
                    break;
                case YZEExchangeShare:
                    balanceStr = [QYCLA_UserDefaults qyFunc_getUserModel].user_cash;
                break;
                case YZEExchangeTechnician:
                    balanceStr = [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin;
                    break;
                case YZEExchangeCoinToTechnician:
                    balanceStr = [QYCLA_UserDefaults qyFunc_getUserModel].user_coin;
                break;
                default:
                    break;
            }
            [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:balanceStr];

            
            if (self.qyParm_updateHandler) {
                self.qyParm_updateHandler();
            }
            [Toast showTipsViewWithString:@"兑换成功!"];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
            
        } showLoading:YES];

    }];

    
}

- (void)qyFunc_exchangeRecord {
    
    QYCLA_ExchangeRecordController *record = [[QYCLA_ExchangeRecordController alloc] init];
    switch (self.qyParm_exchangeType) {
        case YZEExchangeGift:
            record.category  = kHMD("dot");

            break;
        case YZEExchangeShare:
            record.category = kHMD("cash");

        break;
        case YZEExchangeTechnician:
            record.category = kHMD("technician");


            break;
        case YZEExchangeCoinToTechnician:
            record.category = kHMD("coin_to_technician");

        break;
        case YZEExchangeDotToTechnician:
            record.category = kHMD("dot_to_technician");

        break;
        default:
            break;
    }
    
    [self.navigationController pushViewController:record animated:YES];
    
}



- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


@end
