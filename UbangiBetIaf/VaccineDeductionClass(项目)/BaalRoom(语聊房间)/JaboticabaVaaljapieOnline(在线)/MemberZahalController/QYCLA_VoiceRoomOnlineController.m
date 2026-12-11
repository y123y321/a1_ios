
#import "QYCLA_VoiceRoomOnlineController.h"
#import "QYCLA_VoiceRoomOnlineCell.h"

#import "WHC_AutoLayout.h"
#import "JXCategoryListContainerView.h"

@interface QYCLA_VoiceRoomOnlineController ()<UITableViewDataSource,UITableViewDelegate,JXCategoryListContentViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

@property(nonatomic, weak) UIButton *qyParm_followAllBtn;
@end

@implementation QYCLA_VoiceRoomOnlineController

- (UIView *)listView{
    return self.view;
}

- (void)qyFunc_viewDidAppear {
    
    self.page = 1;
    [self qyFunc_getData];
    
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    
    self.view.backgroundColor = [UIColor clearColor];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
}

- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.rowHeight = CELL_HEIGHT;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorInset = UIEdgeInsetsMake(0, kScaleWidth(90), 0, 0);
    tableView.separatorColor = kRGBColor(0xffffff, 0.3);
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    tableView.tableFooterView = [UIView new];
    
    UIButton *but = [UIButton new];
    
    [but setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kThemeAlphaColor(0.5);
        corner.radius = QQRadiusMakeSame(20);
    } size:CGSizeMake(kScaleWidth(270), 40)] forState:UIControlStateSelected];
    [but setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kThemeColor;
        corner.radius = QQRadiusMakeSame(20);
    } size:CGSizeMake(kScaleWidth(270), 40)] forState:UIControlStateNormal];
    [but.titleLabel setFont:kGlobelRegularFont(16)];
    [but setTitle:@"关注所有房间成员" forState:UIControlStateNormal];
    [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.qyParm_followAllBtn = but;
    [but addTarget:self action:@selector(touchFollowAll:) forControlEvents:UIControlEventTouchUpInside];
}

