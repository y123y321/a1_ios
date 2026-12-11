
#import "QYCLA_MyCoinController.h"
#import "QYCLA_MyCoinModel.h"
#import "TFDiamondPayCell.h"
#import "QYCLA_NewMyDotExchangeView.h"
#import "QYCLA_Loading.h"
#import "QYCLA_CoinRechargeManger.h"
#import "QYCLA_YZEWalletExchangeController.h"
#import "HWPanModal.h"
#import "QYCLA_NavigationController.h"
#import "QYCLA_ExchangeBaseController.h"
#import "WHC_AutoLayout.h"
#import <AlipaySDK/AlipaySDK.h>
#import "WXApi.h"
#import "JYWexinPayModel.h"
#import "QYCLA_MyBillController.h"
#import "QYCLA_WebBaseView.h"
#import "LEEAlert.h"
#import "ShowMoneyViewController.h"
#import <SandPayGate/SandPayGate.h>
#import "TFDiamondPayCollectionViewCell.h"
#import "MyCointHeadView.h"
#import "MyCointFootView.h"
#import "HistoryCollectionViewFlowLayout.h"
#import "QYCLA_NewMyDotViewController.h"

@interface QYCLA_MyCoinController ()<UICollectionViewDataSource, UICollectionViewDelegate,WKNavigationDelegate,WKUIDelegate>

@property (nonatomic, strong) BaseCollectionView *collectionView;

@property (nonatomic, strong) QYCLA_NewMyDotExchangeView *qyParm_headerView;
@property (nonatomic, strong) MyCointFootView *qyParm_footerView;

@property (nonatomic, strong) NSMutableArray *paywayArray;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property(nonatomic, strong) YZEPayWayGoodListModel *goodModel;

@property (nonatomic, strong) WKWebView *webView;

@end

static NSString * const qyParm_footerReuseId = @"QYCLA_MyCoinFooterView";
@implementation QYCLA_MyCoinController

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [[QYCLA_CoinRechargeManger shareSIAPManager] qyFunc_addTransactionObserver];
    
    if (self.qyParm_headerView) {
        [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
    }

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.paywayArray = [NSMutableArray array];
    self.dataSourceArray = [NSMutableArray array];
    self.view.backgroundColor = kColor(0xF4F5FA);
    
    [self qyFunc_setNavigationBar];
    
    [self qyFunc_getData];

    [self qyFunc_addNotification];
    
    //杉德SDK
    [self initSandPay];
    
}

-(void)initSandPay{
    
    SandPayGateService.shared.isLogEnable = true;
    [SandPayGateService.shared setEnvironment:ProductEnvironment];
    
    kWeakSelf
    SandPayGateService.shared.sandpayGateResultBlock = ^(NSString * _Nonnull status, NSDictionary * _Nonnull dataDic) {
        kLog(@"dataDic ==%@",dataDic.yy_modelDescription);
        if ([status isEqualToString:@"success"]){
            kLog(@"回调成功");
            NSString * funcCode = [NSString stringWithFormat:@"%@",dataDic[@"funcCode"]];
            if (funcCode.isNotBlank){
                [weakSelf accordingToProductCodeActCode:funcCode resDic:dataDic];
            }
        }else if ([status isEqualToString:@"fail"]){
            NSString *msg = [NSString stringWithFormat:@"%@",dataDic[@"msg"]];
            [Toast showTipsViewWithString:msg];
        }
    };
}

-(void)accordingToProductCodeActCode:(NSString *)code resDic:(NSDictionary *)resDic{
    
    if ([code isEqualToString:@"02010005"]){ //微信
        
        NSString *tokenId = resDic[@"tokenId"];
        NSString *miniProgramType = resDic[@"miniProgramType"];
        NSString *ghOriId = resDic[@"ghOriId"];
        NSString *pathUrl = resDic[@"pathUrl"];
        NSString *allPath = [NSString stringWithFormat:@"%@token_id=%@&funcCode=%@",pathUrl,tokenId,code];
        
        NSString *subAppId = resDic[@"subAppId"];
        if (subAppId.isNotBlank) {
            [WXApi registerApp:subAppId universalLink:@"https://www.onevoice.social/"];
        }
        
        WXLaunchMiniProgramReq * rep = [[WXLaunchMiniProgramReq alloc] init];
        rep.userName = ghOriId;
        rep.path = allPath;
        rep.miniProgramType = miniProgramType.integerValue;
        [WXApi sendReq:rep completion:^(BOOL success) {
            
        }];
    }
}

