
#import "QYCLA_HomeBasePlayingViewController.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_YZEHomePlayingCell.h"
#import "QYCLA_YZEHomePlaying2Cell.h"
#import "QYCLA_HomePlayingModel.h"
#import "QYCLA_HomePageBaseController.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_CZHPopView.h"


@interface QYCLA_HomeBasePlayingViewController ()<UITableViewDelegate,UITableViewDataSource,YZEHomePlayingCellDelegate,YZEHomePlayingCellDelegate2>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@end

@implementation QYCLA_HomeBasePlayingViewController

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("find_online_new_user");

}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    self.gender = kMale;

    if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_gender isEqualToString:kMale]) {


        self.gender = kFemale;


    }
    
    self.gk_navTitle = @"在线萌新";
    [self.view addSubview:self.tableView];
    self.tableView.backgroundColor = kBackgroundColor;
    self.tableView.whc_TopSpace(kNavigationBarHeight)
    .whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    
    [self qyFunc_updateNewestData];
    
    kWeakObj(self)
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self getDetailData];
    }];
    
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        [self qyFunc_updateNewestData];
    }];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(statusBarAction:) name:kHMD("statusBarTappedNotification") object:nil];

    
    
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    [btn addTarget:self action:@selector(qyFunc_saveSelect:) forControlEvents:UIControlEventTouchUpInside];
    UIImage *currentImage = [UIImage imageNamed:kHMD("home_category_seting_icon")];

    [btn setImage:currentImage forState:UIControlStateNormal];
    [btn setImage:currentImage forState:UIControlStateHighlighted];
    if (currentImage.size.width < 30) {
        btn.size = CGSizeMake(30, 44);
    } else {
        btn.size = CGSizeMake(currentImage.size.width, 44);
    }
    UIBarButtonItem *saveItem = [[UIBarButtonItem alloc] initWithCustomView:btn];
    self.gk_navRightBarButtonItem = saveItem;
}

- (void)qyFunc_saveSelect:(UIButton *)sender {
    CGRect absoluteRect = [sender convertRect:sender.bounds toView:[UIApplication sharedApplication].keyWindow];
    CGPoint refPoint = CGPointMake(absoluteRect.origin.x + absoluteRect.size.width / 2 - kScaleWidth(65), absoluteRect.origin.y +absoluteRect.size.height + kScaleWidth(10));
    QYCLA_CZHPopView *popView = [QYCLA_CZHPopView czh_popUpWithPoint:refPoint];
    UIColor *color1 = [self.gender isEqualToString:kHMD("all")]?kTitleColor222: kTitleColor999;



    UIColor *color2 = [self.gender isEqualToString:kMale]?kTitleColor222:kTitleColor999;


    UIColor *color3 = [self.gender isEqualToString:kFemale]?kTitleColor222:kTitleColor999;


    [popView czh_addItemWithImageName:@"" title:@"查看全部" titleColor:color1 qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        [self updateGender:kHMD("all")];



    }];
    [popView czh_addItemWithImageName:@"" title:@"只看男生" titleColor:color2 qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        [self updateGender:kMale];


    }];
    [popView czh_addItemWithImageName:@"" title:@"只看女生" titleColor:color3 qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        [self updateGender:kFemale];


    }];
    [popView qyFunc_showView];

}

- (void)statusBarAction:(NSNotification *)noti{
    if (self.dataSourceArray.count == 0) {
        return;
    }
    NSIndexPath* indexPat = [NSIndexPath indexPathForRow:0 inSection:0];
    [self.tableView scrollToRowAtIndexPath:indexPat atScrollPosition:UITableViewScrollPositionBottom animated:YES];
    MJWeakSelf;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (weakSelf.qyParm_topAction) {
            weakSelf.qyParm_topAction();
        }
    });
}


- (void)qyFunc_updateNewestData {
    self.page = 1;
    [self getDetailData];
}

- (void)updateGender:(NSString *)qyParm_str {
    self.gender = qyParm_str;
    [self getDetailData];
}

- (void)getDetailData {
    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:self.qyParm_isOnline?kHMD("user/user/online"):kHMD("user/user/atPlayList") pamameters:@{@"page":@(self.page),kHMD("gender"):self.gender} qySucHandler:^(id  _Nonnull responseObject) {


        kStrongObj(self);
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_HomePlayingModel class] json:[[[responseObject valueForKey:@"d"]valueForKey:@"list"] yy_modelToJSONString]];




        if (self.page == 1) {
            [self.dataSourceArray removeAllObjects];
        }
        if (arr.count == 0) {
            [self.tableView.mj_footer endRefreshingWithNoMoreData];
        }else{
            [self.dataSourceArray addObjectsFromArray:arr];
            [self.tableView reloadData];
        }
        if (arr.count < 20) {
            self.tableView.mj_footer.hidden = true;
        }else{
            self.tableView.mj_footer.hidden = false;
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.tableView.mj_footer endRefreshing];
    } showLoading:false];
}


