
#import "QYCLA_YZESkillSharingUserDetailController.h"
#import "QYCLA_YZESkillSharingUserDetailHeaderView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_YZESkillSharingEvaluateCell.h"
#import "QYCLA_YZESkillSharingEmptyCell.h"
#import "QYCLA_YZESkillSharingDetailFooterView.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_CommonRequestManager.h"
#import "QYCLA_NewOrderVC.h"


@interface QYCLA_YZESkillSharingUserDetailController ()<UITableViewDelegate,UITableViewDataSource,YZESkillSharingUserDetailHeaderViewDelegate>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, weak) QYCLA_YZESkillSharingUserDetailHeaderView *qyParm_headView;
@property (nonatomic, weak) QYCLA_YZESkillSharingDetailFooterView *qyParm_footView;

@property (nonatomic, weak) QYCLA_BaseGiftMaskView *qyParm_giftView;

@property (nonatomic, strong) NSArray *dataSourceArray;

@property (nonatomic, copy) NSString *qyParm_technicianId;

@property (nonatomic, strong) UIButton *followBtn;


@end

@implementation QYCLA_YZESkillSharingUserDetailController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"陪伴";
    self.qyParm_technicianId = self.model.technician_id;
    self.view.backgroundColor = kLineColor;
    
    
    [self.view addSubview:self.tableView];
    [self.view addSubview:self.qyParm_footView];
    self.qyParm_footView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(kSafeAreaBottomHeight).whc_Height(60);
    if ([self.model.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        self.qyParm_footView.hidden = true;
    } else {
        UIBarButtonItem *edit = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_edit) resourceImage:kHMD("homepage_follow_yes")];


        self.followBtn = edit.customView;
        
        self.gk_navRightBarButtonItems = @[edit];
        [self.followBtn setImage:kIMAGEMake(kHMD("homepage_follow_add_black")) forState:UIControlStateNormal];

        [self.followBtn setImage:kIMAGEMake(kHMD("homepage_follow_add_true_black")) forState:UIControlStateSelected];

    }
    self.tableView.backgroundColor = kBackgroundColor;
    self.tableView.whc_TopSpace(kNavigationBarHeight)
    .whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_BottomSpace(0);
    self.tableView.contentInset = UIEdgeInsetsMake(0, 0, 60 + kSafeAreaBottomHeight, 0);
    [self.tableView setTableHeaderView:self.qyParm_headView];
    
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth - kMargin16*2, kScaleWidth(12))];
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("skill_pingjia_bottom"))];

    [view addSubview:img];
    img.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(-kScaleWidth(6));
    self.tableView.tableFooterView = view;
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        [self getDetailData];
    }];
    [self getDetailData];
    
    
    [self.qyParm_footView setBlock:^{
        kStrongObj(self);
        [self pushPrivateVC];
    } qyParm_giftBlock:^{
        kStrongObj(self);
        [self.qyParm_giftView qyFunc_showView];
    } qyParm_orderBlock:^{
        kStrongObj(self);
        [QYCLA_YZEGlobalTool qyFunc_gotoTaskPlaceOrderByUserid:self.model.user_id WithSuccessHandler:^{
            
            
            QYCLA_NewOrderVC *orderVC = [[QYCLA_NewOrderVC alloc] init];
            self.model.technician_id = self.qyParm_technicianId;
            orderVC.qyParm_skillModel = self.model;
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentPanModal:orderVC];
            
        }];
    }];
    
}

- (void)qyFunc_edit {
    MJWeakSelf
    if ([self.model.user_follow_flg isEqualToString:@"Y"]) {



        [QYCLA_CommonRequestManager qyFunc_unfollowUserWithUser_id:self.model.user_id qySucHandler:^(id  _Nonnull responseObject) {
            weakSelf.model.user_follow_flg = @"N";



            weakSelf.followBtn.selected = false;
        }];
    } else {
        [QYCLA_CommonRequestManager qyFunc_followUserWithUser_id:self.model.user_id qySucHandler:^(id  _Nonnull responseObject) {
            weakSelf.model.user_follow_flg = @"Y";



            weakSelf.followBtn.selected = true;
        }];
    }
}

