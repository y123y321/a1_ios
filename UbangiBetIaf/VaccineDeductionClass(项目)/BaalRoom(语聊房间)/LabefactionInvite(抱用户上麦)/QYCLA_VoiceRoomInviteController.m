
#import "QYCLA_VoiceRoomInviteController.h"
#import "QYCLA_UserRelationBaseCell.h"
#import "QYCLA_VoiceRoomOnlineModel.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_RoomBackgroundImageview.h"
@interface QYCLA_VoiceRoomInviteController ()<UITableViewDataSource,UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, weak) QYCLA_RoomBackgroundImageview *qyParm_backgroundImageView;

@end

@implementation QYCLA_VoiceRoomInviteController


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];

    [self eiliao_setUpNavigationBar];

    self.page = 1;
    

    
    [self qyFunc_addBackground];
    
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
}

- (void)eiliao_setUpNavigationBar {
    
    self.gk_navTitle = @"在线用户";
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)qyFunc_addBackground {
    QYCLA_RoomBackgroundImageview *qyParm_backgroundImageView = [[QYCLA_RoomBackgroundImageview alloc] init];
    qyParm_backgroundImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.view addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    [self.qyParm_backgroundImageView qyFunc_setBgImageWithUrl:self.qyParm_baseModel.room_background_img];
    [self.qyParm_backgroundImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.bottom.equalTo(self.view);
    }];
}


- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.rowHeight = CELL_HEIGHT;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorColor = kLineAlphaColor(0.5);
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:tableView];
    self.tableView = tableView;
    tableView.tableFooterView = [UIView new];
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.mas_equalTo(kNavigationBarHeight);
    }];
}



- (void)qyFunc_setUpRefresh {
    
    
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(200);



    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/users") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
 
            NSDictionary *owner = [data valueForKey:kHMD("room_owner_info")];

            
            QYCLA_UserRelationBaseLayout *ownerLayout = [[QYCLA_UserRelationBaseLayout alloc] init];
            
            QYCLA_VoiceRoomOnlineModel *ownerModel = [QYCLA_VoiceRoomOnlineModel qyFunc_modelWithJson:owner];
            ownerModel.user_role_flg = kHMD("owner");


            
            [ownerLayout qyFunc_layoutWithModel:ownerModel];
            
            if ([ownerModel.user_on_room_flg isEqualToString:@"Y"]) {




            }
        }
        
        if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        
        for (NSDictionary *dic in list) {
            
            QYCLA_UserRelationBaseLayout *layout = [[QYCLA_UserRelationBaseLayout alloc] init];
            
            QYCLA_VoiceRoomOnlineModel *model = [QYCLA_VoiceRoomOnlineModel qyFunc_modelWithJson:dic];
            
            [layout qyFunc_layoutWithModel:model];
            
            [self.dataSourceArray addObject:layout];
            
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
    
    QYCLA_UserRelationBaseCell *cell = [QYCLA_UserRelationBaseCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_UserRelationBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];

    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_UserRelationBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    QYCLA_VoiceRoomOnlineModel *model = (QYCLA_VoiceRoomOnlineModel *)layout.qyParm_baseModel;
    
 
        
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    parameters[@"user_id"] = model.user_id;



    if (self.seat_number.isNotBlank) {
        parameters[@"seat_number"] = self.seat_number;

    }

    [QYCLA_CommonRequestManager qyFunc_inviteSeatWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        [Toast showTipsViewWithString:@"已经发送上麦邀请"];
    }];

    
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}

@end
