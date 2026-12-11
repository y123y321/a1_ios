
#import "QYCLA_XZOrderDetailVC.h"
#import "QYCLA_XZBaseHeaderView.h"
#import "QYCLA_XZOrderDetailBottomView.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "QYCLA_HomePageBaseController.h"
#import "LEEAlert.h"
#import "QYCLA_XZSubmitResultsVC.h"
#import "QYCLA_XZRefundVC.h"
#import "QYCLA_XZUserRefundVC.h"
#import "QYCLA_XZAppealVC.h"
#import "QYCLA_XZOrderListBaseVC.h"
#import "QYCLA_XZTimeCountdown.h"
#import "QYCLA_NewOrderVC.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_PublicLabel.h"

#import "QYCLA_NewEvaluationVC.h"
#import "QYCLA_NewOrderVC.h"
#import "QYCLA_NewOrderRefundView.h"

#import "QYCLA_StringSeletdView.h"


#import "QYCLA_NewOrderDetailView.h"
#import "QYCLA_XZListSeletedView.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_ExchangeBaseController.h"
#import "QYCLA_ConfirmPayPopView.h"

@interface QYCLA_XZOrderDetailVC ()< XZOrderDetailBottomViewDelegate>

@property (strong, nonatomic) UIScrollView *scrollView;

@property (strong, nonatomic) QYCLA_XZBaseHeaderView *qyParm_headerView;

@property (strong, nonatomic) QYCLA_XZOrderDetailBottomView *bottomView;

@property (strong, nonatomic) QYCLA_PublicLabel *bottomTipLabel;

@property (strong, nonatomic) QYCLA_NewOrderDetailView *newz_DetailView;

@property (strong, nonatomic) QYCLA_NewOrderRefundView *newz_OrderView;


@property (strong, nonatomic) QYCLA_XZListSeletedView *qyParm_selectView;

@property (strong, nonatomic) NSMutableArray *qyParm_titleArr;

@end

@implementation QYCLA_XZOrderDetailVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setup_UI];
    
    [self initData];
}

- (void)setup_UI {
    
    UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_back) resourceImage:[UIImage backNavBlackStr]];;
    
    self.gk_navLeftBarButtonItem = backItem;
    
    
    self.view.backgroundColor = kBackgroundColor;
    
    NSInteger margin = 10;
    
    UIView *qyParm_contenView = [[UIView alloc] init];
    [self.scrollView addSubview:qyParm_contenView];
    [qyParm_contenView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.scrollView);
        make.width.equalTo(self.view);
    }];
    
    MJWeakSelf
    self.newz_DetailView = [[QYCLA_NewOrderDetailView alloc] init];
    self.newz_DetailView.qyParm_tkAction = ^(NSString * _Nonnull title) {
        [weakSelf tk];
    };
    [qyParm_contenView addSubview:self.newz_DetailView];
    
    [self.newz_DetailView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(qyParm_contenView);
    }];
    
    kWeakObj(self);
    self.newz_OrderView = [[QYCLA_NewOrderRefundView alloc] init];
    self.newz_OrderView.qyParm_CilkCallBack = ^(NSString * _Nonnull title) {
        kStrongObj(self);
        [self bottomViewcilkActionWithTypeTitle:title];
    };
    [qyParm_contenView addSubview:self.newz_OrderView];
    
    [self.newz_OrderView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(qyParm_contenView);
        make.top.equalTo(self.newz_DetailView.mas_bottom);
        make.bottom.equalTo(qyParm_contenView).offset(-kSafeAreaBottomHeight);
    }];
    
    QYCLA_XZOrderDetailBottomView *bottomView = [QYCLA_XZOrderDetailBottomView lgf];
    bottomView.hidden = YES;
    bottomView.delegate = self;
    [bottomView setArr:[_qyParm_orderModel getListTitleWithType:_qyParm_vcType]];
    [self.view addSubview:bottomView];

    [bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.bottom.right.equalTo(self.view);
        make.height.offset(kScaleWidth(79) + kSafeAreaBottomHeight);
    }];
    
    _bottomTipLabel = [[QYCLA_PublicLabel alloc] init];
    _bottomTipLabel.hidden = YES;
    _bottomTipLabel.text = @"对方请求立即开始陪玩服务";
    _bottomTipLabel.textColor = kTitleColor999;
    _bottomTipLabel.font = [UIFont systemFontOfSize:12];
    [qyParm_contenView addSubview:_bottomTipLabel];
    
    [_bottomTipLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(qyParm_contenView);
        make.bottom.equalTo(qyParm_contenView).offset(-(89 + kSafeAreaBottomHeight));
    }];
    
    

    _bottomView = bottomView;

    
}

