//
//  QYCLA_LoveRankViewController.m
//  QYPUCT
//
//  Created by mac on 2023/9/21.
//  Copyright © 2023 xuegao. All rights reserved.
//
#define ROW_HEIGHT  kScaleWidth(130)

#import "QYCLA_LoveRankViewController.h"
#import "QYCLA_LoveRankTableCell.h"

@interface QYCLA_LoveRankViewController ()<UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@end

@implementation QYCLA_LoveRankViewController

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self qyFunc_setUpTableView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
}

- (void)qyFunc_setUpTableView{
    
    
    UIView *bgView = [[UIView alloc] init];
    bgView.backgroundColor = kWhiteColor;
    bgView.frame = CGRectMake(0, kNavigationBarHeight, kWidth, kHeight - kNavigationBarHeight);
    [self.view addSubview:bgView];
    [bgView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft|UIRectCornerTopRight) cornerRadius:kScaleWidth(24)];
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.rowHeight = ROW_HEIGHT;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [bgView addSubview:tableView];
    self.tableView = tableView;
    
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(16));
        make.left.right.bottom.offset(0);
    }];
}


- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
       
        [self qyFunc_getData];
    }];
    
 
}

- (void)qyFunc_getData {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];


    if (self.room_id.isNotBlank) {
        parameters[@"room_id"] = self.room_id;
//        if ([self.room_id isEqualToString:@"0"]) {
//            parameters[@"day"] = @"0";
//        }


    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/rank/loveRankingList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *list = [data valueForKey:kHMD("rows")];

                
        [self.dataSourceArray removeAllObjects];
        

        for (NSInteger i = 0; i < list.count; i++) {

            QYCLA_VoiceRoomLoveRankModel *rank = [QYCLA_VoiceRoomLoveRankModel qyFunc_modelWithJson:list[i]];
            
            [self.dataSourceArray addObject:rank];
        }
        
        [self.tableView reloadData];
        
        [self.view setNeedsLayout];
        [self.view layoutIfNeeded];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
        [self.tableView.mj_header endRefreshing];
        
    } showLoading:NO];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_LoveRankTableCell *cell = [QYCLA_LoveRankTableCell qyFunc_cellWithTableView:tableView];
    cell.dataModel = self.dataSourceArray[indexPath.row];
    return cell;
}

- (UIView *)listView{
    return self.view;
}

@end
