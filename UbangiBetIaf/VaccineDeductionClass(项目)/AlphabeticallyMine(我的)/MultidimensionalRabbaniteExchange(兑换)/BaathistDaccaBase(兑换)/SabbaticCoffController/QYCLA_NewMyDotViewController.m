//
//  QYCLA_NewMyDotViewController.m
//  QYPUCT
//
//  Created by mac on 2023/10/15.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_NewMyDotViewController.h"
#import "QYCLA_NewMyDotExchangeView.h"
#import "QYCLA_NewMyDotCollectionCell.h"
#import "QYCLA_ExchangeRecordController.h"
#import "QYCLA_MyEarningVC.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_NewMyDotInputView.h"
#import "ShowMoneyViewController.h"


@interface QYCLA_NewMyDotViewController ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) QYCLA_NewMyDotExchangeView *qyParm_headerView;
@property (nonatomic, weak) QYCLA_NewMyDotInputView *inputView;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_exchangeButton;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property (nonatomic, strong)QYCLA_ExchangeBaseModel *custom_exchange_combo;

@property (nonatomic, strong)QYCLA_ExchangeBaseModel *selectedModel;

@property (nonatomic, copy)NSString *inputStr;

@end

@implementation QYCLA_NewMyDotViewController


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xF4F5FA);
  

    [self qyFunc_setNavigationBar];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}


- (void)qyFunc_setNavigationBar {
    
    self.gk_navTitle = kstrForMat(@"我的", kDotName);
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    
    UIBarButtonItem *recordItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_toMyEarn) titleColor:kColor(0xffffff) titleFont:kGlobelRegularFont(13) title:@"明细"];
    self.gk_navRightBarButtonItem = recordItem;
}

- (void)qyFunc_setUpView {
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = kWidth;
    CGFloat qyParm_headerViewH = kScaleWidth(232.5 + 54);
    QYCLA_NewMyDotExchangeView *qyParm_headerView = [[QYCLA_NewMyDotExchangeView alloc] initWithFrame:CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH)];
    qyParm_headerView.isGetCoin = false;
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:[QYCLA_UserDefaults qyFunc_getUserModel].user_dot];
    kWeakSelf
    self.qyParm_headerView.qyParm_toRecordHandler = ^{
        [weakSelf qyFunc_exchangeRecord];
    };
    
    self.qyParm_headerView.qyParm_pushHandler = ^(NSString * _Nonnull earning) {
        ShowMoneyViewController *vc = [[ShowMoneyViewController alloc] initWithNibName:@"ShowMoneyViewController" bundle:nil];
        vc.earning = earning;
        [weakSelf.navigationController pushViewController:vc animated:YES];
    };
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(105)- 0.001, kScaleWidth(70));
    layout.minimumLineSpacing = kScaleWidth(10);
    layout.minimumInteritemSpacing = kScaleWidth(14);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0, qyParm_headerViewH, kWidth, kScaleWidth(260)) collectionViewLayout:layout];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.contentInset = UIEdgeInsetsMake(kScaleWidth(10), kScaleWidth(15), kScaleWidth(10), kScaleWidth(15));
    collectionView.delegate = self;
    collectionView.dataSource = self;
    
    [collectionView registerClass:[QYCLA_NewMyDotCollectionCell class] forCellWithReuseIdentifier:kHMD("QYCLA_NewMyDotCollectionCell")];

    [self.view addSubview:collectionView];
    self.collectionView = collectionView;
    
    QYCLA_NewMyDotInputView *inputView = [[QYCLA_NewMyDotInputView alloc] initWithFrame:CGRectMake(0, qyParm_headerViewH + kScaleWidth(260), kWidth, kScaleWidth(89))];
    inputView.qyParm_endEditHandler = ^(NSString * _Nonnull inputStr) {
        weakSelf.inputStr = inputStr;
        if(!weakSelf.selectedModel && [inputStr integerValue] >= 10){
            [weakSelf updataBottomBtnTitle:inputStr];
        }else{
            [weakSelf updataBottomBtnTitle:@"0"];
        }
    };
    [self.view addSubview:inputView];
    self.inputView = inputView;
    
    QYCLA_GradientButton *qyParm_exchangeButton = [[QYCLA_GradientButton alloc] init];
    qyParm_exchangeButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_exchangeButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_exchangeButton addTarget:self action:@selector(exchangeClick) forControlEvents:UIControlEventTouchUpInside];
    qyParm_exchangeButton.layer.masksToBounds = true;
    qyParm_exchangeButton.layer.cornerRadius = kScaleWidth(25);
    [qyParm_exchangeButton setTitle:@"兑换" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    qyParm_exchangeButton.titleLabel.font = kGlobelRegularFont(16);
    [self.view addSubview:qyParm_exchangeButton];
    
    self.qyParm_exchangeButton = qyParm_exchangeButton;
    
    [qyParm_exchangeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.view).offset(-kSafeAreaBottomHeight);
        make.centerX.equalTo(self.view);
        make.width.mas_equalTo(kScaleWidth(315));
        make.height.mas_equalTo(kScaleWidth(50));
    }];
}