- (void)updateViewData {
    [_qyParm_headerView setIndex:[_qyParm_orderModel getType]];
    
    self.gk_navTitle = [_qyParm_orderModel getStatusText:_qyParm_orderModel.order_status isPay:!_qyParm_vcType];
    
    _newz_DetailView.qyParm_orderModel = _qyParm_orderModel;
    _bottomView.hidden = [_qyParm_orderModel getListTitleWithType:_qyParm_vcType].count != 0 ? NO : YES;
    [_bottomView setArr:[_qyParm_orderModel getListTitleWithType:_qyParm_vcType]];

    _newz_DetailView.hidden = false;
    self.newz_OrderView.hidden = true;
    
    [self.bottomView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.height.offset(kScaleWidth(79) + kSafeAreaBottomHeight);
        make.top.equalTo(_newz_DetailView.mas_bottom).offset(kMargin16);;
    }];
    
    self.bottomView.backgroundColor = [UIColor clearColor];
    
    
    if (_qyParm_orderModel.order_status == OrderStatusRefuse ||
        _qyParm_orderModel.order_status == OrderStatusRefunding ||
        _qyParm_orderModel.order_status == OrderStatusPlayCancel ||
        _qyParm_orderModel.order_status == OrderStatusAppeal ||
        _qyParm_orderModel.order_status == OrderStatusTurndown ||
        _qyParm_orderModel.order_status == OrderStatusStartEarly ||
        _qyParm_orderModel.order_status == OrderStatusRefundCompleted
        ) {
        
        self.newz_OrderView.hidden = false;
        self.newz_OrderView.qyParm_orderModel = _qyParm_orderModel;
        
        [self.view layoutIfNeeded];
        [_scrollView setContentSize:CGSizeMake(kWidth, _newz_OrderView.bottom + 100)];
    }
    

    
}

- (void)tk {
    [self bottomViewcilkActionWithTypeTitle:_qyParm_orderModel.rigthTitle];
}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/detail") pamameters:@{kHMD("order_id") : _qyParm_orderModel.order_id} qySucHandler:^(id  _Nonnull responseObject) {

        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];



        
        [self.qyParm_orderModel yy_modelSetWithDictionary:data];
        [self updateViewData];
        
        [self.scrollView.mj_header endRefreshing];
        [self.scrollView.mj_footer endRefreshing];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        
    }  qyFiaHandler:^(NSError * _Nonnull error) {
        
        [self.scrollView.mj_header endRefreshing];
        [self.scrollView.mj_footer endRefreshing];
        
        
        
    } qyParm_endRefresh:^{
        [self.scrollView.mj_header endRefreshing];
        [self.scrollView.mj_footer endRefreshing];
        
    } showLoading:YES];
    
    
}

- (void)qyFunc_cilkActionWithType:(NSInteger)type {
    
    if (type == 2) {
        [self pushPrivateVC];
    } else {
        QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
        homePage.user_id = _qyParm_orderModel.user_id;
        [self.navigationController pushViewController:homePage animated:YES];
    }
}
- (void)pushPrivateVC {
    
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/call/strangerMsg" pamameters:@{@"toUserId":self.qyParm_orderModel.user_id} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSString *result = [NSString stringWithFormat:@"%@",data[@"result"]];
        NSString *msg = [NSString stringWithFormat:@"%@",responseObject[@"m"]];

        if ([result isEqualToString:@"1"]) {
            QYCLA_MessagePrivateChatDetailController *qyParm_chat = nil;
            for (UIViewController *vc in weakSelf.navigationController.viewControllers) {
                if ([vc isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
                    QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)vc;
                    if ([chat1.user_id isEqualToString:weakSelf.qyParm_orderModel.user_id]) {
                        qyParm_chat = chat1;
                        break;
                    }
                }
            }
            if (qyParm_chat) {
                [weakSelf.navigationController popToViewController:qyParm_chat animated:YES];
            } else {
                [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:weakSelf.qyParm_orderModel.user_id];
            }
        }else{
            [Toast showTipsViewWithString:msg];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } showLoading:true];
    

}


