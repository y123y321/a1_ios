//
//  QYCLA_GuardRankViewController.m
//  QYPUCT
//
//  Created by mac on 2023/9/21.
//  Copyright © 2023 xuegao. All rights reserved.
//
#define ROW_HEIGHT  kScaleWidth(95)
#import "QYCLA_GuardRankViewController.h"
#import "QYCLA_GuardRankTableCell.h"

@interface QYCLA_GuardRankViewController ()<UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, weak) BaseTableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;


@property (nonatomic, strong) QYCLA_GuardRankTableCell *topCell;


@end

@implementation QYCLA_GuardRankViewController

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self qyFunc_setUpTableView];
    [self qyFunc_getData];
}

- (void)qyFunc_setUpTableView{
    UIView *backGroundView = [[UIView alloc] init];
    backGroundView.backgroundColor = kWhiteColor;
    backGroundView.size = CGSizeMake(kWidth, kHeight - kNavigationBarHeight - ROW_HEIGHT - kScaleWidth(10));
    [backGroundView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(24)];
    
    
    BaseTableView *tableView = [[BaseTableView alloc] init];
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.rowHeight = ROW_HEIGHT;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.backgroundColor = [UIColor clearColor];
    self.tableView = tableView;

    
    self.topCell  = [QYCLA_GuardRankTableCell qyFunc_cellWithTableView:tableView];
    [self.view addSubview:self.topCell];
    
    [self.topCell mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.offset(0);
        make.height.offset(ROW_HEIGHT);
        make.top.offset(kNavigationBarHeight);
    }];
    
   
    [self.view addSubview:backGroundView];
    [backGroundView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.offset(0);
        make.top.equalTo(self.topCell.mas_bottom).offset(kScaleWidth(10));
    }];

    [backGroundView addSubview:tableView];
    
    
    kWeakObj(self);
    [self.tableView addHeaderRefreshingBlock:^{
        kStrongObj(self);
        [self qyFunc_getData];
    }];
    
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(10));
        make.bottom.left.right.offset(0);
    }];
    

}




- (void)qyFunc_getData {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];


    if (self.room_id.isNotBlank) {
        parameters[@"room_id"] = self.room_id;
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/rank/guardRankingList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [data valueForKey:kHMD("rows")];
        [self.dataSourceArray removeAllObjects];
        
        if (list.count > 0) {
            
        
                for (NSInteger i = 0; i < list.count; i++) {
                    
                    QYCLA_VoiceRoomGuardRankModel *rank = [QYCLA_VoiceRoomGuardRankModel qyFunc_modelWithJson:list[i]];
                    rank.rankIndex = i + 1;
                    if (i==0) {
                        [self.topCell setDataModel:rank];
                    }else{
                        [self.dataSourceArray addObject:rank];
                    }
                }
        }
        
        self.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [self.tableView reloadData];
        
        [self.view setNeedsLayout];
        [self.view layoutIfNeeded];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        self.tableView.emptyViewStatus = EmptyViewStatusError;
        [self.tableView reloadData];
    } qyParm_endRefresh:^{
        
        [self.tableView endHeaderRefresh];

    } showLoading:NO];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_GuardRankTableCell *cell = [QYCLA_GuardRankTableCell qyFunc_cellWithTableView:tableView];
    [cell setDataModel:self.dataSourceArray[indexPath.row]];
    return cell;
}

@end
