

#import "QYCLA_HotChatController.h"
#import <ImSDK/ImSDK.h>
#import "QYCLA_HotChatInputController.h"
#import "QYCLA_PublicHotChatSelfBaseLayout.h"
#import "QYCLA_PublicHotChatOtherBaseLayout.h"
#import "QYCLA_PublicHotChatBaseCell.h"
#import "QYCLA_PublicHotChatBaseLayout.h"
#import "QYCLA_PublicHotChatOhterBaseCell.h"
#import "QYCLA_PublicHotChatSelfBaseCell.h"

#import "QYCLA_PublicHotChatRedBagCell.h"
#import "QYCLA_VoiceRoomTool.h"

#import "QYCLA_UserPersonalDataCardView.h"

#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_ReportBaseController.h"
#import "QYCLA_PublicHotBaseModel.h"
#import "QYCLA_YZERefreshGifHeader.h"
#import "QYCLA_PublicHeadlineModel.h"
#import "QYCLA_PublicHotChatHeadlineView.h"
#import "QYCLA_CustomButton.h"

@interface QYCLA_HotChatController ()<YZEHotChatInputControllerDelegate, UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, strong) QYCLA_PublicHotChatHeadlineView *qyParm_headlineView;
@property (nonatomic, weak) QYCLA_BaseGiftMaskView *qyParm_giftView;


@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) QYCLA_PublicHotBaseModel *qyParm_publicModel;
@property (nonatomic, copy) NSString *qyParm_top_flg;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_unreadButton;
@property (nonatomic, assign) NSInteger qyParm_unreadCount;
@property (nonatomic, assign) BOOL needShowUnread;
@property (nonatomic, assign) BOOL qyParm_isDragging;
@property (nonatomic, assign) CGFloat qyParm_beginDraggingOffsetY;


@property (nonatomic, assign) CGFloat qyParm_headline_height;

@end

@implementation QYCLA_HotChatController
- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("message_headlines");

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.qyParm_top_flg = @"N";
    self.page = 1;
    [self qyFunc_setUpView];
    [self qyFunc_addRouter];
    [self qyFunc_addObverser];
    [self qyFunc_getHistory];
}


- (void)qyFunc_addObverser {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_hotChat:) name:qyParm_MCOPublicHotChatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_publicHeadline:) name:qyParm_MCOPublicHotChatHeadlineNotification object:nil];
    
}


- (void)qyFunc_addRouter {
    kWeakObj(self);
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOHotChatSelectHeadlineRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        self.qyParm_top_flg = [NSString stringWithFormat:@"%@",[userInfo valueForKey:@"top_flg"]];
    }];
    

    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOUserPersonalDataCardTouchGiftRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [data valueForKey:@"user_id"];



        
        NSString *user_avatar = [data valueForKey:@"user_avatar"];


        
        NSString *user_nickname = [data valueForKey:@"user_nickname"];


        
        self.qyParm_giftView.qyParm_onlyShowPack = [user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
        
        self.qyParm_giftView.qyParm_public_chat_room_id = self.qyParm_publicModel.room_id;
        
        self.qyParm_giftView.user_id = user_id;
        [self.qyParm_giftView qyFunc_recieveUserWithUser_avatar:user_avatar user_nickname:user_nickname];
        
        [self.qyParm_giftView qyFunc_showView];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOUserPersonalDataCardTouchAtRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [data valueForKey:@"user_id"];



        NSString *user_nickname = [data valueForKey:@"user_nickname"];


        
        self.inputView.textView.qyParm_inputTextView.text = [NSString stringWithFormat:@"@%@ ", user_nickname];
        
        [self.inputView.textView.qyParm_inputTextView becomeFirstResponder];
        
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOUserPersonalDataCardTouchPrivateChatRouter toHandler:^(NSDictionary *routerParameters) {
        
        kStrongObj(self);
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [data valueForKey:@"user_id"];


        [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:user_id];

        
    }];
    
    
 
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOUserPersonalDataCardPushToReportRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [userInfo valueForKey:@"user_id"];



        
        NSString *nickname = [userInfo valueForKey:@"user_nickname"];


        
        
        
        QYCLA_ReportBaseController *report = [[QYCLA_ReportBaseController alloc] init];
        report.user_id = user_id;
        report.nickname = nickname;
        [self.navigationController pushViewController:report animated:YES];
        
    }];
    
}