- (void)bottomViewcilkActionWithTypeTitle:(NSString *)title {
    kWeakObj(self);
    NSString *url = @"";



    
    if ([title isEqualToString:@"接单"]) {
        url = qyParm_MCOTechnicianOrderAccept;
    } else if ([title isEqualToString:@"取消订单"]){
        url = kHMD("technician/order/cancel");

        [self cancleData];
        return;
        
    } else if ([title isEqualToString:@"拒绝接单"]) {
        url = qyParm_MCOTechnicianOrderRefuse;
        [self pw_canleOrder];
        return;
    } else if ([title isEqualToString:@"立即服务"]) {
        url = qyParm_MCOTechnicianOrderSendStart;
    } else if ([title isEqualToString:@"同意服务"]) {
        url = qyParm_MCOTechnicianOrderAcceptStart;
    } else if ([title isEqualToString:@"拒绝服务"]) {
        url = qyParm_MCOTechnicianOrderRefuseStart;
    } else if ([title isEqualToString:@"同意退款"]) {
        url = qyParm_MCOTechnicianOrderAcceptRefund;
    } else if ([title isEqualToString:@"结果驳回"]) {
        url = kHMD("technician/order/rejectAccounting");
        
    } else if ([title isEqualToString:@"取消退款"]) {
        url = qyParm_MCOTechnicianOrderCancelRefund;
    } else if ([title isEqualToString:@"确认结果"]) {
        url = qyParm_MCOTechnicianOrderConfirmFinish;
    }  else if ([title isEqualToString:@"确认完成"]) {
        url = qyParm_MCOTechnicianOrderConfirmFinish;
        
        
        [QYCLA_YZEGlobalTool qyFunc_showTitle:nil content:@"您的订单小天使已点击完成陪伴，请您及时确认。若小天使未提供足够的陪伴时长，请及时联系客服反馈，若您未操作，则该订单将于7天后自动确认完成" leftTitle:@"先不确认" rightRititle:@"确认完成" rightAction:^{
            [self getUrl:qyParm_MCOTechnicianOrderConfirmFinish];
        }];
        
        return;
    } else if ([title isEqualToString:@"提交结果"]) {
        
        QYCLA_XZSubmitResultsVC *vc = [[QYCLA_XZSubmitResultsVC alloc] init];
        vc.qyParm_orderModel = _qyParm_orderModel;
        vc.qyParm_RefeshBack = ^{
            kStrongObj(self);
            [self initData];
        };
        [self.navigationController pushViewController:vc animated:YES];
        return;
    } else if ([title isEqualToString:@"拒绝退款"]) {
        
        QYCLA_XZRefundVC *vc = [[QYCLA_XZRefundVC alloc] init];
        vc.order_id = _qyParm_orderModel.order_id;
        vc.qyParm_RefeshBack = ^{
            kStrongObj(self);
            [self initData];
        };
        [self.navigationController pushViewController:vc animated:YES];
        return;
    } else if ([title isEqualToString:@"退款"] || [title isEqualToString:@"修改申请"]) {
        QYCLA_XZUserRefundVC *vc = [[QYCLA_XZUserRefundVC alloc] init];
        vc.qyParm_orderModel = _qyParm_orderModel;
        vc.qyParm_RefeshBack = ^{
            kStrongObj(self);
            [self initData];
        };
        [self.navigationController pushViewController:vc animated:YES];
        return;
    } else if ([title isEqualToString:@"待评价"]) {
        kStrongObj(self);
        
        QYCLA_NewEvaluationVC *vc = [[QYCLA_NewEvaluationVC alloc] init];
        vc.qyParm_orderModel = _qyParm_orderModel;
        vc.endRresh = ^{
            kStrongObj(self);
            [self initData];
        };
        [weakself presentPanModal:vc];
        
        return;
    } else if ([title isEqualToString:@"查看评价"]) {
        
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/viewOrderComment") pamameters:@{kHMD("order_id"): _qyParm_orderModel.order_id} qySucHandler:^(id  _Nonnull responseObject) {


            
            QYCLA_NewEvaluationVC *vc = [[QYCLA_NewEvaluationVC alloc] init];
            vc.qyParm_orderModel = _qyParm_orderModel;
            vc.allData = responseObject[@"d"];



            [weakself presentPanModal:vc];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
            
        } qyParm_endRefresh:^{
            
            
        } showLoading:YES];
        
        return;
    } else if ([title isEqualToString:@"申诉"]) {
        QYCLA_XZAppealVC *vc = [QYCLA_XZAppealVC new];
        vc.qyParm_orderModel = _qyParm_orderModel;
        vc.qyParm_RefeshBack = ^{
            kStrongObj(self);
            [self initData];
        };
        [self.navigationController pushViewController:vc animated:YES];
        return;
    } else if ([title isEqualToString:@"再下一单"]) {
        
        [QYCLA_YZEGlobalTool qyFunc_gotoTaskPlaceOrderByUserid:self.qyParm_orderModel.user_id WithSuccessHandler:^{
            kStrongObj(self);
            
            
            QYCLA_NewOrderVC *orderVC = [[QYCLA_NewOrderVC alloc] init];
            orderVC.qyParm_skillModel = [self getModel];
            [self presentPanModal:orderVC];
            
        }];
        
        return;
    }else if ([title isEqualToString:@"确认完成"]) {
        url = qyParm_MCOTechnicianOrderConfirmFinish;
    } else if ([title isEqualToString:@"陪伴完成"]) {
        url = kHMD("technician/order/accounting");

    } else if ([title isEqualToString:@"确认付款"]) {

        if ([QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.intValue < self.qyParm_orderModel.order_coin.intValue) {
            [self getUrl:kHMD("technician/order/payOrder")];

        } else {
            MJWeakSelf;
            QYCLA_ConfirmPayPopView *view = [[QYCLA_ConfirmPayPopView alloc] initChangeCoin:false];
            view.coinName = self.qyParm_orderModel.order_coin;
            view.sumBitAciton = ^{
                [self getUrl:kHMD("technician/order/payOrder")];

            };
            [view presentInView:nil];
        }
        return;
        
    } else if ([title isEqualToString:@"开始陪伴"]) {
        
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"请先和用户约定好陪伴时间，约定时间已到了再点击开始陪伴哦~" leftTitle:@"再等等" rightRititle:@"开始陪伴" rightAction:^{
            [self getUrl:qyParm_MCOTechnicianOrderSendStart];
        }];
        return;
    }
    
    [self getUrl:url];
}

