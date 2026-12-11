
#import "QYCLA_MyEarningDetailVC.h"

#import "QYCLA_MyEarningDetailCell.h"
#import "QYCLA_MyGiftEarningModel.h"
#import "QYCLA_MyEarningSectionView.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_XZOrderDetailVC.h"
#import "QYCLA_OrderModel.h"

@interface QYCLA_MyEarningDetailVC ()<UITableViewDataSource, UITableViewDelegate,YZEMyBillCellDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, copy) void (^qyParm_refreshEndHandler)(void);
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@end

@implementation QYCLA_MyEarningDetailVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    self.view.backgroundColor = kBackgroundColor;
    [self qyFunc_setUpView];
    [self qyFunc_setUpRefresh];
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    [self qyFunc_getData];
}

- (void)qyFunc_setUpView {
    UITableView *tableView = [[UITableView alloc] init];
    self.qyParm_associatedScollView = tableView;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.bounces = YES;
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorColor = kLineColor;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    [tableView whc_AutoSize:0 top:1 right:0 bottom:0];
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
- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    self.page = 1;
    [self qyFunc_getData];
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = kHMD("all");




    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    [[RequestManager shareInstance] qyFunc_requestWithPath:self.qyParm_isFrozen?kHMD("user/profile/userFrozenDotLog"):kHMD("user/profile/dotLog") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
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
     
            QYCLA_MyGiftEarningModel *model = [QYCLA_MyGiftEarningModel qyFunc_modelWithJson:dic];
        
            [self.dataSourceArray addObject:model];
            
        }
        
        [self.tableView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        if (self.qyParm_refreshEndHandler) {
            self.qyParm_refreshEndHandler();
        }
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
    return [QYCLA_MyEarningDetailCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyEarningDetailCell *cell = [QYCLA_MyEarningDetailCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_MyGiftEarningModel *model = self.dataSourceArray[indexPath.row];
    if (self.qyParm_isFrozen) {
        model.category_id = 9;
    }
    [cell qyFunc_setCellDataWithModel:model];
    cell.delegate = self;
    return cell;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_MyGiftEarningModel *model = self.dataSourceArray[indexPath.row];
    if (![model.show_detail_flg isEqualToString:@"Y"]) {




        return;
    }
    if (model.detailArray.count == 0) {
        [[RequestManager shareInstance] qyFunc_requestWithPath:self.qyParm_isFrozen?kHMD("user/profile/userFrozenDotDetail"): kHMD("user/profile/dotLogDetail") pamameters:@{kHMD("log_id"):model.log_id} qySucHandler:^(id  _Nonnull responseObject) {

            model.detailArray = [NSArray yy_modelArrayWithClass:[YZEMyBillLogDetailModel class] json:[[responseObject objectForKey:@"d"]objectForKey:@"list"]];




            model.showBtnSelected = !model.showBtnSelected;
            [tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        } showLoading:false];
    }else{
        model.showBtnSelected = !model.showBtnSelected;
        [tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    }
}

- (void)qyFunc_myBillCellDidPushWithType:(BillCellTargetType)type withParmId:(NSString *)pramId{
    UIViewController *navVC = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    switch (type) {
        case BillCellTargetToRoom:
        {
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:navVC inviteUserId:@"" room_id:pramId room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel * _Nonnull qyParm_baseModel) {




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
            vc.qyParm_vcType = XZOrderDetailVCTypeGetOrder;
            [navVC.navigationController pushViewController:vc animated:YES];
        }
            break;
        default:
            break;
    }

}




- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}



- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}



- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
