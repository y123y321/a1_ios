
#import "QYCLA_HNZoneGiftController.h"
#import "QYCLA_HNZoneGiftCell.h"

@interface QYCLA_HNZoneGiftController ()
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) NSMutableArray *qyParm_giftArray;
@property (nonatomic, strong) UILabel *qyParm_footerLabel;
@end

@implementation QYCLA_HNZoneGiftController



- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    self.view.backgroundColor = kColor(0xffffff);
    self.tableView.rowHeight = kScaleWidth(100);;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    [self hn_createRefresh];
    
    [self qyFunc_getData];
    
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



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/giftList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dataDic = [responseObject valueForKey:@"d"];




        
        NSInteger pagetotal = [[dataDic valueForKey:kHMD("pagetotal")] integerValue];

        
        
        
        NSArray *array = [dataDic valueForKey:kHMD("items")];


        
        if (self.page == 1) {
            [self.qyParm_giftArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
            
            if (self.qyParm_endHeaderRefreshCallback) {
                self.qyParm_endHeaderRefreshCallback();
            }
            
        }
        
        for (NSDictionary *dic in array) {
            
            HNZoneGiftModel *qyParm_zoneModel = [HNZoneGiftModel qyFunc_modelWithJson:dic];
            
            QYCLA_HNZoneGiftLayout *layout = [[QYCLA_HNZoneGiftLayout alloc] init];
            
            [layout qyFunc_layoutWithGiftModel:qyParm_zoneModel];
            
            [self.qyParm_giftArray addObject:layout];
            
        }
        
        [self.tableView reloadData];
    
        if (self.page >= pagetotal) {
            self.tableView.mj_footer.hidden = YES;
            
            if (self.qyParm_giftArray.count > 0) {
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
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
   
}


- (void)qyFunc_addGiftWithLayout:(QYCLA_HNZoneGiftLayout *)layout {
    
    [self.qyParm_giftArray insertObject:layout atIndex:0];
    
    [self.tableView reloadData];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];
    
}


- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.qyParm_giftArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    
    return self.qyParm_giftArray.count;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNZoneGiftCell *cell = [QYCLA_HNZoneGiftCell qyFunc_createCellWithTableView:tableView];
    
    QYCLA_HNZoneGiftLayout *layout = self.qyParm_giftArray[indexPath.row];

    [cell qyFunc_setCellWithLayout:layout];
    
    kWeakObj(self);
    cell.qyParm_avatarHandler = ^(QYCLA_HNZoneGiftLayout * _Nonnull layout) {
        kStrongObj(self);
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: layout.qyParm_giftModel.user_id];

    };

    return cell;
    
}






- (NSMutableArray *)qyParm_giftArray {
    
    if (!_qyParm_giftArray) {
        _qyParm_giftArray = [NSMutableArray array];
    }
    
    return _qyParm_giftArray;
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