- (void)qyFunc_setUpView {
    self.qyParm_headline_height = kScaleWidth(150);


    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, self.qyParm_headline_height - kScaleWidth(20), self.view.width, self.view.height - kNavigationBarHeight) style:UITableViewStylePlain];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.backgroundColor = kBackgroundColor;

    
    [self.view addSubview:tableView];
    self.tableView = tableView;
    [self.view addSubview:self.qyParm_headlineView];

    
    kWeakObj(self);
    QYCLA_YZERefreshGifHeader *header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self qyFunc_getHistory];
    }];
    header.backgroundColor = [UIColor clearColor];
    tableView.mj_header = header;
    UITapGestureRecognizer *gestureRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tableViewClickEvent)];
    gestureRecognizer.numberOfTapsRequired = 1;
    gestureRecognizer.cancelsTouchesInView = NO;
    [tableView addGestureRecognizer:gestureRecognizer];
    
    QYCLA_HotChatInputController *inputView = [[QYCLA_HotChatInputController alloc] initWithFrame:CGRectMake(0, self.view.frame.size.height - FOOTVIEWHEIGHT -kNavigationBarHeight, self.view.frame.size.width, FOOTVIEWHEIGHT)];
    inputView.delegate = self;
    [self.view addSubview:inputView];
    self.inputView = inputView;
    
    self.tableView.height = inputView.top - self.qyParm_headline_height + kScaleWidth(20);
    
    CGFloat unreadButtonW = kScaleWidth(100);
    CGFloat unreadButtonH = kScaleWidth(30);
    CGFloat unreadButtonX = (self.view.width - unreadButtonW) * 0.5;
    CGFloat unreadButtonY = inputView.top - unreadButtonH - kScaleWidth(30);
    CGRect unreadButtonF = CGRectMake(unreadButtonX, unreadButtonY, unreadButtonW, unreadButtonH);
    
    QYCLA_CustomButton *qyParm_unreadButton = [[QYCLA_CustomButton alloc] init];
    qyParm_unreadButton.frame = unreadButtonF;
    qyParm_unreadButton.qyParm_customType = YZECustomTypeTitleLeftImageRightCenter;
    qyParm_unreadButton.margin = kScaleWidth(8);
    qyParm_unreadButton.backgroundColor = kColor(0xffffff);
    [qyParm_unreadButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_down_arrow")] forState:UIControlStateNormal];

    [qyParm_unreadButton setTitle:@"0条新消息" forState:UIControlStateNormal];
    [qyParm_unreadButton setTitleColor:kColor(0xFF2424) forState:UIControlStateNormal];
    qyParm_unreadButton.titleLabel.font = kGlobelRegularFont(12);
    qyParm_unreadButton.hidden = YES;
    [qyParm_unreadButton addTarget:self action:@selector(qyFunc_readNew) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_unreadButton];
    self.qyParm_unreadButton = qyParm_unreadButton;
    [self.qyParm_unreadButton qyFunc_cornerAllCornersWithCornerRadius:unreadButtonH * 0.5];
}

- (void)qyFunc_tableViewClickEvent {
    [self.inputView reset];
}

- (void)qyFunc_getHistory {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    parameters[kHMD("detail_flg")] = @"Y";




    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/history") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        NSArray *list = [d valueForKey:@"list"];



        
        if (list.count <= 0) {
            
            self.page--;
            
            return ;
        }
        
        
        for (NSDictionary *dic in list) {
            
            
            NSDictionary *public_chat_extra = [dic valueForKey:kHMD("public_chat_extra")];

            
            QYCLA_PublicHotChatModel *qyParm_chatModel = [QYCLA_PublicHotChatModel qyFunc_modelWithJson:public_chat_extra];
            
            QYCLA_PublicHotChatBaseLayout *layout;
            
            if ([qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                
                layout = [[QYCLA_PublicHotChatSelfBaseLayout alloc] init];
                
            } else {
                layout = [[QYCLA_PublicHotChatOtherBaseLayout alloc] init];
            }
            
            layout.qyParm_chatModel = qyParm_chatModel;
            
            
            [self.dataSourceArray insertObject:layout atIndex:0];
            
        }
        
        if (self.dataSourceArray.count > 0) {
            float height1 = self.tableView.contentSize.height;
            [self.tableView reloadData];
            if (self.page == 1) {
                if (self.dataSourceArray.count > 0) {
                    [self.tableView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0] atScrollPosition:UITableViewScrollPositionBottom animated:NO];
                }
                
            } else {
                
                float height2 = self.tableView.contentSize.height;
                float qyParm_difference = height2 - height1;
                if (self.dataSourceArray) {
                    qyParm_difference = qyParm_difference - 50;
                }
                [self.tableView setContentOffset:CGPointMake(0, qyParm_difference) animated:NO];
            }
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
    } showLoading:NO];
    
    
}

