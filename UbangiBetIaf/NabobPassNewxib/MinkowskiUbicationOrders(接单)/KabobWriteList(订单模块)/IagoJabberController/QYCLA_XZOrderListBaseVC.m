
#import "QYCLA_XZOrderListBaseVC.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_XZOrderDetailVC.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_HomePageBaseController.h"

#import "QYCLA_NewOrderBaseCell.h"
#import "QYCLA_NewEvaluationVC.h"
#import "QYCLA_SkillSharingHomeModel.h"


#import "QYCLA_XZListSeletedView.h"
#import "QYCLA_SkillModel.h"
#import "LEEAlert.h"
#import "QYCLA_ExchangeBaseController.h"
#import "QYCLA_ConfirmPayPopView.h"
#import "QYCLA_NewOrderVC.h"
#import "QYCLA_StringSeletdView.h"

@interface QYCLA_XZOrderListBaseVC ()<UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (strong, nonatomic) UITableView *tableView;


@property (strong, nonatomic) NSMutableArray <QYCLA_OrderModel *> *qyParm_orderOnArr;

@property (assign, nonatomic) NSInteger page;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property (nonatomic, copy) void (^ffPF_refreshEndHandler)();

@property (strong, nonatomic) QYCLA_XZListSeletedView *qyParm_selectView;

@property (strong, nonatomic) NSMutableArray *qyParm_titleArr;

@property (strong, nonatomic) QYCLA_OrderModel *qyParm_orderModel;

@end

@implementation QYCLA_XZOrderListBaseVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setup_UI];
    
    [self Refresh];
    
    self.page = 1;
    [self initData];
    
}

- (void)setup_UI {
    
    self.gk_navTitle = !_qyParm_urlString.isNotBlank ? @"下单记录" : @"接单记录";
    self.view.backgroundColor = kBackgroundColor;

    
    [self.tableView registerClass:[QYCLA_NewOrderBaseCell class] forCellReuseIdentifier:kHMD("XZNewOrderBaseCell")];

    
    [self.tableView registerClass:[UITableViewHeaderFooterView class] forHeaderFooterViewReuseIdentifier:kHMD("UITableViewHeaderFooterView")];
 
    
    self.gk_navLeftBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(goBack) resourceImage:[UIImage backNavBlackStr]];
    
}

