//
//  QYCLA_MyTixianDetailVC.m
//  QYPUCT
//
//  Created by xgy on 7/11/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_MyTixianDetailVC.h"

#import "QYCLA_MyTixianDetailCell.h"
#import "QYCLA_MyGiftEarningModel.h"
#import "WHC_AutoLayout.h"




@interface QYCLA_MyTixianDetailVC ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, copy) void (^qyParm_refreshEndHandler)(void);
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@end

@implementation QYCLA_MyTixianDetailVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"提现记录";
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
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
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
- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    self.page = 1;
    [self qyFunc_getData];
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = @"all";

    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/withdraw/log" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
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
     
            QYCLA_MyGiftEarningTixianModel *model = [QYCLA_MyGiftEarningTixianModel qyFunc_modelWithJson:dic];
        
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
    return [QYCLA_MyTixianDetailCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyTixianDetailCell *cell = [QYCLA_MyTixianDetailCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_MyGiftEarningTixianModel *model = self.dataSourceArray[indexPath.row];
    [cell qyFunc_setCellDataWithModel:model];
    return cell;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
//    QYCLA_MyGiftEarningModel *model = self.dataSourceArray[indexPath.row];
        [tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end