- (void)touchFollowAll:(UIButton *)btn {
    if (btn.selected) {
        return;
    }
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/setFollowRoomAllUser") pamameters:@{@"room_id":self.qyParm_baseModel.room_id} qySucHandler:^(id  _Nonnull responseObject) {


        btn.selected = true;
        [Toast showTipsViewWithString:@"关注成功"];
        [self qyFunc_getData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (void)qyFunc_setOnlineControllerDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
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


    parameters[@"room_id"] = self.qyParm_baseModel.room_id;

    parameters[@"page"] = @(self.page);

    parameters[kHMD("pagesize")] = @(20);



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:self.isVIP?kHMD("live/room/roomVipUserList"):kHMD("live/room/roomUserList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [data valueForKey:@"list"];
        NSString *qyParm_room_online_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_online_count"]];
        self.qyParm_baseModel.room_online_count = qyParm_room_online_count;
        NSString *can_follow_user_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"can_follow_user_count"]];
        if ([can_follow_user_count isEqualToString:@"0"]) {
            self.qyParm_followAllBtn.selected = true;
        }else{
            self.qyParm_followAllBtn.selected = false;
        }
        if (self.qyParm_onlineCountHandler) {
            self.qyParm_onlineCountHandler();
        }
        if (self.page == 1) {
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        for (NSDictionary *dic in list) {
            QYCLA_VoiceRoomOnlineLayout *layout = [[QYCLA_VoiceRoomOnlineLayout alloc] init];
            QYCLA_VoiceRoomOnlineModel *model = [QYCLA_VoiceRoomOnlineModel qyFunc_modelWithJson:dic];
            [layout qyFunc_layoutWithModel:model];
            [self.dataSourceArray addObject:layout];
        }
        if (list.count < 20) {
            self.tableView.mj_footer.hidden = true;
        }
        [self.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_VoiceRoomOnlineCell *cell = [QYCLA_VoiceRoomOnlineCell qyFunc_cellWithTableView:tableView];
    
    cell.qyParm_selfRoleType = self.qyParm_baseModel.roleType;
    
    
    QYCLA_VoiceRoomOnlineLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    kWeakObj(self);
    cell.qyParm_moreHandler = ^{
        kStrongObj(self);
        
        [self qyFunc_moreWithLayout:layout indexPath:indexPath];
        
    };
    
    return cell;
}

- (void)qyFunc_moreWithLayout:(QYCLA_VoiceRoomOnlineLayout *)layout indexPath:(NSIndexPath *)indexPath {
    
    
    QYCLA_VoiceRoomOnlineModel *model = (QYCLA_VoiceRoomOnlineModel *)layout.qyParm_baseModel;
    
    MJWeakSelf
    NSMutableArray *tittArr = [NSMutableArray array];
    NSMutableArray *blockArr = [NSMutableArray array];

    if ((self.qyParm_baseModel.roleType == YZEUserRoleSuperAdmin || self.qyParm_baseModel.roleType == YZEUserRoleOwner) && (model.roleType != YZEUserRoleSuperAdmin && model.roleType != YZEUserRoleOwner)) {
        
        NSString *title;
        if (model.roleType == YZEUserRoleAdmin) {
            title = @"取消管理员";
        } else {
            title = @"设为管理员";
        }
        [tittArr addObject:title];
        [blockArr addObject:^void() {
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"room_id"] = weakSelf.qyParm_baseModel.room_id;

            parameters[kHMD("to_user_id")] = model.user_id;
            if (model.roleType == YZEUserRoleAdmin) {
                [QYCLA_CommonRequestManager qyFunc_cancelAdminWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                    model.user_role_flg = kHMD("normal");
                    [weakSelf qyFunc_updateCellWithIndexPath:indexPath layout:layout model:model];
                }];
            } else {
                [QYCLA_CommonRequestManager qyFunc_setAdminWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                    model.user_role_flg = kHMD("admin");
                    [weakSelf qyFunc_updateCellWithIndexPath:indexPath layout:layout model:model];
                }];
            }
        }];
    }
    
    
    
    
    NSString *forbiddenTitle;
    if (model.is_chat_forbidden == YES) {
        forbiddenTitle = @"取消禁言";
    } else {
        forbiddenTitle = @"禁止发言";
    }
    
    [tittArr addObject:forbiddenTitle];
    [blockArr addObject:^void() {
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = weakSelf.qyParm_baseModel.room_id;

        parameters[kHMD("to_user_id")] = model.user_id;
        if (model.is_chat_forbidden == YES) {
            [QYCLA_CommonRequestManager qyFunc_cancelForbiddenWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                model.room_user_chat_forbidden_flg = @"N";

                [weakSelf qyFunc_updateCellWithIndexPath:indexPath layout:layout model:model];
            }];
        } else {
            [QYCLA_CommonRequestManager qyFunc_setForbiddenWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                model.room_user_chat_forbidden_flg = @"Y";

                [weakSelf qyFunc_updateCellWithIndexPath:indexPath layout:layout model:model];
            }];
        }
    }];
    [tittArr addObject:@"踢出房间"];
    [blockArr addObject:^void() {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认将TA踢出此房间" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"room_id"] = weakSelf.qyParm_baseModel.room_id;

            parameters[kHMD("to_user_id")] = model.user_id;
            [QYCLA_CommonRequestManager qyFunc_setKickWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                [weakSelf qyFunc_deleteRowWithIndexPath:indexPath :model.user_id];
            }];
        }];
    }];

    
    if (!(self.qyParm_baseModel.roleType == YZEUserRoleSuperAdmin && model.roleType == YZEUserRoleOwner)) {
        
        
        [tittArr addObject:@"拉黑"];
        [blockArr addObject:^void() {
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认在此房间将TA拉黑" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
                NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
                parameters[@"room_id"] = weakSelf.qyParm_baseModel.room_id;

                parameters[kHMD("to_user_id")] = model.user_id;
                [QYCLA_CommonRequestManager qyFunc_roomSetBlackWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                    [weakSelf qyFunc_deleteRowWithIndexPath:indexPath :model.user_id];
                }];
            }];
        }];
    }
    [QYCLA_YZEGlobalTool qyFunc_showSheet:tittArr blockArray:blockArr];

}

- (void)qyFunc_updateCellWithIndexPath:(NSIndexPath *)indexPath layout:(QYCLA_VoiceRoomOnlineLayout *)layout model:(QYCLA_VoiceRoomOnlineModel *)model {
    QYCLA_VoiceRoomOnlineCell *cell = (QYCLA_VoiceRoomOnlineCell *)[self.tableView cellForRowAtIndexPath:indexPath];
    [layout qyFunc_layoutWithModel:model];
    [cell qyFunc_setCellDataWithLayout:layout];
}

- (void)qyFunc_deleteRowWithIndexPath:(NSIndexPath *)indexPath :(NSString *)deleteUser_id{
    BOOL qyParm_cantDelete = true;
    for (QYCLA_VoiceRoomOnlineLayout *layout in self.dataSourceArray) {
        if ([layout.qyParm_baseModel.user_id isEqualToString:deleteUser_id]) {
            qyParm_cantDelete = false;
            break;
        }
    }
    
    if (qyParm_cantDelete) {
        return;
    }
    if (indexPath.row >= self.dataSourceArray.count) {
        return;
    }
    QYCLA_VoiceRoomOnlineLayout *layout = self.dataSourceArray[indexPath.row];
    
    [self.tableView beginUpdates];
    [self.dataSourceArray removeObject:layout];
    [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    [self.tableView endUpdates];
    
}




- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}

- (void)dealloc {
    kLog(@"列表销毁%@",self);
}

@end