- (void)qyFunc_setNavigationBar {
    
    self.gk_navTitle = @"我的钻石";
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    UIBarButtonItem *recordItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(toMyBill) titleColor:kColor(0xffffff) titleFont:kGlobelRegularFont(13) title:@"明细"];
    self.gk_navRightBarButtonItem = recordItem;
    
    self.qyParm_headerView.hidden = false;
    self.qyParm_footerView.hidden = false;
    self.webView.hidden = true;
}

-(void)toMyBill{
    QYCLA_MyBillController *bill = [[QYCLA_MyBillController alloc] init];
    bill.qyParm_isTechnician = self.qyParm_isTechnician;
    [self.navigationController pushViewController:bill animated:YES];
}

- (void)qyFunc_addNotification {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_rechargeCoinSuccess) name:qyParm_MCORechargeCoinSuccessNotification object:nil];
    
}

- (void)qyFunc_rechargeCoinSuccess {

    if (self.qyParm_rechargeSuccessHandler) {
        self.qyParm_rechargeSuccessHandler();
    }
    
    [self qyFunc_getData];
    
    [self.qyParm_headerView qyFunc_updateShareEarningWithEarning:[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    if (self.webView) {
        [self.webView removeFromSuperview];
        self.webView = nil;
        NSLog(@"支付页面webView被销毁");
    }
  
    NSLog(@"支付页面被销毁");
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if (self.backBlock) {
        self.backBlock();
    }
}

-(QYCLA_NewMyDotExchangeView *)qyParm_headerView{
    if (!_qyParm_headerView) {
        
        CGFloat headerViewX = 0;
        CGFloat headerViewY = 0;
        CGFloat headerViewW = kWidth;
        CGFloat qyParm_headerViewH = kScaleWidth(232.5 + 54);
        
        _qyParm_headerView = [[QYCLA_NewMyDotExchangeView alloc] initWithFrame:CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH)];
        _qyParm_headerView.isGetCoin = YES;
        [self.view addSubview:_qyParm_headerView];
        [_qyParm_headerView qyFunc_updateShareEarningWithEarning:[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
        
        kWeakSelf
        _qyParm_headerView.qyParm_pushHandler = ^(NSString * _Nonnull earning) {
            QYCLA_NewMyDotViewController *myEarn = [[QYCLA_NewMyDotViewController alloc] init];
            [weakSelf.navigationController pushViewController:myEarn animated:true];
        };
    }
    return _qyParm_headerView;
}

-(MyCointFootView *)qyParm_footerView{
    if (!_qyParm_footerView) {
        _qyParm_footerView = [[MyCointFootView alloc] init];
        [_qyParm_footerView.qyParm_CZButton addTarget:self action:@selector(ChongZhiClick) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:_qyParm_footerView];
        [_qyParm_footerView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.left.right.offset(0);
            make.height.offset(kScaleWidth(130));
        }];
    }
    return _qyParm_footerView;
}

-(BaseCollectionView *)collectionView{
    if (!_collectionView) {
        
        HistoryCollectionViewFlowLayout *layout = [[HistoryCollectionViewFlowLayout alloc] init];
        layout.listItemSpace = kScaleWidth(16);
        layout.minimumLineSpacing = kScaleWidth(10);
        layout.minimumInteritemSpacing = kScaleWidth(16);

        _collectionView = [[BaseCollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.backgroundColor = [UIColor clearColor];
        _collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(16), kScaleWidth(10), kScaleWidth(16));
        _collectionView.dataSource = self;
        _collectionView.delegate = self;
        _collectionView.backgroundColor = [UIColor clearColor];
        [_collectionView qyFunc_contentInsetAdjustmentBehavior];
        _collectionView.emptyTitle = @"当前没有充值套餐可选";
        _collectionView.verticalOffsetForEmpty = kScaleWidth(30);
        
        [_collectionView registerClass:[MyCointHeadView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"MyCointHeadView"];
        [_collectionView registerClass:[MyCointFootView class] forSupplementaryViewOfKind:UICollectionElementKindSectionFooter withReuseIdentifier:@"MyCointFootView"];
        
        [_collectionView registerClass:[TFDiamondPayCell class] forCellWithReuseIdentifier:@"TFDiamondPayCell"];
        [_collectionView registerClass:[TFDiamondPayCollectionViewCell class] forCellWithReuseIdentifier:@"TFDiamondPayCollectionViewCell"];
        
        [self.view addSubview:_collectionView];
        [_collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.qyParm_headerView.mas_bottom);
            make.left.right.equalTo(self.view);
            make.bottom.equalTo(self.qyParm_footerView.mas_top);
        }];
        
        kWeakSelf
        [_collectionView addHeaderRefreshingBlock:^{
            [weakSelf qyFunc_getData];
        }];
    }
    return _collectionView;
}


- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("payment/recharge/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        [weakSelf.paywayArray removeAllObjects];
        [weakSelf.dataSourceArray removeAllObjects];
        
        NSDictionary *data = [responseObject valueForKey:@"d"];

        QYCLA_MyCoinModel *coinModel = [QYCLA_MyCoinModel qyFunc_modelWithJson:data];
        weakSelf.goodModel = nil;
        [weakSelf.paywayArray addObjectsFromArray:coinModel.pay_way_list];

        YZEPayWayListModel * currentModel;
        for (YZEPayWayListModel * model in weakSelf.paywayArray) {
            if (model.isDefault) {
                currentModel= model;
            }
        }
        if (currentModel== nil) {
            currentModel = weakSelf.paywayArray.firstObject;
            currentModel.isDefault = true;
        }
        
        [weakSelf.dataSourceArray addObjectsFromArray:currentModel.goods_list];
        
        dispatch_async(dispatch_get_main_queue(), ^{
            QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
            qyParm_userModel.user_coin = coinModel.user.user_coin;
            qyParm_userModel.user_technician_coin = coinModel.user.user_technician_coin;
            [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        });
        
        [weakSelf.qyParm_headerView qyFunc_updateShareEarningWithEarning:[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];

        if (weakSelf.qyParm_rechargeSuccessHandler) {
            weakSelf.qyParm_rechargeSuccessHandler();
        }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [Toast qyParm_hideTips];
        });
        [weakSelf.collectionView endHeaderRefresh];
        weakSelf.collectionView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.collectionView reloadData];
        
        [weakSelf updataBottomBtnSeleteState];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [weakSelf.collectionView endHeaderRefresh];
        weakSelf.collectionView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.collectionView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf.collectionView endHeaderRefresh];
        weakSelf.collectionView.emptyViewStatus = EmptyViewStatusError;
        [weakSelf.collectionView reloadData];
    } qyParm_endRefresh:^{
        
    } showLoading:false];
}