- (void)qyFunc_getData {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @"1";


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);

    
    parameters[@"category"] = kHMD("dot");
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/exchange/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *list = [data valueForKey:@"list"];


        self.custom_exchange_combo = [QYCLA_ExchangeBaseModel qyFunc_modelWithJson:data[@"custom_exchange_combo"]];
        
        [self.dataSourceArray removeAllObjects];
        
        for (NSDictionary *dic in list) {
            
            QYCLA_ExchangeBaseModel *model = [QYCLA_ExchangeBaseModel qyFunc_modelWithJson:dic];
            
            [self.dataSourceArray addObject:model];
            
        }
//        CGFloat width = 0;
//        NSString *priceUnit2 = kDotName;
//        if (self.dataSourceArray.count > 0) {
//            QYCLA_ExchangeBaseModel *model = self.dataSourceArray[0];
//            if ([model.category isEqualToString:kHMD("technician")]){
//
//
//                priceUnit2 = kCoinNameTechnician;
//            }else if ([model.category isEqualToString:kHMD("coin_to_technician")]){
//
//                priceUnit2 = kCoinName;
//            }
//        }
//        for (QYCLA_ExchangeBaseModel *model in self.dataSourceArray) {
//            NSString *qyParm_str = [NSString stringWithFormat:@"  %@ %@  ", model.consume,priceUnit2];
//            CGSize qyParm_titleSize = [qyParm_str qyFunc_sizeWithFont:kGlobelRegularFont(13)];
//            if (qyParm_titleSize.width > width) {
//                width = qyParm_titleSize.width;
//            }
//        }
//        self.qyParm_exchangeBtnWidth = width;
        
        [self.collectionView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
                
        [self.inputView setPlaceholder:[NSString stringWithFormat:@"%@%@兑换%@%@",self.custom_exchange_combo.consume,kDotName,self.custom_exchange_combo.coin,kCoinName]];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    }];
    
}


- (void)updataBottomBtnTitle:(NSString *)count{
    
    if([count integerValue] >= 10){
        [self.qyParm_exchangeButton setTitle:[NSString stringWithFormat:@"兑换%@%@",count,kDotName] forState:UIControlStateNormal];
    }else{
        [self.qyParm_exchangeButton setTitle:@"兑换" forState:UIControlStateNormal];
    }
}


- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(260 + kStatusBarHeight) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
      
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}