- (void)goBack {
    [self.navigationController.viewControllers enumerateObjectsUsingBlock:^(__kindof UIViewController * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        if ([obj isKindOfClass:[QYCLA_NewOrderVC class]]) {
            [self.navigationController popToViewController:self.navigationController.viewControllers[idx - 1] animated:YES];
            return;
        }
        
    }];
    
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)initData {
    
    NSMutableDictionary *pamameters = [NSMutableDictionary dictionaryWithDictionary:@{
        @"page" : @(_page),
        @"pageSize" : @(qyParm_MCOListMaxcount),
        @"category" : @"all",
        @"order_status" : self.order_status
    }];
    [[RequestManager shareInstance] qyFunc_requestWithPath:!_qyParm_urlString.isNotBlank ? kHMD("technician/order/payList") : _qyParm_urlString pamameters:pamameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];



        
        NSArray *list = [data valueForKey:@"list"];


        
        if (self.page == 1) {
            [self.qyParm_orderOnArr removeAllObjects];
        }
        [self.qyParm_orderOnArr addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_OrderModel class] json:[list yy_modelToJSONString]]];
        
        if (list.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = true;
        }else{
            self.tableView.mj_footer.hidden = false;
        }

        [self.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        
    } showLoading:NO];
    
    




    
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_NewOrderBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZNewOrderBaseCell")];

    
    cell.qyParm_isPay = !_qyParm_urlString.isNotBlank ? YES : NO;
    cell.qyParm_orderModel = self.qyParm_orderOnArr[indexPath.row];
    kWeakObj(self);
    cell.qyParm_cilkAction = ^(NSString * _Nonnull userId) {
        kStrongObj(self);
        QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
        homePage.user_id = userId;
        [self.pushVC.navigationController pushViewController:homePage animated:YES];
    };
    
    MJWeakSelf;
    cell.orderCilkAction = ^(NSString * _Nonnull type, QYCLA_OrderModel * _Nonnull qyParm_orderModel) {
        
        weakself.qyParm_orderModel = qyParm_orderModel;
        
        NSString *url = @"";



        
        if ([type isEqualToString:@"待评价"]) {
            MJWeakSelf;
            QYCLA_NewEvaluationVC *vc = [[QYCLA_NewEvaluationVC alloc] init];
            vc.qyParm_orderModel = qyParm_orderModel;
            vc.endRresh = ^{
                [weakself initData];
            };
            [weakself presentPanModal:vc];
            return;
        } else if ([type isEqualToString:@"查看评价"]) {
            
            [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/viewOrderComment") pamameters:@{kHMD("order_id"): qyParm_orderModel.order_id} qySucHandler:^(id  _Nonnull responseObject) {


                
                QYCLA_NewEvaluationVC *vc = [[QYCLA_NewEvaluationVC alloc] init];
                vc.qyParm_orderModel = qyParm_orderModel;
                vc.allData = responseObject[@"d"];



                [weakself presentPanModal:vc];
                
            } qyFiaHandler:^(NSError * _Nonnull error) {
                
                
            } qyParm_endRefresh:^{
                
                
            } showLoading:YES];
            
            return;
        } else if ([type isEqualToString:@"接单"]) {
            url = qyParm_MCOTechnicianOrderAccept;
        } else if ([type isEqualToString:@"取消订单"]){
            [self cancleData];
            return;
        } else if ([type isEqualToString:@"拒绝接单"]) {
            
            
            
            url = qyParm_MCOTechnicianOrderRefuse;
            
            [self pw_canleOrderModel:qyParm_orderModel];
            return;
        } else if ([type isEqualToString:@"开始陪伴"]) {
            
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"请先和用户约定好陪伴时间，约定时间已到了再点击开始陪伴哦~"  leftTitle:@"再等等" rightRititle:@"开始陪伴" rightAction:^{
                [self getUrl:qyParm_MCOTechnicianOrderSendStart orderModel:qyParm_orderModel];
            }];
            
            return;
        }  else if ([type isEqualToString:@"同意退款"]) {
            url = qyParm_MCOTechnicianOrderAcceptRefund;
        }  else if ([type isEqualToString:@"确认完成"]) {
            
            [QYCLA_YZEGlobalTool qyFunc_showTitle:nil content:@"您的订单小天使已点击完成陪伴，请您及时确认。若小天使未提供足够的陪伴时长，请及时联系客服反馈，若您未操作，则该订单将于7天后自动确认完成"  leftTitle:@"先不确认" rightRititle:@"确认完成" rightAction:^{
                [self getUrl:qyParm_MCOTechnicianOrderConfirmFinish orderModel:qyParm_orderModel];;
            }];
            
            return;
        } else if ([type isEqualToString:@"陪伴完成"]) {
            url = kHMD("technician/order/accounting");

        } else if ([type isEqualToString:@"确认付款"]) {
            if ([QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.intValue < qyParm_orderModel.order_coin.intValue) {
                [self getUrl:kHMD("technician/order/payOrder") orderModel:qyParm_orderModel];;

            } else {
                MJWeakSelf;
                QYCLA_ConfirmPayPopView *view = [QYCLA_ConfirmPayPopView new];
                view.coinName = qyParm_orderModel.order_coin;
                view.sumBitAciton = ^{
                    [self getUrl:kHMD("technician/order/payOrder") orderModel:qyParm_orderModel];;

                };
                [view presentInView:nil];
            }
            return;
            
        } else if ([type isEqualToString:@"再下一单"]) {
            
            [QYCLA_YZEGlobalTool qyFunc_gotoTaskPlaceOrderByUserid:qyParm_orderModel.user_id WithSuccessHandler:^{
                kStrongObj(self);
                
                YZESkillSharingCategoryUserModel *model = [YZESkillSharingCategoryUserModel new];
                model.technician_id = qyParm_orderModel.technician_id;
                
                
                QYCLA_NewOrderVC *orderVC = [[QYCLA_NewOrderVC alloc] init];
                orderVC.qyParm_skillModel = model;
                
                [self presentPanModal:orderVC];
                
                
            }];
            
            return;
        }
        
        [self getUrl:url orderModel:qyParm_orderModel];
    };
    
    return cell;
}


