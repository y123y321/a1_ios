
#import "QYCLA_MyEarningController.h"
#import "QYCLA_MyEarningHeaderView.h"
#import "QYCLA_MyEarningCell.h"
#import "QYCLA_MyEarningModel.h"
#import "QYCLA_MyGiftEarningController.h"
#import "QYCLA_WithdrawRecordController.h"
#import "QYCLA_MyShareEarningController.h"
#import "QYCLA_WebBaseController.h"
@interface QYCLA_MyEarningController ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) QYCLA_MyEarningHeaderView *qyParm_headerView;
@end

@implementation QYCLA_MyEarningController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.gk_navTitle = [NSString stringWithFormat:@"我的%@", kDotName];
    self.view.backgroundColor = kColor(0xffffff);
    
    [self qyFunc_setNavigationBar];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
}

- (void)qyFunc_setNavigationBar {
    UIBarButtonItem *dotItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_dot) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:[NSString stringWithFormat:@"%@说明", kDotName]];
    self.gk_navRightBarButtonItem = dotItem;
    
}

- (void)qyFunc_dot {
    
    QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
    qyParm_web.gk_navTitle = [NSString stringWithFormat:@"%@说明", kDotName];
    qyParm_web.url = [qyParm_MCODotPtotocol qyFunc_returnWebUrl];
    [self.navigationController pushViewController:qyParm_web animated:YES];
}

- (void)qyFunc_setUpView {
    
    QYCLA_MyEarningHeaderView *qyParm_headerView = [[QYCLA_MyEarningHeaderView alloc] init];
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.bounces = NO;
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.rowHeight = kScaleWidth(136);
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
}

- (void)qyFunc_getData {
    
    [self.dataSourceArray removeAllObjects];
    
    kWeakObj(self);
    
    QYCLA_MyEarningModel *gift = [[QYCLA_MyEarningModel alloc] init];
    gift.type = YZEMyEarningGift;
    gift.imageName = kHMD("my_earning_background_gift");

    gift.title = [NSString stringWithFormat:@"礼物%@", kDotName];
    gift.subTitle = [NSString stringWithFormat:@"%.2f%@", [[QYCLA_UserDefaults qyFunc_getUserModel].user_dot floatValue], kDotName];;
    
    gift.clickHandler = ^(NSIndexPath *indexPath) {
        kStrongObj(self);
        
        [self qyFunc_updateGiftWithIndexPath:indexPath];
    };
    
    
   
    
    [self.dataSourceArray addObject:gift];
    
    
    if (!YZEISEXAMIN) {
        
        QYCLA_MyEarningModel *share = [[QYCLA_MyEarningModel alloc] init];
        share.type = YZEMyEarningShare;
        share.imageName = kHMD("my_earning_background_share");

        share.title = [NSString stringWithFormat:@"推广%@", kDotName];
        share.subTitle = [NSString stringWithFormat:@"%.2f%@", [[QYCLA_UserDefaults qyFunc_getUserModel].user_cash floatValue], kDotName];;
        share.clickHandler = ^(NSIndexPath *indexPath) {
            kStrongObj(self);
            
            [self qyFunc_updateShareWithIndexPath:indexPath];
        };
        
        [self.dataSourceArray addObject:share];
        
        QYCLA_MyEarningModel *withdraw = [[QYCLA_MyEarningModel alloc] init];
        withdraw.type = YZEMyEarningWithdraw;
        withdraw.imageName = kHMD("my_earning_background_withdraw");

        withdraw.title = @"提现记录";
        withdraw.clickHandler = ^(NSIndexPath *indexPath) {
            kStrongObj(self);
            QYCLA_WithdrawRecordController * record = [[QYCLA_WithdrawRecordController alloc] init];
            [self.navigationController pushViewController:record animated:YES];
            
        };
        
        [self.dataSourceArray addObject:withdraw];
    }
    
    
   
  
    
    
    
    [self.tableView reloadData];
    
}

- (void)qyFunc_updateGiftWithIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyGiftEarningController *giftVc = [[QYCLA_MyGiftEarningController alloc] init];
    [self.navigationController pushViewController:giftVc animated:YES];
    kWeakObj(self);
    giftVc.qyParm_updateHandler = ^{
        kStrongObj(self);
        
        QYCLA_MyEarningModel *gift = self.dataSourceArray[indexPath.row];
        gift.subTitle = [NSString stringWithFormat:@"%.2f%@", [[QYCLA_UserDefaults qyFunc_getUserModel].user_dot floatValue], kDotName];
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        
        [self.qyParm_headerView qyFunc_updateEaring];
    };
    
}

- (void)qyFunc_updateShareWithIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyShareEarningController *shareVc = [[QYCLA_MyShareEarningController alloc] init];
    [self.navigationController pushViewController:shareVc animated:YES];
    kWeakObj(self);
    shareVc.qyParm_updateHandler = ^{
        kStrongObj(self);
        
        QYCLA_MyEarningModel *share = self.dataSourceArray[indexPath.row];
        share.subTitle = [NSString stringWithFormat:@"%.2f%@", [[QYCLA_UserDefaults qyFunc_getUserModel].user_cash floatValue], kDotName];
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        
        [self.qyParm_headerView qyFunc_updateEaring];
    };
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyEarningCell *cell = [QYCLA_MyEarningCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_MyEarningModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyEarningModel *model = self.dataSourceArray[indexPath.row];
    
    if (model.clickHandler) {
        model.clickHandler(indexPath);
    }
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat headerViewX = self.view.bounds.origin.x;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.view.width;
    CGFloat qyParm_headerViewH = kScaleWidth(90);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    CGFloat tableViewX = headerViewX;
    CGFloat tableViewY = self.qyParm_headerView.bottom;
    CGFloat tableViewW = headerViewW;
    CGFloat tableViewH = self.view.height - tableViewY;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