- (void)exchangeClick{
    
    
    NSString *dotCount = @"";//金币
    NSString *coinCount = @"";//钻石
    NSInteger number = 0;//自定义兑换金币数
    if(!self.selectedModel){
        
        if([_inputStr integerValue] <= 0){
            [Toast showTipsViewWithString:kstrForMat(@"请选择兑换", kDotName)];
            return;
        }else if([_inputStr integerValue] < 10){
            [Toast showTipsViewWithString:kstrForMat(@"最少需兑换10", kDotName)];
            return;
        }
        dotCount = _inputStr;
        number = [_inputStr integerValue];
        
        
        NSInteger rate = ([self.custom_exchange_combo.coin integerValue]) / ([self.custom_exchange_combo.consume integerValue]);
        coinCount = [NSString stringWithFormat:@"%ld",[_inputStr integerValue] * rate];
    }else{
        dotCount = self.selectedModel.consume;
        coinCount = self.selectedModel.coin;
    }
    
    NSString *user_balance = [QYCLA_UserDefaults qyFunc_getUserModel].user_dot;
    
    if ([user_balance floatValue] < [dotCount floatValue]) {
        [Toast showTipsViewWithString:@"余额不足,不能兑换"];
        return;
    }
    
    
    NSString *priceUnit = kCoinName;
    
    
    MJWeakSelf;
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:[NSString stringWithFormat:@"是否确定兑换%@%@",coinCount,priceUnit] leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        
        if(number >= 10){
            parameters[kHMD("combo_id")] = weakSelf.custom_exchange_combo.combo_id;
            parameters[kHMD("number")] = @(number);
        }else{
            parameters[kHMD("combo_id")] = weakSelf.selectedModel.combo_id;
        }
        
        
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
            
            NSString *balanceStr = [QYCLA_UserDefaults qyFunc_getUserModel].user_dot;
            [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:balanceStr];
            
            
            if (self.qyParm_updateHandler) {
                self.qyParm_updateHandler();
            }
            [Toast showTipsViewWithString:@"兑换成功!"];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
            
        } showLoading:YES];
        
    }];
    
}

//- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
//    return self.dataSourceArray.count;
//}
//
//
//- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
//
//    QYCLA_ExchangeBaseCell *cell = [QYCLA_ExchangeBaseCell qyFunc_cellWithTableView:tableView];
//
//    QYCLA_ExchangeBaseModel *model = self.dataSourceArray[indexPath.row];
//
//    cell.qyParm_btnWidth = self.qyParm_exchangeBtnWidth;
//    [cell qyFunc_setCellDataWithModel:model];
//
//    return cell;
//}
//
//
//- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
//
//
//    return kScaleWidth(44);
//
//}
//
//
//
//- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
//
//    QYCLA_ExchangeBaseModel *model = self.dataSourceArray[indexPath.row];
//
//
//    NSString *user_balance = @"";
//
//
//
//
//    switch (self.qyParm_exchangeType) {
//        case YZEExchangeGift:
//        case YZEExchangeDotToTechnician:
//            user_balance = [QYCLA_UserDefaults qyFunc_getUserModel].user_dot;
//            break;
//        case YZEExchangeShare:
//            user_balance = [QYCLA_UserDefaults qyFunc_getUserModel].user_cash;
//        break;
//        case YZEExchangeTechnician:
//            user_balance = [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin;
//            break;
//        case YZEExchangeCoinToTechnician:
//            user_balance = [QYCLA_UserDefaults qyFunc_getUserModel].user_coin;
//        break;
//        default:
//            break;
//    }
//    if ([user_balance floatValue] < [model.consume floatValue]) {
//        [Toast showTipsViewWithString:@"余额不足,不能兑换"];
//        return;
//    }
//    NSString *priceUnit = @"";
//
//
//
//
//    if ([model.category isEqualToString:kHMD("dot")] || [model.category isEqualToString:kHMD("cash")]) {
//
//        priceUnit = kCoinName;
//    }else if ([model.category isEqualToString:kHMD("technician")]){
//
//
//        priceUnit = kCoinName;
//    }else if ([model.category isEqualToString:kHMD("coin_to_technician")]){
//
//        priceUnit = kCoinNameTechnician;
//    }else if ([model.category isEqualToString:kHMD("dot_to_technician")]){
//
//        priceUnit = kCoinNameTechnician;
//    }
//
//
//    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:[NSString stringWithFormat:@"是否确定兑换%@%@",model.coin,priceUnit] leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
//        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
//        parameters[kHMD("combo_id")] = model.combo_id;
//
//
//        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/exchange/add") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
//
//
//            NSDictionary *data = [responseObject valueForKey:@"d"];
//
//
//
//
//
//            NSString *user_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_coin"]];
//            NSString *user_dot = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_dot"]];
//            NSString *user_cash = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_cash"]];
//            NSString *user_technician_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_technician_coin"]];
//
//            QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
//            qyParm_userModel.user_dot = user_dot;
//            qyParm_userModel.user_coin = user_coin;
//            qyParm_userModel.user_cash = user_cash;
//            qyParm_userModel.user_technician_coin = user_technician_coin;
//            [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
//
//            NSString *balanceStr = @"";
//
//
//
//
//            switch (self.qyParm_exchangeType) {
//                case YZEExchangeGift:
//                case YZEExchangeDotToTechnician:
//                    balanceStr = [QYCLA_UserDefaults qyFunc_getUserModel].user_dot;
//                    break;
//                case YZEExchangeShare:
//                    balanceStr = [QYCLA_UserDefaults qyFunc_getUserModel].user_cash;
//                break;
//                case YZEExchangeTechnician:
//                    balanceStr = [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin;
//                    break;
//                case YZEExchangeCoinToTechnician:
//                    balanceStr = [QYCLA_UserDefaults qyFunc_getUserModel].user_coin;
//                break;
//                default:
//                    break;
//            }
//            [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:balanceStr];
//
//
//            if (self.qyParm_updateHandler) {
//                self.qyParm_updateHandler();
//            }
//            [Toast showTipsViewWithString:@"兑换成功!"];
//
//        } qyFiaHandler:^(NSError * _Nonnull error) {
//
//
//        } showLoading:YES];
//
//    }];
//
//
//}

