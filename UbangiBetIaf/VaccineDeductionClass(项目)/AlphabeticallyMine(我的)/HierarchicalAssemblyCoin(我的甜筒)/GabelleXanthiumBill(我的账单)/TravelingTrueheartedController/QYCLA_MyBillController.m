
#import "QYCLA_MyBillController.h"
#import "QYCLA_MyBillCell.h"
#import "QYCLA_MyBillModel.h"
#import "QYCLA_CZHPopView.h"
#import "QYCLA_CustomButton.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_XZOrderDetailVC.h"
#import "QYCLA_OrderModel.h"

@interface YZEMyBillCatagoryModel : NSObject

@property (nonatomic, weak) NSString *title;


@end

@implementation YZEMyBillCatagoryModel


@end

@interface QYCLA_MyBillController ()<UITableViewDataSource, UITableViewDelegate,YZEMyBillCellDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_sortButton;
@property (nonatomic, copy) NSString *category;

@end

@implementation QYCLA_MyBillController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"我的账单";
    self.view.backgroundColor = kBackgroundColor;
    self.page = 1;
    self.category = kHMD("all");

    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    
    if (!kISTechnician) {
        [self eiliao_setUpNavigationBar];
    }
}

- (void)eiliao_setUpNavigationBar {
    
    QYCLA_CustomButton *qyParm_sortButton = [[QYCLA_CustomButton alloc] init];
    qyParm_sortButton.margin = kScaleWidth(6);
    qyParm_sortButton.qyParm_customType = YZECustomTypeTitleRightImageLeftCenter;
    [qyParm_sortButton setTitle:@"全部账单" forState:UIControlStateNormal];
    [qyParm_sortButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    [qyParm_sortButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("navigationBar_sort")] forState:UIControlStateNormal];

    qyParm_sortButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_sortButton addTarget:self action:@selector(qyFunc_sort) forControlEvents:UIControlEventTouchUpInside];

    UIBarButtonItem *sortItem = [[UIBarButtonItem alloc] initWithCustomView:qyParm_sortButton];
    self.qyParm_sortButton = qyParm_sortButton;
    
    self.gk_navRightBarButtonItem = sortItem;
    
}

- (void)qyFunc_sort {
    
    QYCLA_CZHPopView *popView = [QYCLA_CZHPopView czh_popUpWithPoint:CGPointMake( kScaleWidth(287.5), kNavigationBarHeight - 10)];
    
    [popView czh_addItemWithImageName:@"" title:@"全部" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        
        if ([self.category isEqualToString:kHMD("all")]) {



            return ;
        }
        
        self.category = kHMD("all");



        [self.qyParm_sortButton setTitle:@"全部账单" forState:UIControlStateNormal];
        
        self.page = 1;
        [self qyFunc_getData];
    }];
    [popView czh_addItemWithImageName:@"" title:@"收入" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        if ([self.category isEqualToString:kHMD("incr")]) {

            return ;
        }
        
        self.category = kHMD("incr");

        [self.qyParm_sortButton setTitle:@"收入账单" forState:UIControlStateNormal];
        
        self.page = 1;
        [self qyFunc_getData];
    }];
    [popView czh_addItemWithImageName:@"" title:@"支出" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        
        if ([self.category isEqualToString:@"desc"]) {

            return ;
        }
        
        self.category = @"desc";

        [self.qyParm_sortButton setTitle:@"支出账单" forState:UIControlStateNormal];
        
        self.page = 1;
        [self qyFunc_getData];
        
    }];
    [popView qyFunc_showView];
}



- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] init];
    self.qyParm_associatedScollView = tableView;
    tableView.backgroundColor = kBackgroundColor;
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorColor = kLineColor;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    tableView.tableFooterView = [UIView new];
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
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
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = self.category;



    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:self.qyParm_isTechnician?kHMD("user/profile/technicianCoinLog"): kHMD("user/profile/coinLog") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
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
            QYCLA_MyBillModel *model = [QYCLA_MyBillModel qyFunc_modelWithJson:dic];
            [self.dataSourceArray addObject:model];
        }

        [self.tableView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
       
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    }  qyFiaHandler:^(NSError * _Nonnull error) {
       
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

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return [QYCLA_MyBillCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyBillCell *cell = [QYCLA_MyBillCell qyFunc_cellWithTableView:tableView];
    QYCLA_MyBillModel *model = self.dataSourceArray[indexPath.row];
    [cell qyFunc_setCellDataWithModel:model :self.qyParm_isTechnician];
    cell.delegate = self;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_MyBillModel *model = self.dataSourceArray[indexPath.row];
    if (![model.show_detail_flg isEqualToString:@"Y"]) {

        return;
    }
    if (model.detailArray.count == 0) {
        [[RequestManager shareInstance] qyFunc_requestWithPath:self.qyParm_isTechnician?kHMD("user/profile/technicianCoinLogDetail"): kHMD("user/profile/coinLogDetail") pamameters:@{kHMD("log_id"):model.log_id} qySucHandler:^(id  _Nonnull responseObject) {
            model.detailArray = [NSArray yy_modelArrayWithClass:[YZEMyBillLogDetailModel class] json:[[responseObject objectForKey:@"d"]objectForKey:@"list"]];

            model.showBtnSelected = !model.showBtnSelected;
            [tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        } showLoading:true];
    }else{
        model.showBtnSelected = !model.showBtnSelected;
        [tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    }
}

- (void)qyFunc_myBillCellDidPushWithType:(BillCellTargetType)type withParmId:(NSString *)pramId{
    switch (type) {
        case BillCellTargetToRoom:
        {
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:pramId room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel * _Nonnull qyParm_baseModel) {

            }];
        }
            break;
        case BillCellTargetToProfile:
        {
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: pramId];
        }
            break;
        case BillCellTargetToTechnician_order:
        {
            QYCLA_XZOrderDetailVC *vc = [[QYCLA_XZOrderDetailVC alloc] init];
            QYCLA_OrderModel *model = [QYCLA_OrderModel new];
            model.order_id = pramId;
            vc.qyParm_orderModel = model;
            vc.qyParm_vcType = self.qyParm_isTechnician?XZOrderDetailVCTypePayOrder:XZOrderDetailVCTypeGetOrder;
            [self.navigationController pushViewController:vc animated:YES];
        }
            break;
        default:
            break;
    }

}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