- (void)qyFunc_getData {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/index") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        QYCLA_PublicHotBaseModel *qyParm_publicModel = [QYCLA_PublicHotBaseModel qyFunc_modelWithJson:d];
        weakSelf.qyParm_publicModel = qyParm_publicModel;
        if (qyParm_publicModel.top_msg.user_id.isNotBlank && ![qyParm_publicModel.top_msg.user_id isEqualToString:@"0"]) {



            [weakSelf.qyParm_headlineView qyFunc_setViewDataWithModel:qyParm_publicModel.top_msg];
        }else{
            [weakSelf.qyParm_headlineView qyFunc_hideView];
        }

        [weakSelf.inputView qyFunc_updateHeadLineTips:[NSString stringWithFormat:@"上头条置顶，让更多人看到你哦！（%@%@/条）", qyParm_publicModel.top_msg_coin, kCoinName]];
        
        [[TIMGroupManager sharedInstance] joinGroup:qyParm_publicModel.room_id msg:@"" succ:^{




            kLog(@"---加入群成功");
        } fail:^(int code, NSString *msg) {
            kLog(@"加入群失败=code=%d+msg=%@", code, msg);
        }];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_PublicHotChatBaseCell *cell;;
    
    __block QYCLA_PublicHotChatBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    if (layout.qyParm_chatModel.messageType == YZEPublicHotChatMessageRedBag) {
        QYCLA_PublicHotChatRedBagCell *cell2 = [QYCLA_PublicHotChatRedBagCell qyFunc_cellWithTableView:tableView];
        [cell2 qyFunc_setCellDataWithModel:layout.qyParm_chatModel];
        return cell2;
    }
    if ([layout isKindOfClass:[QYCLA_PublicHotChatSelfBaseLayout class]]) {
        cell = [QYCLA_PublicHotChatSelfBaseCell qyFunc_cellWithTableView:tableView];
    } else {
        cell = [QYCLA_PublicHotChatOhterBaseCell qyFunc_cellWithTableView:tableView];
    }
    
    [cell qyFunc_setCellDataWithModel:layout];
    kWeakObj(self);
    cell.qyParm_avatarHandler = ^(QYCLA_PublicHotChatBaseLayout * _Nonnull layout) {
        kStrongObj(self);
        [self jj_tapAvatarWithLayout:layout];
    };
    
    
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    __block QYCLA_PublicHotChatBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    if (layout.qyParm_chatModel.messageType == YZEPublicHotChatMessageRedBag) {
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:layout.qyParm_chatModel.room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel *qyParm_baseModel) {




        }];
    }
}

- (void)jj_tapAvatarWithLayout:(QYCLA_PublicHotChatBaseLayout *)layout {
    
    [self.inputView reset];
    
    if (self.qyParm_isRoom) {
        return;
    }
    
    QYCLA_UserPersonalDataCardView *cardView = [[QYCLA_UserPersonalDataCardView alloc] initWithFrame:self.view.bounds];
    cardView.user_id = layout.qyParm_chatModel.fromUser.user_id;
    [self.view addSubview:cardView];
    
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_PublicHotChatBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    if (layout.qyParm_chatModel.messageType == YZEPublicHotChatMessageRedBag) {
        return kScaleWidth(85);
    }
    return layout.cellHeight;
}


- (void)inputController:(QYCLA_HotChatInputController *)inputController didChangeHeight:(CGFloat)height {
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        
        
        CGRect inputFrame = ws.inputView.frame;
        inputFrame.size.height = height;
        inputFrame.origin.y = self.view.height - height;
        
        ws.inputView.frame = inputFrame;
        
        ws.qyParm_unreadButton.bottom = ws.inputView.top - kScaleWidth(30);
        
        ws.tableView.height = ws.inputView.top - self.qyParm_headline_height + kScaleWidth(20);
        [self qyFunc_scrollToBottomWithAnimated:NO];
    } completion:nil];
}