- (void)pw_canleOrderModel:(QYCLA_OrderModel *)orderModel {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_XZNew_TKURL pamameters:@{@"category":kHMD("technician_cancel")} qySucHandler:^(id  _Nonnull responseObject) {


        
        NSString *reason = responseObject[@"d"][kHMD("reason")];


        
        QYCLA_StringSeletdView *view = [QYCLA_StringSeletdView new];
        view.arr = [reason componentsSeparatedByString:@","];


        view.cilkAction = ^(NSString * _Nonnull text) {
            
            [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOTechnicianOrderRefuse pamameters:@{kHMD("order_id") : orderModel.order_id,kHMD("refuse_reason"):text} qySucHandler:^(id  _Nonnull responseObject) {


                
                [Toast showTipsViewWithString:@"提交成功~"];
                [self initData];
                
            } qyFiaHandler:^(NSError * _Nonnull error) {
                
            }];
            
        };
        [view presentInView:nil];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


- (void)getUrl:(NSString *)url orderModel:(QYCLA_OrderModel *)orderModel {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:@{kHMD("order_id") : orderModel.order_id} qySucHandler:^(id  _Nonnull responseObject) {


        
        if ([url isEqualToString:kHMD("technician/order/payOrder")]) {

            
            NSString *coin = responseObject[@"d"][kHMD("diff_coin")];



            
            if (coin.intValue > 0) {
                NSString *string = [NSString stringWithFormat:@"还需%@%@，是否去兑换？",responseObject[@"d"][@"diff_coin"],kCoinNameTechnician];
                
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:string  leftTitle:@"取消" rightRititle:@"去兑换" rightAction:^{
                    
                    QYCLA_ExchangeBaseController *vc = [QYCLA_ExchangeBaseController new];
                    vc.qyParm_exchangeType = YZEExchangeCoinToTechnician;
                    [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:true];
                    
                }];
            }
        }
        
        [self initData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
        
    } showLoading:YES];
}





- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return _qyParm_orderOnArr.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
   QYCLA_OrderModel *model = self.qyParm_orderOnArr[indexPath.row];
    
   NSArray *arr = [model getListTitleWithType:self.qyParm_urlString.isNotBlank];
    
    return arr.count > 0 ? kScaleWidth(238) : kScaleWidth(216);
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_XZOrderDetailVC *vc = [[QYCLA_XZOrderDetailVC alloc] init];
    vc.qyParm_vcType = _qyParm_urlString.isNotBlank ? XZOrderDetailVCTypeGetOrder : XZOrderDetailVCTypePayOrder;
    vc.qyParm_orderModel = self.qyParm_orderOnArr[indexPath.row];
    [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:YES];
}

-(void)Refresh{
    
    MJWeakSelf;
    self.tableView.mj_footer = [MJRefreshBackNormalFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf initData];
    }];
    
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf initData];
    }];
    
}

- (UITableView *)tableView {
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
        tableView.backgroundColor = [UIColor clearColor];
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.dataSource = self;
        tableView.delegate = self;
        tableView.emptyDataSetSource = self;
        tableView.emptyDataSetDelegate = self;
        
        
        
        _tableView = tableView;
        [self.view addSubview:self.tableView];
        
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.mas_equalTo(kNavigationBarHeight);
        }];
    }
    return _tableView;
}


- (NSMutableArray<QYCLA_OrderModel *> *)qyParm_orderOnArr {
    if (!_qyParm_orderOnArr) {
        _qyParm_orderOnArr = [@[] mutableCopy];
    }
    return _qyParm_orderOnArr;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"空空的没有数据哦~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *attributedString = [[NSMutableDictionary alloc]init];
    [attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

    
}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}


- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    self.ffPF_refreshEndHandler = qyParm_refreshEndHandler;
    self.page = 1;
    [self initData];
}


- (UIView *)listView {
    return self.view;
}




- (void)cancleData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/configReason") pamameters:@{@"category" : kHMD("cancel")} qySucHandler:^(id  _Nonnull responseObject) {



        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSString *jsonStr = data[kHMD("reason")];

        [self.qyParm_titleArr removeAllObjects];
        
        for (NSString *title in [jsonStr componentsSeparatedByString:@","]) {



            QYCLA_SkillModel *model = [[QYCLA_SkillModel alloc] init];
            model.title = title;
            [self.qyParm_titleArr addObject:model];
        }
        
        
        self.qyParm_selectView.datas = self.qyParm_titleArr;
        
        LEEAlert.actionsheet.config.
         LeeActionSheetBackgroundColor([UIColor whiteColor]).
         LeeHeaderColor([UIColor clearColor]).
         LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
         LeeActionSheetBottomMargin(0).
         LeeCustomView(self.qyParm_selectView).
         LeeMaxWidth(kWidth).
         LeeShow();
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
}



- (QYCLA_XZListSeletedView *)qyParm_selectView {
    if (!_qyParm_selectView) {
        _qyParm_selectView = [[QYCLA_XZListSeletedView alloc] initWithTitle:@"取消原因" isShowVoicTitle:NO];
        _qyParm_selectView.size = CGSizeMake(kWidth, kScaleWidth(250));
        [_qyParm_selectView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(10)];
        MJWeakSelf;
        _qyParm_selectView.qyParm_SeletedCallBack = ^(NSString * _Nonnull seletedRson) {
            [weakSelf canleString:seletedRson];
            [LEEAlert closeWithCompletionBlock:nil];
        };
    }
    return _qyParm_selectView;
}

- (void)canleString:(NSString *)string {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/cancel") pamameters:@{kHMD("cancel_desc") : string,kHMD("order_id"):_qyParm_orderModel.order_id} qySucHandler:^(id  _Nonnull responseObject) {



        [Toast showTipsViewWithString:@"取消成功"];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
}


- (NSMutableArray *)qyParm_titleArr {
    if (!_qyParm_titleArr) {
        _qyParm_titleArr = @[].mutableCopy;
    }
    return _qyParm_titleArr;
}


@end