- (void)cellClickPushVC:(QYCLA_HomePlayingModel *)model user_id:(NSString *)user_id{
    if (user_id.isNotBlank) {
        [self pushUserDetailVC:model.user_id qyParm_isTechnician:false];
        return;
    }
    if([model.show_flg isEqualToString:kHMD("technician")]) {


        [self pushUserDetailVC:model.user_id qyParm_isTechnician:true];
    }else if([model.show_flg isEqualToString:kHMD("room")]) {


        [self qyFunc_pushRoom:model.user_enter_room_id];
    }
}
- (void)cellRightClickPushVC:(QYCLA_HomePlayingModel *)model{
    if (self.qyParm_isOnline) {
        [self qyFunc_sendMessageWithParameters:model];
        return;
    }
    if ([model.show_flg isEqualToString:kHMD("room")]) {


        [self qyFunc_pushRoom:model.user_enter_room_id];
    }else if ([model.show_flg isEqualToString:kHMD("technician")]) {

        [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:model.user_id];
    }else{
        [self qyFunc_sendMessageWithParameters:model];
    }
}
- (void)pushUserDetailVC:(NSString *)user_id qyParm_isTechnician:(BOOL)qyParm_isTechnician{
    QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
    homePage.user_id = user_id;
    homePage.qyParm_isTechnician = qyParm_isTechnician;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:homePage animated:YES];
}
- (void)qyFunc_pushRoom:(NSString *)room_id {
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel *qyParm_baseModel) {




    }];
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(98);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_HomePlayingModel *model = self.dataSourceArray[indexPath.row];
    if (!self.qyParm_isOnline && [model.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        QYCLA_YZEHomePlaying2Cell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_YZEHomePlaying2Cell")];;


        cell.qyParm_isOnline = self.qyParm_isOnline;
        cell.showPalying = !self.qyParm_isOnline && indexPath.row < 10;
        [cell setModel:model];
        cell.cellDelegate = self;
        return cell;
    }
    QYCLA_YZEHomePlayingCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_YZEHomePlayingCell")];


    

    cell.qyParm_isOnline = self.qyParm_isOnline;
    cell.showPalying = !self.qyParm_isOnline && indexPath.row < 10;
    [cell setModel:model];
    cell.cellDelegate = self;
    if (model.isWait) {
        [cell.qyParm_rightBtn setBackgroundColor:kThemeAlphaColor( 0.4)];
        cell.qyParm_rightBtn.userInteractionEnabled = false;
    }else{
        [cell.qyParm_rightBtn setBackgroundColor:kThemeColor];
        cell.qyParm_rightBtn.userInteractionEnabled = true;
    }
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_HomePlayingModel *model = self.dataSourceArray[indexPath.row];
    if([model.show_flg isEqualToString:kHMD("technician")]) {


        [self pushUserDetailVC:model.user_id qyParm_isTechnician:true];
    }else if([model.show_flg isEqualToString:kHMD("room")]) {


        [self qyFunc_pushRoom:model.user_enter_room_id];
    }else{
        [self pushUserDetailVC:model.user_id qyParm_isTechnician:false];
    }
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}


- (void)cellClickPushVC2:(QYCLA_HomePlayingModel *)model user_id:(NSString *)user_id{
    if (user_id.isNotBlank) {
        [self pushUserDetailVC:model.user_id qyParm_isTechnician:false];
        return;
    }
    if([model.show_flg isEqualToString:kHMD("technician")]) {


        [self pushUserDetailVC:model.user_id qyParm_isTechnician:true];
    }else if([model.show_flg isEqualToString:kHMD("room")]) {


        [self qyFunc_pushRoom:model.user_enter_room_id];
    }
}
- (void)cellRightClickPushVC2:(QYCLA_HomePlayingModel *)model{
    [self qyFunc_pushRoom:model.user_enter_room_id];
}


- (UITableView *)tableView{
    if (!_tableView) {
        _tableView = [[UITableView alloc]init];
        _tableView.delegate = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.dataSource = self;
        _tableView.showsVerticalScrollIndicator = false;
        [_tableView registerNib:[UINib nibWithNibName:resid1 bundle:nil] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_YZEHomePlayingCell")];

        [_tableView registerNib:[UINib nibWithNibName:resid2 bundle:nil] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_YZEHomePlaying2Cell")];



        
    }
    return _tableView;;
}



- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;;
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

- (void)qyFunc_sendMessageWithParameters:(QYCLA_HomePlayingModel *)model {
    [QYCLA_BuriedPointTool insertPointType:PointPat];
    NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
    dataDic[@"msgType"] = kHMD("beat");



    dataDic[@"content"] = @"[拍一拍]";
    
    NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
    qyParm_toUser[@"user_avatar"] = model.user_avatar;


    qyParm_toUser[@"user_id"] = model.user_id;



    qyParm_toUser[@"user_nickname"] = model.user_nickname;


    [QYCLA_PrivateChatDetailManager qyFunc_sendMessageWithParameters:dataDic qyParm_toUser:qyParm_toUser prepareHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
    } qySucHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        NSInteger index = [self.dataSourceArray indexOfObject:model];
        model.isWait = true;
        [self.dataSourceArray replaceObjectAtIndex:index withObject:model];
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSendBySelfNotInPrivateChatSuccessNotification object:dataDic];
        [Toast showTipsViewWithString:@"已发送拍一拍"];
    } failHandler:^(int code, NSString * _Nonnull msg, QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        if (code == 120008) {
            [Toast showTipsViewWithString:msg];
            [self.tableView reloadData];
        }
    }];
}
@end