- (void)updataBottomBtnSeleteState{

    if (self.goodModel) {
        self.qyParm_footerView.qyParm_CZButton.userInteractionEnabled = true;
        self.qyParm_footerView.qyParm_CZButton.qyParm_gradientColorArrays = @[kColor(0x2ACDF8),kColor(0x6E76FF)];
        
        [self.qyParm_footerView.qyParm_CZButton setTitle:[NSString stringWithFormat:@"立即支付 %@%@",self.goodModel.currency_symbol,self.goodModel.fee.removeFloatUnuseZero] forState:UIControlStateNormal];
       
    }else{
        self.qyParm_footerView.qyParm_CZButton.userInteractionEnabled = false;
        self.qyParm_footerView.qyParm_CZButton.qyParm_gradientColorArrays = @[kColor(0xBEBEBE),kColor(0xBEBEBE)];
        [self.qyParm_footerView.qyParm_CZButton setTitle:@"立即支付" forState:UIControlStateNormal];
    }
  
    
    [self.qyParm_footerView.qyParm_CZButton setNeedsDisplay];
    

}


-(NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 2;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (section == 0) {
        return self.paywayArray.count;
    }
    return self.dataSourceArray.count;
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    if (indexPath.section == 0) {
        CGFloat width = (kWidth - kScaleWidth(16)*3) / 2 - 0.001;
        return CGSizeMake(width, kScaleWidth(40));
    }
    CGFloat width = (kWidth - kScaleWidth(16)*3) / 2 - 0.001;
    return CGSizeMake(width, kScaleWidth(70));
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section{
    
    if (section == 0) {
        return CGSizeMake(0, 0);
    }
    return CGSizeMake(kWidth, kScaleWidth(50));
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (indexPath.section == 0) {
        TFDiamondPayCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TFDiamondPayCollectionViewCell" forIndexPath:indexPath];
        cell.model = [self.paywayArray ls_objectAtIndex:indexPath.item];
        return cell;
    }
    TFDiamondPayCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TFDiamondPayCell" forIndexPath:indexPath];
    cell.coinModel = [self.dataSourceArray ls_objectAtIndex:indexPath.item];
    return cell;
    
}
- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath {
    
    if ([kind isEqualToString:UICollectionElementKindSectionHeader]) {
        
        if (indexPath.section == 1) {
            MyCointHeadView *headView = [collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"MyCointHeadView" forIndexPath:indexPath];
       
            [headView reafreshTitleType:@"coint" section:indexPath.section];
            return headView;
        }
  
    }
    
  
    return nil;
}
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (indexPath.section == 0) {
        YZEPayWayListModel *currentModel = [self.paywayArray ls_objectAtIndex:indexPath.item];
        for (YZEPayWayListModel *model in self.paywayArray) {
            if ([currentModel.way_name isEqualToString:model.way_name]) {
                model.isDefault = true;
            }else{
                model.isDefault = false;
            }
        }
        for (YZEPayWayGoodListModel *model in currentModel.goods_list) {
            model.isSelect = false;
        }
        [self.dataSourceArray removeAllObjects];
        [self.dataSourceArray addObjectsFromArray:currentModel.goods_list];
        self.goodModel = nil;
    }else{
        YZEPayWayGoodListModel *currentModel = [self.dataSourceArray ls_objectAtIndex:indexPath.item];
        for (YZEPayWayGoodListModel * model in self.dataSourceArray) {
            if (currentModel.ID == model.ID) {
                if(model.isSelect){
                    model.isSelect = NO;
                    self.goodModel = nil;
                }else{
                    model.isSelect = YES;
                    self.goodModel = model;
                }
            }else{
                model.isSelect = NO;
            }
        }
    }
    
    [self updataBottomBtnSeleteState];
    [self.collectionView reloadData];
}