- (void)qyFunc_toMyEarn{
    QYCLA_MyEarningVC *myEarn = [[QYCLA_MyEarningVC alloc] init];
    myEarn.isJustShowDetail = YES;
    [self.navigationController pushViewController:myEarn animated:YES];
}

- (void)qyFunc_exchangeRecord {
    
    QYCLA_ExchangeRecordController *record = [[QYCLA_ExchangeRecordController alloc] init];
//    switch (self.qyParm_exchangeType) {
//        case YZEExchangeGift:
//            record.category  = kHMD("dot");
//
//            break;
//        case YZEExchangeShare:
//            record.category = kHMD("cash");
//
//        break;
//        case YZEExchangeTechnician:
//            record.category = kHMD("technician");
//
//
//            break;
//        case YZEExchangeCoinToTechnician:
//            record.category = kHMD("coin_to_technician");
//
//        break;
//        case YZEExchangeDotToTechnician:
//            record.category = kHMD("dot_to_technician");
//
//        break;
//        default:
//            break;
//    }
    record.category  = kHMD("dot");
    [self.navigationController pushViewController:record animated:YES];
    
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_NewMyDotCollectionCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("QYCLA_NewMyDotCollectionCell") forIndexPath:indexPath];

    
    QYCLA_ExchangeBaseModel *model = self.dataSourceArray[indexPath.row];
    cell.model = model;
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    QYCLA_ExchangeBaseModel *model = self.dataSourceArray[indexPath.row];
    
    if(model.isSelected){
        model.isSelected = NO;
        self.selectedModel = nil;
        if([_inputStr integerValue] > 0){
            [self updataBottomBtnTitle:_inputStr];
        }else{
            [self updataBottomBtnTitle:@"0"];
        }
    }else{
        
        if(self.selectedModel){
            self.selectedModel.isSelected = NO;
        }
        
        model.isSelected = YES;
        self.selectedModel = model;
        [self updataBottomBtnTitle:model.consume];
    }
    
    [self.collectionView reloadData];
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