- (void)inputController:(QYCLA_HotChatInputController *)inputController didSendMessage:(NSString *)msg {
    
    if (msg.length <= 0 || [msg stringByReplacingOccurrencesOfString:@" " withString:@""].length <= 0) {




        [self.inputView.textView.qyParm_inputTextView becomeFirstResponder];
        return;
    }
    
    NSInteger coin = [[QYCLA_UserDefaults qyFunc_getUserModel].user_coin intValue];
    
    if ([self.qyParm_top_flg isEqualToString:@"Y"] && coin < HEADLINE_PRICE) {




        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:@"余额不足，请充值" message:@"" qyParm_rechargeSuccessHandler:^{
            
        }];
        return;
    }
    if ([self.qyParm_top_flg isEqualToString:@"Y"] && msg.length > 150) {




        [Toast showTipsViewWithString:@"字数不能超过150字"];
        return;
    }
    
    
    if ([self.qyParm_top_flg isEqualToString:@"Y"] && msg.length > 150) {




        [Toast showTipsViewWithString:@"字数不能超过150字"];
        return;
    }
    
    [self qyFunc_sendMessageWithText:msg];
    
}


- (void)qyFunc_sendMessageWithText:(NSString *)msg {
    
    if ([self.qyParm_top_flg isEqualToString:@"N"]) {




        [self jj_sendMessage:msg];
        return;
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/getTopIndex") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        NSInteger expected_rank = [[d valueForKey:kHMD("expected_rank")] integerValue];

        
        NSString *top_msg_coin = [NSString stringWithFormat:@"%@", [d valueForKey:@"top_msg_coin"]];
        
        [self qyFunc_tableViewClickEvent];
        
        
        kWeakObj(self);
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:[NSString stringWithFormat:@"本次头条将消耗%@%@\n您当前头条排号为：%02ld", top_msg_coin, kCoinName, expected_rank] leftTitle:@"取消" rightRititle:@"发送" rightAction:^{
            kStrongObj(self);
            [self jj_sendMessage:msg];
        }];

        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    }];
}

- (void)jj_sendMessage:(NSString *)msg {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"content"] = msg;


    parameters[kHMD("top_flg")] = self.qyParm_top_flg;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/send") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        QYCLA_PublicHotChatModel *qyParm_chatModel = [QYCLA_PublicHotChatModel qyFunc_modelWithJson:d];
        
        if ([qyParm_chatModel.show_flg isEqualToString:@"N"]) {




            
            if (self.needShowUnread == YES) {
                self.qyParm_unreadCount ++;
                
                self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
                
                [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
                
            } else {
                
                self.qyParm_unreadButton.hidden = YES;
                
                self.qyParm_unreadCount = 0;
            }
            
            [self.tableView beginUpdates];
            
            QYCLA_PublicHotChatBaseLayout *layout;
            
            if ([qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                
                layout = [[QYCLA_PublicHotChatSelfBaseLayout alloc] init];
                
            } else {
                layout = [[QYCLA_PublicHotChatOtherBaseLayout alloc] init];
            }
            layout.qyParm_chatModel = qyParm_chatModel;
            
            
            [self.dataSourceArray addObject:layout];
            
            [self.tableView insertRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0]] withRowAnimation:UITableViewRowAnimationFade];
            
            [self.tableView endUpdates];
            
            if (self.dataSourceArray.count > 0) {
                
                if (self.qyParm_isDragging || self.needShowUnread) {
                    return;
                } else {
                    [self.tableView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0] atScrollPosition:UITableViewScrollPositionBottom animated:YES];
                }
            }
            
        }
        
        
        NSString *user_coin = [NSString stringWithFormat:@"%@", [d valueForKey:@"user_coin"]];
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_coin = user_coin;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        [self.inputView.textView setSendIntervalSecond:qyParm_chatModel.intervalSecond.integerValue];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    [self.inputView.textView qyFunc_clearInput];
    
}

- (void)qyFunc_hotChat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    if (self.needShowUnread == YES) {
        self.qyParm_unreadCount ++;
        
        self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
        
        [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
        
    } else {
        
        self.qyParm_unreadButton.hidden = YES;
        
        self.qyParm_unreadCount = 0;
    }
    
    [self.tableView beginUpdates];
    
    QYCLA_PublicHotChatModel *qyParm_chatModel = [QYCLA_PublicHotChatModel qyFunc_modelWithJson:data];
    
    QYCLA_PublicHotChatBaseLayout *layout;
    
    if ([qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        layout = [[QYCLA_PublicHotChatSelfBaseLayout alloc] init];
        
    } else {
        layout = [[QYCLA_PublicHotChatOtherBaseLayout alloc] init];
    }
    
    layout.qyParm_chatModel = qyParm_chatModel;
    
    
    
    [self.dataSourceArray addObject:layout];
    
    [self.tableView insertRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0]] withRowAnimation:UITableViewRowAnimationFade];
    
    [self.tableView endUpdates];
    
    if (self.dataSourceArray.count > 0) {
        
        if (self.qyParm_isDragging || self.needShowUnread) {
            return;
        } else {
            [self.tableView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0] atScrollPosition:UITableViewScrollPositionBottom animated:YES];
        }
    }
    
}