- (void)ChongZhiClick{
    
    if (self.paywayArray.count == 0) {
        [Toast showTipsViewWithString:@"暂无其他的支付方式！"];
        return;
    }
    
    YZEPayWayListModel *seletPayModel;
    for (YZEPayWayListModel *model in self.paywayArray) {
        if (model.isDefault) {
            seletPayModel = model;
            break;
        }
    }
    
    if(!seletPayModel){
        [Toast showTipsViewWithString:@"请选择支付方式"];
        return;
    }
    
    if(!self.goodModel){
        [Toast showTipsViewWithString:@"请选择充值金额"];
        return;
    }
    
    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneRecharge]) {
        return;
    }
    
    if (!self.qyParm_footerView.qyParm_selectButton.selected) {
        [Toast showTipsViewWithString:@"请同意充值协议"];
        return;
    }

    [self payMoney:seletPayModel];
}

- (void)payMoney:(YZEPayWayListModel *)seletPayModel{
    
    MJWeakSelf;
    NSDictionary *dict = @{@"wayCode":seletPayModel.way_id, @"comboId":@(self.goodModel.ID)};
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"payment/recharge/unifiedOrder" pamameters:dict qySucHandler:^(id  _Nonnull responseObject) {
        JYWexinPayModel *payModel = [JYWexinPayModel yy_modelWithDictionary:responseObject];
        [weakSelf payModel:payModel];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [weakSelf qyFunc_getData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
}

- (void)payEvent:(BOOL)isAgree {
    NSDictionary *dict = @{@"event_number":isAgree? @"recharge_agree":@"recharge_cancel"};
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/recharge/orderEvent" pamameters:dict qySucHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)payModel:(JYWexinPayModel *)model{
    
    NSString * payWay = model.d.pay_model;
    MJWeakSelf
    if([model.d.today_agreement isEqualToString:@"Y"]){
       
        QYCLA_WebBaseView *webview = [[QYCLA_WebBaseView alloc] init];
        webview.frame = CGRectMake(0, 0, 300, 400);
        LEEAlert.alert.config.LeeAddTitle(^(UILabel * _Nonnull label) {
            label.text = @"温馨提示";
            label.font = kGlobelMediumFont(16);
            label.textColor = kTitleColor222;
        })
        .LeeAddCustomView(^(LEECustomView * _Nonnull custom) {
            NSMutableAttributedString *rule = [QYCLA_YZEGlobalTool qyFunc_markString:@"《大额充值协议》     " color:kThemeColor font:kGlobelRegularFont(14)];
            [rule yy_setTextHighlightRange:[rule.string rangeOfString:rule.string] color:kThemeColor backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
                [webview setUrl:model.d.recharge_agreement_url];
                [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:webview isClickClose:true];
            }];

            NSMutableAttributedString *registAttri = [[NSMutableAttributedString alloc] init];
            [registAttri appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"   亲爱的用户，平台倡导适度娱乐，理性消费，在使用充值服务前，请您仔细阅读井同意" color:kTitleColor666 font:kGlobelRegularFont(14)]];

            [registAttri appendAttributedString:rule];
            YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(375 )-40 - kScaleWidth(32 + 32), MAXFLOAT)] text:registAttri];
            YYLabel *lab = [[YYLabel alloc] init];
            lab.numberOfLines = 0;
            lab.textLayout = layout;
            
            lab.frame = CGRectMake(0, 0, layout.textBoundingSize.width, layout.textBoundingSize.height);
            custom.view = lab;
        })
        .LeeAddAction(^(LEEAction * _Nonnull action) {
            action.insets = UIEdgeInsetsMake(20, 20, 20, 10);
            action.height = 40;
            action.cornerRadius = 20;
            action.borderColor = kLineColor;
            action.title = @"取消";
            action.font = kGlobelMediumFont(14);
            action.titleColor = kTitleColor666;
            action.backgroundColor = kLineColor;
            action.clickBlock = ^{
                [weakSelf payEvent:false];
            };
        })
        .LeeAddAction(^(LEEAction * _Nonnull action) {
            action.insets = UIEdgeInsetsMake(20, 10, 20, 20);
            action.height = 40;
            action.cornerRadius = 20;
            action.borderColor = kThemeColor;
            action.title = @"同意并充值";
            action.backgroundImage = [UIImage  backGradualImageBySize:CGSizeMake(120, 40)];
            action.titleColor = kWhiteColor;
            action.font = kGlobelMediumFont(14);
            action.clickBlock = ^{
                [weakSelf payEvent:true];
                [weakSelf pushPay:payWay payModel:model];
            };
        })
        .LeeQueue(true)
        .LeePriority(100)
        .LeeShow();
        return;
    }
    
    [self pushPay:payWay payModel:model];
}
- (void)pushPay:(NSString *)payWay payModel:(JYWexinPayModel *)model{
    
    NSString *payType = model.d.pay_model;
    
    [[QYCLA_Loading shareInstance] qyFunc_showLoading];
    
    if ([payType isEqualToString:@"INNER_H5"]){ // webView方式打开H5
        [self loadViewWithUrl:model.d.pay_data type:@""];
    }else if ([payType isEqualToString:@"H5"]){ //外部H5
        NSURL *url = [NSURL URLWithString:model.d.pay_data];
        if ([[UIApplication sharedApplication] canOpenURL:url]){
            [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:^(BOOL success) {
            }];
        }
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
    }else if ([payType isEqualToString:@"form"]){
        [self loadViewWithUrl:model.d.pay_data type:@"form"];
    }else if ([payType isEqualToString:@"SHANDEV4_SDK"]){
        
        NSDictionary *jsonDic = [NSString dictionaryToString:model.d.pay_data];
        NSString *data_url = [NSString stringWithFormat:@"%@",jsonDic[@"shandeData"]];
        NSString *shandeType = [NSString stringWithFormat:@"%@",jsonDic[@"shandeType"]];

        if ([shandeType isEqualToString:@"wechat"]) {
            if (![WXApi isWXAppInstalled]) {
                [Toast showTipsViewWithString:@"没有安装微信!"];
                return;
            }
        }else if ([shandeType isEqualToString:@"alipay"]){
            if (![self isInstallAlipay]) {
                [Toast showTipsViewWithString:@"没有安装支付宝"];
                return;
            }
        }
        //杉德SDK
        [SandPayGateService.shared queryTradeRecordInfoWith:data_url];
    
    }else if ([payType isEqualToString:@"WXPAY_APPLET"]){ //微信小程序
        
        if (![WXApi isWXAppInstalled]) {
            [Toast showTipsViewWithString:@"没有安装微信!"];
            return;
        }
        
        NSDictionary *jsonDic = [NSString dictionaryToString:model.d.pay_data];
        NSString *userName = [NSString stringWithFormat:@"%@",jsonDic[@"userName"]];
        NSString *path = [NSString stringWithFormat:@"%@",jsonDic[@"path"]];
        NSString *appid = [NSString stringWithFormat:@"%@",jsonDic[@"appid"]];
        if (appid.isNotBlank) {
            [WXApi registerApp:appid universalLink:@"https://www.onevoice.social/"];
        }

        WXLaunchMiniProgramReq *launchMiniProgramReq = [WXLaunchMiniProgramReq object];
        launchMiniProgramReq.userName = userName;  //拉起的小程序的username
        launchMiniProgramReq.path = path;
        launchMiniProgramReq.miniProgramType = WXMiniProgramTypeRelease;  //拉起小程序的类型
        [WXApi sendReq:launchMiniProgramReq completion:^(BOOL success) {
            kLog(@"successsuccess = %d", success);
            [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        }];
        
    }else if ([payWay isEqualToString:@"ALIPAY_SDK"]){ // 支付宝原生SDK
        
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        if (![self isInstallAlipay]) {
            [Toast showTipsViewWithString:@"没有安装支付宝"];
            return;
        }
        [[AlipaySDK defaultService] payOrder:model.d.pay_data fromScheme:@"alisdk" callback:^(NSDictionary *resultDic) {
            kLog(@"payreslut = %@",resultDic.yy_modelDescription);
        }];
    }else if ([payWay isEqualToString:@"WXPAY_SDK"]){ //微信原生SDK
        
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];

        if (![WXApi isWXAppInstalled]) {
            [Toast showTipsViewWithString:@"没有安装微信!"];
            return;
        }
        
        NSDictionary *jsonDic = [NSString dictionaryToString:model.d.pay_data];
        NSString *appid = [NSString stringWithFormat:@"%@",jsonDic[@"appid"]];
        if (appid.isNotBlank) {
            [WXApi registerApp:appid universalLink:@"https://www.onevoice.social/"];
        }
        PayReq *keLianAppreq = [[PayReq alloc] init];
        keLianAppreq.openID = [NSString stringWithFormat:@"%@",jsonDic[@"appid"]];
        keLianAppreq.partnerId = [NSString stringWithFormat:@"%@",jsonDic[@"partnerid"]];
        keLianAppreq.prepayId  =[NSString stringWithFormat:@"%@",jsonDic[@"prepayid"]];
        keLianAppreq.package = [NSString stringWithFormat:@"%@",jsonDic[@"package"]];
        keLianAppreq.nonceStr = [NSString stringWithFormat:@"%@",jsonDic[@"noncestr"]];
        keLianAppreq.timeStamp = [NSString stringWithFormat:@"%@",jsonDic[@"timestamp"]].intValue;
        keLianAppreq.sign = [NSString stringWithFormat:@"%@",jsonDic[@"sign"]];
        [WXApi sendReq:keLianAppreq completion:^(BOOL success) {
            kLog(@"successsuccess = %d", success);
        }];
    }
    
}

