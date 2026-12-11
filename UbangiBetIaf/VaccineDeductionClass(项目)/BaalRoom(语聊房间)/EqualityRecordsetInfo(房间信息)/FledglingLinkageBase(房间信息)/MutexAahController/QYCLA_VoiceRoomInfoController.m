

#import "QYCLA_VoiceRoomInfoController.h"
#import "QYCLA_SetRoomController.h"
#import "QYCLA_VoiceRoomInfoHeaderView.h"
#import "QYCLA_VoiceRoomInfoListCell.h"
#import "QYCLA_VoiceRoomBlackController.h"
#import "QYCLA_VoiceRoomAdminController.h"
#import "QYCLA_VoiceRoomCardView.h"
#import "QYCLA_RoomBackgroundImageview.h"
@interface QYCLA_VoiceRoomInfoController ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) QYCLA_RoomBackgroundImageview *qyParm_backgroundImageView;
@property (nonatomic, strong) QYCLA_VoiceRoomInfoHeaderView *qyParm_headerView;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@end

@implementation QYCLA_VoiceRoomInfoController


- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"房间信息";
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;

    [self eiliao_setUpNavigationBar];
    [self qyFunc_addBackground];
    [self qyFunc_setUpView];
    [self qyFunc_addRouter];
    [self qyFunc_addNotification];
    
    [self qyFunc_getData];

}

- (void)qyFunc_addNotification {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomCancelAdmin:) name:qyParm_MCORoomCancelAdminNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomCancelBlack:) name:qyParm_MCORoomCancelBlackNotification object:nil];
 
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_update) name:qyParm_MCORoomInfoNotification object:nil];
}

- (void)setQyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    _qyParm_baseModel = qyParm_baseModel;
    self.qyParm_headerView.qyParm_baseModel = qyParm_baseModel;
    self.qyParm_headerView.qyParm_isLive = [qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive];
}
- (void)qyFunc_addRouter {
    
    kWeakObj(self);
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomInfoAddAdminRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
        QYCLA_VoiceRoomAdminController *admin = [[QYCLA_VoiceRoomAdminController alloc] init];
        admin.qyParm_baseModel = self.qyParm_baseModel;
        [self.navigationController pushViewController:admin animated:YES];
        
        admin.qyParm_updateHandler = ^{
            [self qyFunc_getData];
        };
        
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomInfoAddBlackRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
        QYCLA_VoiceRoomBlackController *black = [[QYCLA_VoiceRoomBlackController alloc] init];
        black.qyParm_baseModel = self.qyParm_baseModel;
        [self.navigationController pushViewController:black animated:YES];
        
        black.qyParm_updateHandler = ^{
            [self qyFunc_getData];
        };
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomInfoViewUserRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
        NSDictionary *info = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [info valueForKey:@"user_id"];



        
        QYCLA_VoiceRoomCardView *cardView = [[QYCLA_VoiceRoomCardView alloc] initWithFrame:self.view.bounds];
        [cardView qyFunc_setViewDataWithModel:self.qyParm_baseModel data:info];
        [self.view addSubview:cardView];
        
    }];
    
    
}


- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/info") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        [self.dataSourceArray removeAllObjects];
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        QYCLA_VoiceRoomInfoModel *qyParm_infoModel = [QYCLA_VoiceRoomInfoModel qyFunc_modelWithJson:data];
        
        [self.qyParm_headerView qyFunc_setViewDataWithModel:qyParm_infoModel];
        
        NSMutableArray *ownerArray = [NSMutableArray array];
        [ownerArray addObject:qyParm_infoModel.owner];
        
        YZEVoiceRoomInfoListModel *ownerListModel = [[YZEVoiceRoomInfoListModel alloc] init];
        ownerListModel.qyParm_listArray = ownerArray;
        ownerListModel.type = YZEVoiceRoomInfoListOwner;
        
        [self.dataSourceArray addObject:ownerListModel];
        
        
        NSMutableArray *adminArray = [NSMutableArray array];
        [adminArray addObjectsFromArray:qyParm_infoModel.admin_list];
  
        if (self.qyParm_baseModel.roleType == YZEUserRoleOwner || self.qyParm_baseModel.roleType == YZEUserRoleSuperAdmin) {
            
            YZEVoiceRoomInfoUserModel *qyParm_addModel = [[YZEVoiceRoomInfoUserModel alloc] init];
            qyParm_addModel.is_add = YES;
            
            [adminArray addObject:qyParm_addModel];
            
        }

        
        if (adminArray.count > 0) {
            
            YZEVoiceRoomInfoListModel *adminListModel = [[YZEVoiceRoomInfoListModel alloc] init];
            adminListModel.qyParm_listArray = adminArray;
            adminListModel.type = YZEVoiceRoomInfoListAdmin;
            
            [self.dataSourceArray addObject:adminListModel];
        }
 
        if (self.qyParm_baseModel.roleType != YZEUserRoleNormal) {
            
            
            NSMutableArray *blackArray = [NSMutableArray array];
            [blackArray addObjectsFromArray:qyParm_infoModel.black_list];
            
            YZEVoiceRoomInfoUserModel *qyParm_addModel = [[YZEVoiceRoomInfoUserModel alloc] init];
            qyParm_addModel.is_add = YES;
            
            [blackArray addObject:qyParm_addModel];
            
            if (blackArray.count > 0) {
                YZEVoiceRoomInfoListModel *blackListModel = [[YZEVoiceRoomInfoListModel alloc] init];
                blackListModel.qyParm_listArray = blackArray;
                blackListModel.type = YZEVoiceRoomInfoListBlack;
                
                [self.dataSourceArray addObject:blackListModel];
            }
        }
        [self.tableView reloadData];
        [self.view setNeedsLayout];
        [self.view layoutIfNeeded];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];

}

- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:tableView];
    self.tableView = tableView;
    tableView.tableHeaderView = self.qyParm_headerView;
    
    [self.qyParm_backgroundImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    CGFloat templeY = kNavigationBarHeight;
    if (!kIsiPhoneX && kStatusBarHeight > 20) {
        templeY = kNavigationBarHeight - 20;
    }
    
    self.tableView.contentInset = UIEdgeInsetsMake(templeY, 0, 0, 0);
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.view.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(120);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    self.tableView.tableHeaderView = self.qyParm_headerView;
    
}
- (QYCLA_VoiceRoomInfoHeaderView *)qyParm_headerView{
    if (!_qyParm_headerView) {
        QYCLA_VoiceRoomInfoHeaderView *qyParm_headerView = [[QYCLA_VoiceRoomInfoHeaderView alloc] init];
        _qyParm_headerView = qyParm_headerView;
    }
    return _qyParm_headerView;
}

- (void)qyFunc_addBackground {
    
    
    QYCLA_RoomBackgroundImageview *qyParm_backgroundImageView = [[QYCLA_RoomBackgroundImageview alloc] init];
    qyParm_backgroundImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.view addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    [self qyFunc_setBackgroundImage];
}


- (void)eiliao_setUpNavigationBar {
    
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && self.qyParm_baseModel.roleType != YZEUserRoleNormal) {
        UIBarButtonItem *cancelItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_roomSet) titleColor:kColor(0xFFFFFF) titleFont:kGlobelRegularFont(14) title:@"房间设置"];
        self.gk_navRightBarButtonItem = cancelItem;
    }
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return self.dataSourceArray.count;
    
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    
    QYCLA_VoiceRoomInfoListCell *cell = [QYCLA_VoiceRoomInfoListCell qyFunc_cellWithTableView:tableView];
    
    YZEVoiceRoomInfoListModel *qyParm_listModel = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:qyParm_listModel];
    
    return cell;
    
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEVoiceRoomInfoListModel *qyParm_listModel = self.dataSourceArray[indexPath.row];
    
    
    NSInteger line = (qyParm_listModel.qyParm_listArray.count + MAX_COLUMN - 1) / MAX_COLUMN;
    
    if (line < 1) {
        line = 1;
    }
    
    return (line * (ITEM_HEIGHT + MIN_LINE_SPACE) - MIN_LINE_SPACE) + PADDING * 2;
    
}


- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}



- (void)qyFunc_roomSet {
    
    QYCLA_SetRoomController *setRoom = [[QYCLA_SetRoomController alloc] init];
    setRoom.qyParm_baseModel = self.qyParm_baseModel;
    [self.navigationController pushViewController:setRoom animated:YES];
    
}

- (void)qyFunc_update {
    
    [self qyFunc_setBackgroundImage];
    
}

- (void)qyFunc_setBackgroundImage {
    [self.qyParm_backgroundImageView qyFunc_setBgImageWithUrl:self.qyParm_baseModel.room_background_img];

}



- (void)qyFunc_roomCancelAdmin:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [data valueForKey:@"user_id"];



    
    for (YZEVoiceRoomInfoListModel *qyParm_listModel in self.dataSourceArray) {
        
        NSArray *array = qyParm_listModel.qyParm_listArray;
        
        NSMutableArray *templeArray = [NSMutableArray arrayWithArray:array];
        
        for (YZEVoiceRoomInfoUserModel *qyParm_userModel in array) {
            
            if ([qyParm_userModel.user_id isEqualToString:user_id]) {
                
                [templeArray removeObject:qyParm_userModel];
            }
        }
        
       
        if (templeArray.count <= 0) {
            [self.dataSourceArray removeObject:qyParm_listModel];
        } else {
            qyParm_listModel.qyParm_listArray = [templeArray copy];
        }
    }
    
    [self.tableView reloadData];
    
}

- (void)qyFunc_roomCancelBlack:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [data valueForKey:@"user_id"];



    
    NSMutableArray *totalArray = [NSMutableArray arrayWithArray:self.dataSourceArray];
    
    for (YZEVoiceRoomInfoListModel *qyParm_listModel in totalArray) {
        
        NSArray *array = qyParm_listModel.qyParm_listArray;
        
        NSMutableArray *templeArray = [NSMutableArray arrayWithArray:array];
        
        for (YZEVoiceRoomInfoUserModel *qyParm_userModel in array) {
            
            if ([qyParm_userModel.user_id isEqualToString:user_id]) {
                
                [templeArray removeObject:qyParm_userModel];
            }
        }

        if (templeArray.count <= 0) {
            [self.dataSourceArray removeObject:qyParm_listModel];
        } else {
            qyParm_listModel.qyParm_listArray = [templeArray copy];
        }
        
    }
    
    [self.tableView reloadData];
    
}



- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
