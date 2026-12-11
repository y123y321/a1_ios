
#import "QYCLA_PrivateChatListBaseController.h"
@interface QYCLA_PrivateChatListBaseController ()

@end

@implementation QYCLA_PrivateChatListBaseController


- (void)viewDidLayoutSubviews{
    [super viewDidLayoutSubviews];
    

}
-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    if (self.tableView) {
        [self qyFunc_getData];
    }
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];//kColor(0xffffff);
    self.page = 1;
   
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
    
    [self qyFunc_addObserver];
    
    [self qyFunc_addRouter];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    
    [self qyFunc_router];
    
}

- (void)qyFunc_router {
    
    kWeakObj(self);
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORemoveAllDialogRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
        [QYCLA_CommonRequestManager qyFunc_removeAllDialogWithSuccessHandler:^{
            
            for (QYCLA_PrivateChatListBaseLayout *layout in self.dataSourceArray) {
                [[TIMManager sharedInstance]deleteConversation:TIM_C2C receiver:layout.qyParm_baseModel.user_id];
                
            }
            
            [self.dataSourceArray removeAllObjects];
            
            [self.tableView reloadData];
            
            [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        }];
        
    }];
}

- (void)qyFunc_addRouter {
    
   
    
}


- (void)qyFunc_addObserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didReceiveNormalMessage:) name:qyParm_MCOPrivateChatSendByOtherSuccessNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didSendNormalMessage:) name:qyParm_MCOPrivateChatSendBySelfSuccessNotification object:nil];
    
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        if (self.qyParm_refreshBlock) {
            self.qyParm_refreshBlock();
        }
    }];
    
    
}

- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.rowHeight = kScaleWidth(80);
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.separatorInset = UIEdgeInsetsMake(0, kScaleWidth(82), 0, 0);
    tableView.separatorColor = kColor(0xF2F2F2);
    
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    self.qyParm_associatedScollView = tableView;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    

}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);

    parameters[kHMD("pagesize")] = @(100);

    if (self.hideStranger) {
        parameters[kHMD("hide_stranger")] = @"1";

    }
    
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:self.msgUrl.isNotBlank?self.msgUrl:kHMD("user/message/list") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSArray *qyParm_listArray = [data valueForKey:kHMD("user_dialog")];
        if ([data objectForKey:kHMD("stranger")]) {

            NSDictionary *dic = [data objectForKey:kHMD("stranger")];

            weakSelf.msrMsg = dic;
        }
        if (weakSelf.page == 1) {
            [weakSelf.dataSourceArray removeAllObjects];
        }
        
        BOOL unread = true;
        for (NSDictionary *dic in qyParm_listArray) {
            QYCLA_PrivateChatListBaseModel *model = [QYCLA_PrivateChatListBaseModel qyFunc_modelWithJson:dic];
            QYCLA_PrivateChatListBaseLayout *layout = [self createChatListBaseLayout];
            [layout qyFunc_layoutWithModel:model];
            [weakSelf.dataSourceArray addObject:layout];
            if (model.unread.integerValue != 0) {
                unread = false;
            }
        }
        if (unread) {
            if (weakSelf.cleanUnread) {
                weakSelf.cleanUnread();
            }
        }
        [weakSelf.tableView reloadData];
        [weakSelf qyFunc_showDefaultPageWithNetworkStatus:YES];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [weakSelf qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
    } showLoading:NO];
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:(self.msgUrl.isNotBlank?YZEBaseEmptyStatusControllerChatListMsrNull:YZEBaseEmptyStatusControllerChatListNull) display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:self.qyParm_defaultY  networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:^{
    }];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_PrivateChatListBaseCell *cell = [QYCLA_PrivateChatListBaseCell qyFunc_cellWithTableView:tableView];
    QYCLA_PrivateChatListBaseLayout *layout = self.dataSourceArray[indexPath.row];
    cell.contentNormalColor = self.contentNormalColor;
    [cell qyFunc_setCellDataWithLayout:layout];
    
    kWeakObj(self);
    cell.qyParm_avatarTouchHandler = ^{
        kStrongObj(self);
        [self qyFunc_avatarTouchWithUser_id:layout.qyParm_baseModel.user_id];
    };
    
    return cell;
}

- (void)qyFunc_avatarTouchWithUser_id:(NSString *)user_id {
    
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:user_id];

}