-(BOOL)isInstallAlipay{
    if ([[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"alipay://"]] ||
        [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"alipays://"]] ||
        [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"alipay"]]) {
        return true;
    }
    return false;
}



#pragma mark - WKNavigationDelegate
- (void)loadViewWithUrl:(NSString *)url type:(NSString *)type{

    if ([type isEqualToString:@"form"]) {
        [self.webView loadHTMLString:url baseURL:nil];
    }else{
        //加载网页
        NSMutableURLRequest *request = [[NSMutableURLRequest alloc] initWithURL:[NSURL URLWithString:url]];
        [self.webView loadRequest:request];
    }
}

-(WKWebView *)webView{
    if (!_webView) {
        WKWebViewConfiguration *confirg = [[WKWebViewConfiguration alloc] init];
        confirg.preferences.javaScriptEnabled = YES;
        confirg.websiteDataStore = [WKWebsiteDataStore defaultDataStore];
        
        _webView = [[WKWebView alloc] initWithFrame:CGRectZero configuration:confirg];
        _webView.navigationDelegate = self;
        [self.view addSubview:_webView];
    }
    return _webView;
}

// 证书校验
- (void)webView:(WKWebView *)webView didReceiveAuthenticationChallenge:(NSURLAuthenticationChallenge *)challenge completionHandler:(void (^)(NSURLSessionAuthChallengeDisposition, NSURLCredential * _Nullable))completionHandler {
    if ([challenge.protectionSpace.authenticationMethod isEqualToString:NSURLAuthenticationMethodServerTrust]) {
        NSURLCredential *card = [[NSURLCredential alloc] initWithTrust:challenge.protectionSpace.serverTrust];
        completionHandler(NSURLSessionAuthChallengeUseCredential,card);
    }
}