- (void)getDetailData {
    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillCategoryUserDetail pamameters:@{kHMD("technician_id"):self.qyParm_technicianId} qySucHandler:^(id  _Nonnull responseObject) {

        kStrongObj(self);
        YZESkillSharingCategoryUserModel *model = [YZESkillSharingCategoryUserModel yy_modelWithJSON:[[responseObject valueForKey:@"d"] yy_modelToJSONString]];



        self.gk_navTitle = model.skill_name;
        self.model = model;
        [self.tableView setTableHeaderView:self.qyParm_headView];
        [self.tableView reloadData];
        if (model.say_hi_stay_duration.integerValue > 0) {
            [self performSelector:@selector(sendHi) withObject:nil afterDelay:model.say_hi_stay_duration.integerValue];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
    } showLoading:true];
}

- (void)sendHi {
    [QYCLA_CommonRequestManager qyFunc_userSendSayHiWithParameters:@{kHMD("say_hi_type"):kHMD("say_hi_type_technician"),kHMD("technician_id"):self.qyParm_technicianId} qySucHandler:^{

        
    }];
}



- (void)pushPrivateVC {
    QYCLA_MessagePrivateChatDetailController *qyParm_chat = nil;
    for (UIViewController *vc in self.navigationController.viewControllers) {
        if ([vc isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
            QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)vc;
            if ([chat1.user_id isEqualToString:self.model.user_id]) {
                qyParm_chat = chat1;
                break;
            }
        }
    }
    if (qyParm_chat) {
        [self.navigationController popToViewController:qyParm_chat animated:YES];
    } else {
        qyParm_chat = [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:self.model.user_id];
    }
    kWeakObj(self);
    qyParm_chat.qyParm_followHandler = ^(NSString * _Nonnull qyParm_isFollow) {
        kStrongObj(self);
        self.model.user_follow_flg = qyParm_isFollow;
        [self.qyParm_headView setDataModel:self.model];
    };
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    if (self.model.evaluate_count == 0) {
        return 240;
    }
    return [QYCLA_YZESkillSharingEvaluateCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    if (self.model.evaluate_count == 0) {
        return 1;
    }
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    if (self.model.evaluate_count == 0) {
        NSString *text = @"没有评价";
        QYCLA_YZESkillSharingEmptyCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_YZESkillSharingEmptyCell")];


        [cell.qyParm_emptyLab setText:text];
        return cell;
    }

    QYCLA_YZESkillSharingEvaluateCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_YZESkillSharingEvaluateCell")];


    YZESkillSharingCategoryUserEvaluateModel *model = self.dataSourceArray[indexPath.row];
    [cell setDataModel:model refreshCellBlock:^{
        model.expand = !model.expand;
        [tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationAutomatic];
    }];
    cell.contentView.backgroundColor = kWhiteColor;
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{

}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}

- (void)qyFunc_userDetailHeaderViewDidSelectedEvaluate:(NSInteger)selectedIndex{
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("technician_id")] = self.qyParm_technicianId;

    if (selectedIndex != 0) {
        parameters[kHMD("evaluate_title")] = self.model.evaluate_title_list[selectedIndex-1].technician_evaluate_title_name;

    }
    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillCategoryUserEvaluate pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        kStrongObj(self);
        NSArray *arr = [NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryUserEvaluateModel class] json:[[[responseObject valueForKey:@"d"]valueForKey:@"list"] yy_modelToJSONString]];




        self.dataSourceArray = arr;
        [self.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
    } showLoading:false];
}