- (void)qyFunc_updateWithLayout:(QYCLA_PrivateChatListBaseLayout *)layout messageModel:(QYCLA_PrivateChatDetailBaseModel *)messageModel {
    QYCLA_PrivateChatListBaseModel *qyParm_chatModel = layout.qyParm_baseModel;
    qyParm_chatModel.last_forbid = false;
    qyParm_chatModel.update_time = messageModel.time;
    qyParm_chatModel.content = [messageModel.msgType qyFunc_returnContentWithPrivateChatTypeContent:messageModel.content from_id:messageModel.fromUser.user_id];

    int qyParm_unread = 0;
    if ([messageModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && messageModel.toUser.user_id.isNotBlank && ![messageModel.msgType isEqualToString:@"order"]) {

    }else{
        qyParm_unread = [qyParm_chatModel.unread intValue];
        qyParm_unread ++;
    }
    qyParm_chatModel.unread = @(qyParm_unread).stringValue;
    [layout qyFunc_layoutWithModel:qyParm_chatModel];
}


- (void)qyFunc_didReceiveNormalMessage:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailBaseModel qyFunc_modelWithJson:data];
    qyParm_chatModel.time = [NSString qyFunc_getCurrentTimeStamp];
    HNPrivateChatUserModel *qyParm_fromUser = qyParm_chatModel.fromUser;
    if ([qyParm_chatModel.msgType isEqualToString:@"order"]) {

        if ([qyParm_fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            [self qyFunc_updateRowWithChatModel:qyParm_chatModel qyParm_userModel:qyParm_chatModel.toUser];
            return;
        }
    }
    
    if ([qyParm_chatModel.toUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && qyParm_chatModel.fromUser.user_id.isNotBlank) {
        [self qyFunc_updateRowWithChatModel:qyParm_chatModel qyParm_userModel:qyParm_fromUser];
    }else if ([qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && qyParm_chatModel.toUser.user_id.isNotBlank) {
        [self qyFunc_updateRowWithChatModel:qyParm_chatModel qyParm_userModel:qyParm_chatModel.toUser];
    }
}

- (void)qyFunc_didSendNormalMessage:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailBaseModel qyFunc_modelWithJson:data];
    qyParm_chatModel.time = [NSString qyFunc_getCurrentTimeStamp];
    HNPrivateChatUserModel *touser = qyParm_chatModel.toUser;
    
    if (([qyParm_chatModel.toUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && qyParm_chatModel.fromUser.user_id.isNotBlank) || ([qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && qyParm_chatModel.toUser.user_id.isNotBlank)) {
        [self qyFunc_updateRowWithChatModel:qyParm_chatModel qyParm_userModel:touser];
    }
}

- (void)qyFunc_updateRowWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel qyParm_userModel:(HNPrivateChatUserModel *)qyParm_userModel {
    
    NSInteger row = -1;
    for (QYCLA_PrivateChatListBaseLayout *layout in self.dataSourceArray) {
        if ([layout.qyParm_baseModel.user_id isEqualToString:qyParm_userModel.user_id]) {
            row = [self.dataSourceArray indexOfObject:layout];
            break;
        }
    }
    
    
    NSInteger index = -1;
    if (row > -1) {
        QYCLA_PrivateChatListBaseLayout *layout = self.dataSourceArray[row];
        if (layout.qyParm_baseModel.user_chat_dialog_top_time.isNotBlank && layout.qyParm_baseModel.user_chat_dialog_top_time.integerValue > 0) {
            index = 0;
        }
    }
    if (index < 0) {
        index = 0;
        for (int i = 0; i< self.dataSourceArray.count; i++) {
            QYCLA_PrivateChatListBaseLayout *layout2 = self.dataSourceArray[i];
            if (layout2.qyParm_baseModel.user_chat_dialog_top_time.isNotBlank && layout2.qyParm_baseModel.user_chat_dialog_top_time.integerValue > 0) {
                index = i+1;
            }else{
                break;;
            }
        }
    }


    
    if (row < 0) {
        if (qyParm_chatModel.is_stranger.isNotBlank && [qyParm_chatModel.is_stranger isEqualToString:@"Y"]) {

            NSDictionary *dic = @{@"time":[NSString qyFunc_getCurrentTimeStamp],@"content":qyParm_chatModel.content,@"unread_num":@"+1"};

            self.msrMsg = dic;
        }else{
            QYCLA_PrivateChatListBaseLayout *layout = [self createChatListBaseLayout];
            QYCLA_PrivateChatListBaseModel *messageModel = [[QYCLA_PrivateChatListBaseModel alloc] init];
            messageModel.user_id = qyParm_userModel.user_id;
            messageModel.user_nickname = qyParm_userModel.user_nickname;
            messageModel.user_avatar = qyParm_userModel.user_avatar;
            messageModel.unread = @"0";

            messageModel.update_time = [NSString qyFunc_getCurrentTimeStamp];
            
            [layout qyFunc_layoutWithModel:messageModel];
            
            [self qyFunc_updateWithLayout:layout messageModel:qyParm_chatModel];
            
            [self.tableView beginUpdates];
            
            [self.dataSourceArray insertObject:layout atIndex:index];
            [self.tableView insertRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0] withRowAnimation:UITableViewRowAnimationNone];
            
            [self.tableView endUpdates];
        }
    } else {
        QYCLA_PrivateChatListBaseLayout *layout = self.dataSourceArray[row];
        
        NSIndexPath *indexPath = [NSIndexPath indexPathForRow:row inSection:0];
        
        [self qyFunc_updateWithLayout:layout messageModel:qyParm_chatModel];
        
        [self.tableView beginUpdates];
        
        [self.dataSourceArray removeObject:layout];
        [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        
        [self.dataSourceArray insertObject:layout atIndex:index];
        [self.tableView insertRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0] withRowAnimation:UITableViewRowAnimationNone];
        
        [self.tableView endUpdates];
    }
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (QYCLA_PrivateChatListBaseLayout *)createChatListBaseLayout {
    QYCLA_PrivateChatListBaseLayout *layout = [[QYCLA_PrivateChatListBaseLayout alloc] init];
    layout.nicknameNormalColor = self.nicknameNormalColor;
    return layout;
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


@end