- (void)pw_canleOrder {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_XZNew_TKURL pamameters:@{@"category":kHMD("technician_cancel")} qySucHandler:^(id  _Nonnull responseObject) {


        
        NSString *reason = responseObject[@"d"][kHMD("reason")];


        
        QYCLA_StringSeletdView *view = [QYCLA_StringSeletdView new];
        view.arr = [reason componentsSeparatedByString:@","];


        view.cilkAction = ^(NSString * _Nonnull text) {
            
            [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOTechnicianOrderRefuse pamameters:@{kHMD("order_id") : _qyParm_orderModel.order_id,kHMD("refuse_reason"):text} qySucHandler:^(id  _Nonnull responseObject) {


                
                [Toast showTipsViewWithString:@"提交成功~"];
                [self initData];
                
            } qyFiaHandler:^(NSError * _Nonnull error) {
                
            }];
            
        };
        [view presentInView:nil];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (YZESkillSharingCategoryUserModel *)getModel {
    YZESkillSharingCategoryUserModel *model = [YZESkillSharingCategoryUserModel new];
    model.technician_id = _qyParm_orderModel.technician_id;
    return model;
}

- (void)getUrl:(NSString *)url {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:@{kHMD("order_id") : _qyParm_orderModel.order_id} qySucHandler:^(id  _Nonnull responseObject) {

        
        if ([url isEqualToString:kHMD("technician/order/payOrder")]) {

            
            NSString *coin = responseObject[@"d"][kHMD("diff_coin")];



            
            if (coin.intValue > 0) {
                NSString *string = [NSString stringWithFormat:@"还需%@%@，是否去兑换？",responseObject[@"d"][@"diff_coin"],kCoinNameTechnician];
                
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:string leftTitle:@"取消" rightRititle:@"去兑换" rightAction:^{
                    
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

- (UIScrollView *)scrollView {
    if (!_scrollView) {
        _scrollView = [[UIScrollView alloc] init];
        [self.view addSubview:_scrollView];
        
        kWeakObj(self);
        self.scrollView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
            kStrongObj(self);
            [self initData];
        }];
        
        [_scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.mas_equalTo(kNavigationBarHeight);
        }];
    }
    return _scrollView;
}

- (void)qyFunc_back {
    
    __block BOOL isRoot = false;
    [self.navigationController.viewControllers enumerateObjectsUsingBlock:^(__kindof UIViewController * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if ([obj isKindOfClass:[QYCLA_XZOrderListBaseVC class]]) {
            [self.navigationController popToViewController:obj animated:YES];
            isRoot = YES;
        }
    }];
    
    
    if (!isRoot) {
        [self.navigationController popViewControllerAnimated:YES];
    }
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [[QYCLA_XZTimeCountdown qyFunc_sharedTime] stop];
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
        [self initData];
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
