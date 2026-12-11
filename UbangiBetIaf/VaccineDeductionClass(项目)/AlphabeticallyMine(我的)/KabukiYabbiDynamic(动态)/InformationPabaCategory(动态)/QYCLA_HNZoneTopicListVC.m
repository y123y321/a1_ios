//
//  QYCLA_HNZoneTopicListVC.m
//  QYPUCT
//
//  Created by xgy on 16/12/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_HNZoneTopicListVC.h"
#import "QYCLA_HNZoneTopicListCell.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_TopicListVC.h"

@interface QYCLA_HNZoneTopicListVC ()

@property (nonatomic, strong) NSMutableArray *dataSource;


@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, copy) void (^qyParm_refreshEndHandler)();

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@end

@implementation QYCLA_HNZoneTopicListVC

- (void)viewToTop {
    [self.tableView scrollToTop];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.dataSource = [NSMutableArray array];
    self.view.backgroundColor = [UIColor clearColor];

    self.qyParm_associatedScollView = self.tableView;
    [self.view addSubview:self.tableView];

    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.mas_equalTo(UIEdgeInsetsZero);
    }];
    [self hn_showEmptyStatusWithNetworkStatus:YES];
    
    [self qyFunc_getData];
        

}


- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    self.page = 1;
    [self qyFunc_getData];
}


- (void)qyFunc_updateNewestData {
    self.page = 1;
    [self qyFunc_getData];
}

- (void)touchAll {
    
    QYCLA_TopicListVC *vc = [[QYCLA_TopicListVC alloc] init];

    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];

}

- (void)qyFunc_getData {
    

    MJWeakSelf;
    [QYCLA_TagViewModel GetDynamicSuccessHandler:^(NSArray * _Nonnull arrData) {
        [weakSelf.dataSource removeAllObjects];
        
        if(arrData.count > 8){
            [weakSelf.dataSource addObjectsFromArray:[arrData objectsAtIndexes:[NSIndexSet indexSetWithIndexesInRange:NSMakeRange(0, 8)]]];
            UIButton *but = [UIButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(14) title:@"【查看往期话题】"];
            [but addTarget:self action:@selector(touchAll) forControlEvents:UIControlEventTouchUpInside];
            UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 40)];
            [view addSubview:but];
            but.whc_Center(0, 0);
            weakSelf.tableView.tableFooterView = view;
        }else{
            [weakSelf.dataSource addObjectsFromArray:arrData];
            weakSelf.tableView.tableFooterView = [UIView new];
        }
        [weakSelf.tableView reloadData];
        
        [weakSelf.tableView.mj_header endRefreshing];
        [self hn_showEmptyStatusWithNetworkStatus:YES];
        
        if (self.qyParm_refreshEndHandler) {
            self.qyParm_refreshEndHandler();
        }

    }];

}



- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSource.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}



- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return self.dataSource.count;
    
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNZoneTopicListCell *cell = [QYCLA_HNZoneTopicListCell qyFunc_createCellWithTableView:tableView];
    
    
    cell.model = self.dataSource[indexPath.row];


    
    return cell;
    
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    XZTagModel *model = self.dataSource[indexPath.row];
    
    QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
    vc.qyParm_tag_id = model.short_posts_tag_id;

    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return [QYCLA_HNZoneTopicListCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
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


- (UITableView *)tableView{
    if (!_tableView) {
        
        UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
        [tableView qyFunc_contentInsetAdjustmentBehavior];
        tableView.dataSource = self;
        tableView.delegate = self;
        tableView.backgroundColor = [UIColor clearColor];
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        
        tableView.tableFooterView = [[UIView alloc] init];
        
        
        kWeakObj(self);
        
        tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
            
            kStrongObj(self);
            self.page = 1;
            [self qyFunc_getData];
            
        }];

//        tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
//            kStrongObj(self);
//
//            self.page++;
//            [self qyFunc_getData];
//
//        }];

        
        _tableView = tableView;

    }
    return _tableView;
}


@end
