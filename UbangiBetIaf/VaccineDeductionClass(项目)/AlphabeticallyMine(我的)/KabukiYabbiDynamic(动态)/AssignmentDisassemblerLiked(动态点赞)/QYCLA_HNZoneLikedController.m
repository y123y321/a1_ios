
#import "QYCLA_HNZoneLikedController.h"
#import "QYCLA_HNZoneLikedCell.h"
#import "HNZoneDetailModel.h"

@interface QYCLA_HNZoneLikedController ()
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) NSMutableArray *qyParm_likedArray;
@property (nonatomic, strong) UILabel *qyParm_footerLabel;

@end

@implementation QYCLA_HNZoneLikedController


- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    self.view.backgroundColor = kColor(0xffffff);
    self.tableView.rowHeight = kScaleWidth(72);
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    [self hn_createRefresh];
    
    [self qyFunc_getData];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];
}

- (void)qyFunc_followTimelineWithModel:(HNZoneDetailLikeModel *)detailLikeModel {

    HNZoneLikedModel *qyParm_addModel;
    for (HNZoneLikedModel *model in self.qyParm_likedArray) {
        
        if ([model.user_id isEqualToString:detailLikeModel.user_id]) {
            qyParm_addModel = model;
            continue;
        }
    }
    
    if (qyParm_addModel == nil) {
        qyParm_addModel = [[HNZoneLikedModel alloc] init];
        qyParm_addModel.user_id = detailLikeModel.user_id;
        qyParm_addModel.user_avatar = detailLikeModel.user_avatar;
        qyParm_addModel.user_nickname = detailLikeModel.user_nickname;
        
        [self.qyParm_likedArray insertObject:qyParm_addModel atIndex:0];
    } else {
        [self.qyParm_likedArray removeObject:qyParm_addModel];
        
        [self.qyParm_likedArray insertObject:qyParm_addModel atIndex:0];
    }
    [self.tableView reloadData];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];

}
- (void)qyFunc_unFollowTimelineWithModel:(HNZoneDetailLikeModel *)detailLikeModel {
    
    HNZoneLikedModel *removeModel;
    for (HNZoneLikedModel *model in self.qyParm_likedArray) {
        
        if ([model.user_id isEqualToString:detailLikeModel.user_id]) {
            removeModel = model;
            continue;
        }
    }
    
    if (removeModel != nil) {
        [self.qyParm_likedArray removeObject:removeModel];
    }
    
    [self.tableView reloadData];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];
}

- (void)hn_createRefresh {
    
    kWeakObj(self);
    

    
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        
        self.page++;
        [self qyFunc_getData];
    }];
}
- (void)qyFunc_beginHeaderRefresh {
        self.page = 1;

        [self qyFunc_getData];
}


- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("posts_id")] = self.qyParm_posts_id;


    parameters[kHMD("pagesize")] = @"10";




    parameters[@"page"] = @(self.page);


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/likeList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dataDic = [responseObject valueForKey:@"d"];




        
        NSInteger pagetotal = [[dataDic valueForKey:kHMD("pagetotal")] integerValue];

        
        NSArray *array = [dataDic valueForKey:kHMD("items")];

        
        
        
        
        if (self.page == 1) {
            [self.qyParm_likedArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
            
            if (self.qyParm_endHeaderRefreshCallback) {
                self.qyParm_endHeaderRefreshCallback();
            }
        }
        
        for (NSDictionary *dic in array) {
            
            HNZoneLikedModel *qyParm_likedModel = [HNZoneLikedModel qyFunc_modelWithJson:dic];
            
            [self.qyParm_likedArray addObject:qyParm_likedModel];
            
        }
        
        [self.tableView reloadData];
        
        
        
        if (self.page >= pagetotal) {
            self.tableView.mj_footer.hidden = YES;
            
            if (self.qyParm_likedArray.count > 0) {
                self.tableView.tableFooterView = self.qyParm_footerLabel;
            } else {
                self.tableView.tableFooterView = nil;
            }
            
        } else {
            self.tableView.mj_footer.hidden = NO;
            self.tableView.tableFooterView = nil;
        }
        [self hn_showEmptyStatusWithNetworkStatus:YES];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [self hn_showEmptyStatusWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self hn_showEmptyStatusWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
    

}


- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.qyParm_likedArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    
    return self.qyParm_likedArray.count;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNZoneLikedCell *cell = [QYCLA_HNZoneLikedCell qyFunc_createCellWithTableView:tableView];
    
    HNZoneLikedModel *layout = self.qyParm_likedArray[indexPath.row];
    
    [cell qyFunc_setCellWithData:layout];
    
    kWeakObj(self);
    cell.qyParm_avatarHandler = ^(HNZoneLikedModel * _Nonnull qyParm_likedModel) {
        kStrongObj(self);
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: qyParm_likedModel.user_id];

        
    };
    
    return cell;
    
}



- (NSMutableArray *)qyParm_likedArray {
    
    if (!_qyParm_likedArray) {
        _qyParm_likedArray = [NSMutableArray array];
    }
    
    return _qyParm_likedArray;
}

- (UILabel *)qyParm_footerLabel {
    
    if (!_qyParm_footerLabel) {
        _qyParm_footerLabel = [[UILabel alloc] init];
        _qyParm_footerLabel.frame = CGRectMake(0, 0, self.view.width, kScaleWidth(40));
        _qyParm_footerLabel.textColor = kTitleColor999;
        _qyParm_footerLabel.font = kGlobelRegularFont(12);
        _qyParm_footerLabel.textAlignment = NSTextAlignmentCenter;
        _qyParm_footerLabel.text = @"已经显示完毕";
    }
    return _qyParm_footerLabel;
}

@end