- (void)setModel:(YZESkillSharingCategoryUserModel *)model{
    _model = model;
    [self.qyParm_headView setDataModel:model];
    self.followBtn.selected  = [model.user_follow_flg isEqualToString:@"Y"];



}

- (UITableView *)tableView{
    if (!_tableView) {
        _tableView = [[UITableView alloc]init];
        _tableView.delegate = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.dataSource = self;
        _tableView.showsVerticalScrollIndicator = false;
        [_tableView registerNib:[UINib nibWithNibName:resid2 bundle:nil] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_YZESkillSharingEvaluateCell")];


        [_tableView registerNib:[UINib nibWithNibName:resid bundle:nil] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_YZESkillSharingEmptyCell")];


    }
    return _tableView;;
}





- (QYCLA_YZESkillSharingUserDetailHeaderView *)qyParm_headView{
    if (!_qyParm_headView) {
        QYCLA_YZESkillSharingUserDetailHeaderView *view = lgf_GetXibView(QYCLA_YZESkillSharingUserDetailHeaderView,kHMD("NewTT_YZESkillSharingUserDetailHeaderView"));

        view.delegate = self;
        _qyParm_headView = view;
    }
    return _qyParm_headView;
}
- (QYCLA_YZESkillSharingDetailFooterView *)qyParm_footView{
    if (!_qyParm_footView) {
        QYCLA_YZESkillSharingDetailFooterView *view = lgf_GetXibView(QYCLA_YZESkillSharingDetailFooterView,kHMD("NewTT_YZESkillSharingDetailFooterView"));

        _qyParm_footView = view;
    }
    return _qyParm_footView;
}


- (QYCLA_BaseGiftMaskView *)qyParm_giftView {
    if (!_qyParm_giftView) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        qyParm_giftView.user_id = self.model.user_id;
        [qyParm_giftView qyFunc_recieveUserWithUser_avatar:self.model.user_avatar user_nickname:self.model.user_nickname];
        [self.view addSubview:qyParm_giftView];
        _qyParm_giftView = qyParm_giftView;
        kWeakObj(self);
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
            kStrongObj(self);
            NSMutableDictionary *gift = [NSMutableDictionary dictionary];
            gift[kHMD("charmAddNum")] = qyParm_detailModel.charm_exp;

            gift[@"giftId"] = qyParm_detailModel.gift_id;

            gift[kHMD("giftLogo")] = qyParm_detailModel.gift_logo;

            gift[kHMD("giftName")] = qyParm_detailModel.gift_name;

            gift[kHMD("giftNum")] = qyParm_detailModel.gift_number;

            gift[kHMD("richAddNum")] = qyParm_detailModel.rich_exp;

            NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
            dataDic[kHMD("gift")] = gift;

            dataDic[@"msgType"] = kHMD("gift");



            dataDic[@"content"] = [NSString stringWithFormat:@"赠送礼物%@", qyParm_detailModel.gift_name];
            [self qyFunc_sendMessageWithParameters:dataDic];
        };
    }
    return _qyParm_giftView;
}

- (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters {
    NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
    qyParm_toUser[@"user_avatar"] = self.model.user_avatar;


    qyParm_toUser[@"user_id"] = self.model.user_id;

    qyParm_toUser[@"user_nickname"] = self.model.user_nickname;


    [QYCLA_PrivateChatDetailManager qyFunc_sendMessageWithParameters:parameters qyParm_toUser:qyParm_toUser prepareHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
    } qySucHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSendBySelfNotInPrivateChatSuccessNotification object:parameters];
    } failHandler:^(int code, NSString * _Nonnull msg, QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
    }];
}

- (NSArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = [NSArray array];
    }
    return _dataSourceArray;;
}


- (void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
}
- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    [self.qyParm_headView qyFunc_stopVoice];
    
    [NSObject cancelPreviousPerformRequestsWithTarget:self];
}
- (void)dealloc{
    [self.qyParm_headView removeFromSuperview];
}




@end