- (void)qyFunc_publicHeadline:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    QYCLA_PublicHeadlineModel *headeModel = [QYCLA_PublicHeadlineModel qyFunc_modelWithJson:data];
    
    if (headeModel.user_id.isNotBlank && ![headeModel.user_id isEqualToString:@"0"]) {




        [self.qyParm_headlineView qyFunc_setViewDataWithModel:headeModel];
    }else{
        [self.qyParm_headlineView qyFunc_hideView];
    }
}

- (void)qyFunc_readNew {
    
    self.qyParm_unreadButton.hidden = YES;
    self.needShowUnread = NO;
    self.qyParm_unreadCount = 0;
    
    NSIndexPath *indexpath = [NSIndexPath indexPathForRow:self.dataSourceArray.count-1 inSection:0];
    [self.tableView scrollToRowAtIndexPath:indexpath atScrollPosition:UITableViewScrollPositionBottom animated:YES];
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    
    
    CGFloat OffsetY = scrollView.contentOffset.y;
    
    if (self.tableView.contentSize.height - self.tableView.height + self.tableView.contentInset.bottom - OffsetY > kScaleWidth(30)) {
        self.needShowUnread =  YES;
    } else {
        self.qyParm_unreadButton.hidden = YES;
        self.needShowUnread = NO;
        self.qyParm_unreadCount = 0;
    }
    
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    self.qyParm_isDragging = NO;
    if (decelerate == NO) {
        CGFloat OffsetY = scrollView.contentOffset.y;
        
        if (self.tableView.contentSize.height - self.tableView.height + self.tableView.contentInset.bottom - OffsetY > kScaleWidth(30)) {
            self.needShowUnread =  YES;
        } else {
            self.qyParm_unreadButton.hidden = YES;
            self.needShowUnread = NO;
            self.qyParm_unreadCount = 0;
        }
    }
    
    
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView{
    
    self.qyParm_isDragging = YES;
    
    
    
    kLog(@"---scrollViewWillBeginDragging,contentOffset=%f----contentSize=%f", scrollView.contentOffset.y, scrollView.contentSize.height);
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    
    CGFloat OffsetY = scrollView.contentOffset.y;
    
    if (self.qyParm_beginDraggingOffsetY - OffsetY > kScaleWidth(30)) {
    } else {
        
    }
    
}


- (void)qyFunc_scrollToBottomWithAnimated:(BOOL)animated {
    
    self.qyParm_unreadButton.hidden = YES;
    self.needShowUnread = NO;
    self.qyParm_unreadCount = 0;
    
    if (self.dataSourceArray.count > 0) {
        [self.tableView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0] atScrollPosition:UITableViewScrollPositionBottom animated:animated];
    }
}



- (void)didMoveToParentViewController:(UIViewController *)parent {
    
    if (parent == nil) {
        
        [[TIMGroupManager sharedInstance]quitGroup:self.qyParm_publicModel.room_id succ:^{
            kLog(@"---退出群成功");
            
            
        } fail:^(int code, NSString *msg) {
            kLog(@"---退出群失败=code=%d+msg=@%@", code, msg);
        }];
        
        
        [self.qyParm_headlineView qyFunc_deallocView];
    }
    
}

- (QYCLA_PublicHotChatHeadlineView *)qyParm_headlineView {
    
    if (!_qyParm_headlineView) {
        QYCLA_PublicHotChatHeadlineView *qyParm_headlineView = [[QYCLA_PublicHotChatHeadlineView alloc] init];
        qyParm_headlineView.frame = CGRectMake(0, 0, self.view.width, self.qyParm_headline_height);
        _qyParm_headlineView = qyParm_headlineView;
    }
    return _qyParm_headlineView;
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (QYCLA_BaseGiftMaskView *)qyParm_giftView {
    
    if (!_qyParm_giftView) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        [self.view addSubview:qyParm_giftView];
        _qyParm_giftView = qyParm_giftView;
        
        kWeakObj(self);
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
            kStrongObj(self);
        };
    }
    return _qyParm_giftView;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    kLog(@"---%@销毁了", self);
    
}

- (void)listWillAppear{
    [self qyFunc_getData];
}

- (void)listDidDisappear{
    [self.inputView reset];
}

- (UIView *)listView{
    return self.view;
}

@end