// 页面开始加载时调用
- (void)webView:(WKWebView *)webView didStartProvisionalNavigation:(WKNavigation *)navigation{
    UIApplication.sharedApplication.networkActivityIndicatorVisible = YES;
    kLog(@"页面开始加载时调用");
    
}
// 当内容开始返回时调用
- (void)webView:(WKWebView *)webView didCommitNavigation:(WKNavigation *)navigation{
    kLog(@"当内容开始返回时调用");
}
// 页面加载完成之后调用
- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation{
    UIApplication.sharedApplication.networkActivityIndicatorVisible = NO;
    kLog(@"URL === %@",webView.URL);
    kLog(@"页面加载完成之后调用");
}
// 页面加载失败时调用
- (void)webView:(WKWebView *)webView didFailProvisionalNavigation:(WKNavigation *)navigation{
    
    kLog(@"加载失败");
    [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
    [Toast showTipsViewWithString:@"支付失败" withView:self.view];
}
// 接收到服务器跳转请求之后调用
- (void)webView:(WKWebView *)webView didReceiveServerRedirectForProvisionalNavigation:(WKNavigation *)navigation{
    kLog(@"接收到服务器跳转请求之后调用");
}


// 在收到响应后，决定是否跳转
- (void)webView:(WKWebView *)webView decidePolicyForNavigationResponse:(WKNavigationResponse *)navigationResponse decisionHandler:(void (^)(WKNavigationResponsePolicy))decisionHandler{
    kLog(@"%@",navigationResponse.response.URL.absoluteString);
    //允许跳转
    decisionHandler(WKNavigationResponsePolicyAllow);
    //不允许跳转
    //decisionHandler(WKNavigationResponsePolicyCancel);
}

// 在发送请求之前，决定是否跳转
- (void)webView:(WKWebView *)webView decidePolicyForNavigationAction:(WKNavigationAction *)navigationAction decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler{
    
//     拦截请求头，重新添加请求头信息
   NSMutableURLRequest *mutableRequest = [navigationAction.request mutableCopy];
   NSString *scheme = [mutableRequest.URL scheme];
   NSString *absoluteString = [navigationAction.request.URL.absoluteString stringByRemovingPercentEncoding];
    kLog(@"absoluteString === %@",absoluteString);
    
    if ([absoluteString isEqualToString:@"about:blank"]) {
        [Toast showTipsViewWithString:@"url为空"];
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        decisionHandler(WKNavigationActionPolicyCancel);
        return;
    }
    
    
    if (![scheme isEqualToString:@"https"] && ![scheme isEqualToString:@"http"]) {
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        
        if ([scheme isEqualToString:@"weixin"] || [absoluteString hasPrefix:@"weixin://"]) {
            if ([[UIApplication sharedApplication] canOpenURL:navigationAction.request.URL]){
                [[UIApplication sharedApplication] openURL:navigationAction.request.URL options:@{} completionHandler:^(BOOL success) {
                }];
            }else{
                [Toast showTipsViewWithString:@"未安装微信"];
            }
            decisionHandler(WKNavigationActionPolicyCancel);
            return;
        }
       
        if ([scheme isEqualToString:@"alipay"] || [absoluteString hasPrefix:@"alipays://"] || [absoluteString hasPrefix:@"alipay://"]) {
            if ([[UIApplication sharedApplication] canOpenURL:navigationAction.request.URL]){
                [[UIApplication sharedApplication] openURL:navigationAction.request.URL options:@{} completionHandler:^(BOOL success) {
                }];
            }else{
                [Toast showTipsViewWithString:@"未安装支付宝"];
            }
            decisionHandler(WKNavigationActionPolicyCancel);
            return;
        }
    }
    
    decisionHandler(WKNavigationActionPolicyAllow);

}



@end
