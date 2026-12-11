
#import "QYCLA_PrivateChatDetailBaseController.h"
#import "QYCLA_PrivateChatDetailBaseCell.h"
#import "QYCLA_PrivateChatDetailWordCell.h"
#import "QYCLA_PrivateChatDetailVoiceCell.h"
#import "QYCLA_PrivateChatDetailVideoCell.h"
#import "QYCLA_PrivateChatDetailPhotoCell.h"
#import "QYCLA_PrivateChatDetailGiftCell.h"
#import "QYCLA_PrivateChatDetailNoticeCell.h"
#import "QYCLA_XZPrivateChatExpressionCell.h"
#import "QYCLA_XZPrivateChatDetailCallWordLayout.h"

#import "QYCLA_PrivateChatDetailMatchCell.h"
#import "QYCLA_PrivateChatDetailMatchLayout.h"

#import "QYCLA_PrivateChatDetailBtwLayout.h"
#import "QYCLA_PrivateChatDetailBtwCell.h"

#import "QYCLA_PrivateChatXdlmLayout.h"
#import "QYCLA_PrivateChatXdlmCell.h"
#import "QYCLA_PrivateChatRedCell.h"

#import "QYCLA_PrivateChatDetailHiCell.h"
#import "QYCLA_PrivateChatDetailInviteRoomCell.h"
#import "QYCLA_PrivateChatDetailOrderCell.h"
#import <ImSDK/ImSDK.h>
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_YYPhotoGroupView.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_HNPrivateChatVideoPlayerController.h"
#import "QYCLA_HomePageBaseController.h"
#import "QYCLA_YZEUploadProcessTool.h"
#import "QYCLA_CZHFileManager.h"

#import "LEEAlert.h"
#import "QYCLA_XZSubmitResultsVC.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_XZOrderDetailVC.h"
#import "QYCLA_GiftClassModel.h"

#import "QYCLA_GrabSingViewModel.h"
#import "QYCLA_NewEvaluationVC.h"
#import "QYCLA_UserCertificationController.h"

@interface QYCLA_PrivateChatDetailBaseController ()< YZEPrivateChatDetailVoiceCellDelegate, YZEPrivateChatDetailPhotoCellDelegate, YZEPrivateChatDetailVideoCellDelegate, YZEPrivateChatDetailBaseCellDelegate, YZEPrivateChatDetailOrderCellDelegate,QYCLA_PrivateChatDetailBtwCellDelegate>

@property (nonatomic, strong) NSMutableArray *qyParm_msgArr;

@property (nonatomic, strong) TIMMessage *qyParm_lastMessage;
@property (nonatomic, strong) NSString *qyParm_lastTime;
@property (nonatomic, strong) TIMConversation *qyParm_conversation;
@property (nonatomic, strong) QYCLA_PrivateChatDetailVoiceLayout *qyParm_playingLayout;
@property (nonatomic, assign) BOOL needRequestGift;

@property(nonatomic, copy) NSString *is_stranger;
@end

@implementation QYCLA_PrivateChatDetailBaseController



- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [QYCLA_CommonRequestManager qyFunc_cleanUnreadWithParameters:@{kHMD("to_user_id"):self.user_id} qySucHandler:^(id  _Nonnull responseObject) {

    }];
    [self qyFunc_pauseWithLayout:self.qyParm_playingLayout];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.qyParm_lastTime = @"0";

    [self qyFunc_initTIMManager];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_AddRefresh];
    
//    [self qyFunc_getData];
    
    [self hn_addObserver];
}

- (void)setUserModel:(QYCLA_UserModel *)userModel{
    _userModel = userModel;
    [self qyFunc_getData];
}

- (void)hn_addObserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didReceiveNormalMessage:) name:qyParm_MCOPrivateChatSendByOtherSuccessNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_sendBySelfNotInPrivateChat:) name:qyParm_MCOSendBySelfNotInPrivateChatSuccessNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_revokeMessage:) name:qyParm_MCOMessageDeletedByServiceNotification object:nil];
}


- (void)qyFunc_initTIMManager {
    
    self.qyParm_conversation = [[TIMManager sharedInstance] getConversation:TIM_C2C receiver:self.user_id];
    
    kWeakObj(self);
    [self.qyParm_conversation setReadMessage:self.qyParm_lastMessage succ:^{
        kStrongObj(self);
        
        if (self.qyParm_updateUnread) {
            self.qyParm_updateUnread();
        }else{
            if (self.user_id.isNotBlank) {
                [QYCLA_MGJRouter openURL:qyParm_MCOVoiceRoomDialogReadedRouter withUserInfo:@{@"user_id":self.user_id} completion:nil];

            }
        }
    } fail:^(int code, NSString *msg) {
        
    }];
    
    
    
}

- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, self.view.height - kNavigationBarHeight) style:UITableViewStylePlain];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.backgroundColor = kBackgroundColor;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    UITapGestureRecognizer *gestureRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tableViewClickEvent)];
    gestureRecognizer.numberOfTapsRequired = 1;
    gestureRecognizer.cancelsTouchesInView = NO;
    [tableView addGestureRecognizer:gestureRecognizer];
    
    
    [tableView registerClass:[QYCLA_XZPrivateChatExpressionCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZPrivateChatExpressionCell")];

}

- (void)qyFunc_tableViewClickEvent {
    
    
}


- (void)qyFunc_AddRefresh {
    
    MJWeakSelf
    
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        
    
        
        [weakSelf qyFunc_getData];
        
    }];
    
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = self.user_id;

    parameters[kHMD("pagesize")] = @(20);



    parameters[kHMD("last_chat_id")] = @"";




    if (self.dataSourceArray.count>0) {
        NSDictionary *msg = self.qyParm_msgArr.firstObject;
        if ([msg objectForKey:kHMD("user_chat_id")]) {
            parameters[kHMD("last_chat_id")] = [msg objectForKey:kHMD("user_chat_id")];
        }
    }
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/chatList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [weakSelf.tableView.mj_header endRefreshing];
        NSArray *arr = [[responseObject objectForKey:@"d"] objectForKey:@"list"];

        if ([[responseObject objectForKey:@"d"] objectForKey:@"is_stranger"]) {

            NSString *str1 = [NSString stringWithFormat:@"%@",[[responseObject objectForKey:@"d"] objectForKey:@"is_stranger"]];
            if (str1.isNotBlank) {
                weakSelf.is_stranger = str1;
            }
        }
        


        if(arr.count != 0){
            weakSelf.qyParm_lastMessage = arr[arr.count - 1];
        }
        if (arr.count < qyParm_MCOListMaxcount) {
            weakSelf.tableView.mj_header.hidden = YES;
        }
        NSMutableArray *uiMsgs = [weakSelf transUIMsgFromIMMsgByBackstage:arr];
        
        if (weakSelf.qyParm_endRefresh) {
            weakSelf.qyParm_endRefresh();
        }
        
        dispatch_async(dispatch_get_main_queue(), ^{
            if(uiMsgs.count != 0){
                BOOL qyParm_firstLoad = YES;
                if(weakSelf.dataSourceArray.count != 0){
                    qyParm_firstLoad = NO;
                }
                NSString *qyParm_lastTime = @"0";




                if (uiMsgs.count >2 && !weakSelf.needRequestGift) {
                    BOOL qyParm_requst = true;
                    for (NSInteger i = 0; i < 3; i++) {
                        QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = uiMsgs[i];
                        if (![qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                            qyParm_requst = false;
                            break;
                        }
                    }
                    weakSelf.needRequestGift = qyParm_requst;
                }

                
                for (NSInteger i = 0; i < uiMsgs.count; i++) {
                    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = uiMsgs[i];
                    qyParm_chatModel.lastTime = qyParm_lastTime;
                    if (i == uiMsgs.count - 1) {
                        qyParm_chatModel.lastTime = @"0";




                    }
                    [weakSelf hn_distinguishTypeWithChatModel:qyParm_chatModel dataSourceArray:weakSelf.dataSourceArray];
                    qyParm_lastTime = qyParm_chatModel.time;
                }
                weakSelf.qyParm_lastTime = qyParm_lastTime;
                if (weakSelf.needRequestGift == YES) {
                    [weakSelf qyFunc_requestGiftWarning];
                }
                if (weakSelf.dataSourceArray.count > 0) {
                    float height1 = weakSelf.tableView.contentSize.height;
                    [weakSelf.tableView reloadData];
                    if (qyParm_firstLoad == YES) {
                        [weakSelf qyFunc_scrollToBottomWithAnimated:NO];
                    } else {
                        float height2 = weakSelf.tableView.contentSize.height;
                        float qyParm_difference = height2 - height1;
                        if (weakSelf.dataSourceArray) {
                            qyParm_difference = qyParm_difference - 50;
                        }
                        [weakSelf.tableView setContentOffset:CGPointMake(0, qyParm_difference) animated:NO];
                    }
                }
                
              
            }
        });
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf.tableView.mj_header endRefreshing];
    }];
}


- (void)qyFunc_requestGiftWarning {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = self.user_id;;

    parameters[@"category"] = kHMD("three_consecutive_replies");



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/notificationSend") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    __block QYCLA_PrivateChatDetailBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    QYCLA_PrivateChatDetailBaseCell *cell = nil;
    
    if ([layout isKindOfClass:[QYCLA_PrivateChatDetailInviteRoomLayout class]]) {
        
        cell = [QYCLA_PrivateChatDetailInviteRoomCell qyFunc_cellWithTableView:tableView];
        cell.userId = self.user_id;
        
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailNoticeLayout class]]) {
        
        cell = [QYCLA_PrivateChatDetailNoticeCell qyFunc_cellWithTableView:tableView];
        cell.userId = self.user_id;
        cell.indexPath = indexPath;
        [cell qyFunc_setCellDataWithLayout:layout];
        return cell;
        
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailHiLayout class]]) {
        
        cell = [QYCLA_PrivateChatDetailHiCell qyFunc_cellWithTableView:tableView];
        cell.userId = self.user_id;
        
    }  else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailWordLayout class]]) {
        
        cell = [QYCLA_PrivateChatDetailWordCell qyFunc_cellWithTableView:tableView];
        cell.userId = self.user_id;
        
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailVoiceLayout class]]) {
        
        cell = [QYCLA_PrivateChatDetailVoiceCell qyFunc_cellWithTableView:tableView];
        cell.userId = self.user_id;

    } else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailPhotoLayout class]]) {
        
        cell = [QYCLA_PrivateChatDetailPhotoCell qyFunc_cellWithTableView:tableView];
        cell.userId = self.user_id;
 
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailVideoLayout class]]) {
        
        cell = [QYCLA_PrivateChatDetailVideoCell qyFunc_cellWithTableView:tableView];
        cell.userId = self.user_id;
  
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailGiftLayout class]]) {
        
        cell = [QYCLA_PrivateChatDetailGiftCell qyFunc_cellWithTableView:tableView];
        cell.userId = self.user_id;
   
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailOrderLayout class]]) {
        
        QYCLA_PrivateChatDetailOrderCell *cell1 = [QYCLA_PrivateChatDetailOrderCell qyFunc_cellWithTableView:tableView];
        cell1.orderCellDelegate = self;
        cell = cell1;
        cell.userId = self.user_id;
    
    } else if ([layout isKindOfClass:[QYCLA_XZPrivateChatDetailExpressionLayout class]]) {
        
        QYCLA_XZPrivateChatExpressionCell *cell1 = [QYCLA_XZPrivateChatExpressionCell qyFunc_cellWithTableView:tableView];
        cell = cell1;
        cell.userId = self.user_id;
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailMatchLayout class]]) {
        QYCLA_PrivateChatDetailMatchCell *cell1 = [QYCLA_PrivateChatDetailMatchCell qyFunc_cellWithTableView:tableView];
        cell = cell1;
        [cell qyFunc_setCellDataWithLayout:layout];
        return cell;
        
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatDetailBtwLayout class]]) {
        
        QYCLA_PrivateChatDetailBtwCell *cell1 = [QYCLA_PrivateChatDetailBtwCell qyFunc_cellWithTableView:tableView];
        cell1.btwCellDelegate = self;
        cell = cell1;
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatXdlmLayout class]]) {
        QYCLA_PrivateChatXdlmCell *cell1 = [QYCLA_PrivateChatXdlmCell qyFunc_cellWithTableView:tableView];
        cell = cell1;
    } else if ([layout isKindOfClass:[QYCLA_PrivateChatRedLayout class]]) {
        QYCLA_PrivateChatRedCell *cell1 = [QYCLA_PrivateChatRedCell qyFunc_cellWithTableView:tableView];
        cell = cell1;
    }else {
        cell = [QYCLA_PrivateChatDetailWordCell qyFunc_cellWithTableView:tableView];
        cell.userId = self.user_id;
    }
    
    
    cell.delegate = self;
    cell.indexPath = indexPath;
    [cell qyFunc_setCellDataWithLayout:layout];
    return cell;

    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    
    QYCLA_PrivateChatDetailBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    if ([cell isKindOfClass:[QYCLA_PrivateChatDetailMatchCell class]]) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:layout.qyParm_chatModel.toUser.user_id];
    }else if ([cell isKindOfClass:[QYCLA_PrivateChatDetailOrderCell class]]) {
        QYCLA_PrivateChatDetailOrderCell *detailCell = (QYCLA_PrivateChatDetailOrderCell *)cell;
        QYCLA_XZOrderDetailVC *vc = [[QYCLA_XZOrderDetailVC alloc] init];
        QYCLA_OrderModel *model = [QYCLA_OrderModel yy_modelWithJSON:[detailCell.layout.qyParm_chatModel.order yy_modelToJSONString]];
        vc.qyParm_orderModel = model;
        XZOrderDetailVCType vctype = [detailCell.layout.qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] ? XZOrderDetailVCTypePayOrder : XZOrderDetailVCTypeGetOrder;
        vc.qyParm_vcType = vctype;
        [self.navigationController pushViewController:vc animated:YES];
    } else if ([cell isKindOfClass:[QYCLA_PrivateChatDetailWordCell class]] && layout.qyParm_chatModel.chatType == HNPrivateChatTypInvite) {
        
        

        [QYCLA_GrabSingViewModel GetCodeTeamId:layout.qyParm_chatModel.team_room_id UserId:layout.qyParm_chatModel.fromUser.user_id invite:nil  qySucHandler:^(NSDictionary * _Nonnull qyParm_dict) {
           NSString *cate = qyParm_dict[@"category"];



            NSString *qyParm_teamId = layout.qyParm_chatModel.team_room_id;
           if ([cate isEqualToString:kHMD("game")]) {

               qyParm_teamId = qyParm_dict[kHMD("game_id")];

               [QYCLA_GrabSingViewModel GoGameRoomId:qyParm_teamId InvitationCode:layout.qyParm_chatModel.fromUser.user_id enter_type:@"" qySucHandler:^(id  _Nonnull model) {




                   
               }];
           }else{
               [QYCLA_GrabSingViewModel GoTeamRoomWithRoomId:qyParm_teamId type:(XZGrabSingTypeShare) qySucHandler:^(NSArray * _Nonnull arrData) {
                   
               }];
           }
        }];
        
    }
}



- (void)qyFunc_cell:(QYCLA_PrivateChatDetailBaseCell *)cell didTouchAvatarWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout indexPath:(NSIndexPath *)indexPath {
    
    if (layout.qyParm_isSendBySelf == YES) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:layout.userInfo.user_id];

    } else {
        QYCLA_HomePageBaseController  *pageVC = nil;
        
        for (UIViewController *infoVC  in self.navigationController.childViewControllers) {
            
            if ([infoVC isKindOfClass:[QYCLA_HomePageBaseController class]]) {
                
                QYCLA_HomePageBaseController  *pageVC = (QYCLA_HomePageBaseController *)infoVC;
                if ([pageVC.user_id isEqualToString:self.user_id]) {
                    pageVC = pageVC;
                    
                    break;
                }
                
            }
        }
        
        if (pageVC) {
            [self.navigationController popToViewController:pageVC animated:YES];
        } else {
            pageVC = [[QYCLA_HomePageBaseController alloc] init];
            pageVC.user_id = self.user_id;
            [self.navigationController pushViewController:pageVC animated:YES];
            
        }
        
        kWeakObj(self);
        pageVC.qyParm_followHandler = ^(NSString * _Nonnull qyParm_isFollow) {
            kStrongObj(self);
            
            [self qyFunc_homePageFollowStatus:qyParm_isFollow];
            
        };
    }
}


- (void)qyFunc_cell:(QYCLA_PrivateChatDetailVoiceCell *)cell didTouchToListenVoiceWithLayout:(QYCLA_PrivateChatDetailVoiceLayout *)layout indexPath:(NSIndexPath *)indexPath {
    
    
    if ([QYCLA_CZHAudioPlayer shareInstance].isPlaying == YES) {
        
        if (layout.qyParm_chatModel.isPlaying == YES) {
            
            [self qyFunc_pauseWithLayout:layout];
            
        } else {
            
            [self qyFunc_pauseWithLayout:self.qyParm_playingLayout];
            
            [self qyFunc_playWithLayout:layout];
            
        }
    } else {
        
        [self qyFunc_playWithLayout:layout];
    }
}

- (void)qyFunc_playWithLayout:(QYCLA_PrivateChatDetailVoiceLayout *)layout {
    
    NSInteger index = [self.dataSourceArray indexOfObject:layout];
    
    self.qyParm_playingLayout = layout;
    
    QYCLA_PrivateChatDetailBaseModel *playModel = layout.qyParm_chatModel;
    
    playModel.isPlaying = YES;
    
    [layout qyFunc_layoutWithChatModel:playModel];
    
    QYCLA_PrivateChatDetailVoiceCell *cell = (QYCLA_PrivateChatDetailVoiceCell *)[self.tableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    
    
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        
        kWeakObj(self);
        [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:layout.qyParm_chatModel.file.fileUrl qyParm_finishPlayingHandler:^{
            kStrongObj(self);
            [self qyFunc_pauseWithLayout:self.qyParm_playingLayout];
        }];
        
    });
    
}


- (void)qyFunc_pauseWithLayout:(QYCLA_PrivateChatDetailVoiceLayout *)layout {
    
    NSInteger index = [self.dataSourceArray indexOfObject:layout];
    
    QYCLA_PrivateChatDetailBaseModel *playModel = layout.qyParm_chatModel;
    
    playModel.isPlaying = NO;
    
    [layout qyFunc_layoutWithChatModel:playModel];
    
    QYCLA_PrivateChatDetailVoiceCell *cell = (QYCLA_PrivateChatDetailVoiceCell *)[self.tableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    
    self.qyParm_playingLayout = nil;
    
}

- (void)qyFunc_cellDidTouchToAgreeWithLayout:(QYCLA_PrivateChatDetailBtwLayout *)layout indexPath:(NSIndexPath *)indexPath isAgree:(BOOL)isAgree{
    [QYCLA_CommonRequestManager qyFunc_btwOperationIntWithParameters:@{kHMD("intimacy_log_id"):layout.qyParm_chatModel.intimacy_relation.intimacy_log_id} isAccept:isAgree qySucHandler:^(id  _Nonnull responseObject) {

        NSInteger row = [self.dataSourceArray indexOfObject:layout];
        layout.qyParm_chatModel.intimacy_relation.operate_status = isAgree?@"1":@"2";

        [layout qyFunc_layoutWithChatModel:layout.qyParm_chatModel];
        [self.dataSourceArray replaceObjectAtIndex:row withObject:layout];
        [self.tableView reloadRow:row inSection:0 withRowAnimation:UITableViewRowAnimationNone];
    }];
}

- (void)qyFunc_cellDidTouchToSpiltWithLayout:(QYCLA_PrivateChatDetailBtwLayout *)layout indexPath:(NSIndexPath *)indexPath isAgree:(BOOL)isAgree{
    [QYCLA_CommonRequestManager qyFunc_btwAgreeSplitReWithParameters:@{kHMD("intimacy_log_id"):layout.qyParm_chatModel.intimacy_relation.intimacy_log_id} isAccept:isAgree qySucHandler:^(id  _Nonnull responseObject) {

        NSInteger row = [self.dataSourceArray indexOfObject:layout];
        layout.qyParm_chatModel.intimacy_relation.operate_status = isAgree?@"4":@"7";

        [layout qyFunc_layoutWithChatModel:layout.qyParm_chatModel];
        [self.dataSourceArray replaceObjectAtIndex:row withObject:layout];
        [self.tableView reloadRow:row inSection:0 withRowAnimation:UITableViewRowAnimationNone];
    }];
}

- (void)qyFunc_cell:(QYCLA_PrivateChatDetailOrderCell *)cell didTouchToAgreeWithLayout:(QYCLA_PrivateChatDetailOrderLayout *)layout indexPath:(NSIndexPath *)indexPath{
        
        if (cell.qyParm_isTechnician) {
            if (layout.qyParm_chatModel.order.order_status == OrderStatus_WaitingOrder) {
                [self requestCellUrl:qyParm_MCOTechnicianOrderAccept :layout];
            }else if (layout.qyParm_chatModel.order.order_status == OrderStatus_WaitingService){
                
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"请先和用户约定好陪伴时间，约定时间已到了再点击开始陪伴哦~" leftTitle:@"再等等" rightRititle:@"开始陪伴" rightAction:^{
                    [self requestCellUrl:qyParm_MCOTechnicianOrderSendStart :layout];
                }];
                
            }else{
                [self requestCellUrl:qyParm_MCOTechnicianOrderAccounting :layout];
            }
        }else{
            if (layout.qyParm_chatModel.order.order_status == OrderStatus_UserConfirmed){

                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:layout.qyParm_chatModel.user_content leftTitle:@"先不" rightRititle:@"确定" rightAction:^{
                

                [self requestCellUrl:qyParm_MCOTechnicianOrderConfirmFinish :layout successHandler:^{
                    QYCLA_NewEvaluationVC *vc = [[QYCLA_NewEvaluationVC alloc] init];
                    QYCLA_OrderModel *model = [QYCLA_OrderModel yy_modelWithJSON: [layout.qyParm_chatModel.order yy_modelToJSONString]];
                    model.user_avatar = layout.qyParm_chatModel.toUser.user_avatar;
                    model.user_nickname = layout.qyParm_chatModel.toUser.user_nickname;
                    vc.qyParm_orderModel = model;
                    [self presentPanModal:vc];
                    
                }];
                }];

            }
        }
}

- (void)requestCellUrl:(NSString*)url :(QYCLA_PrivateChatDetailOrderLayout *)layout{
    [self requestCellUrl:url :layout successHandler:^{
    }];
}

- (void)requestCellUrl:(NSString*)url :(QYCLA_PrivateChatDetailOrderLayout *)layout successHandler:(void (^)(void))block{
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:@{kHMD("order_id") : layout.qyParm_chatModel.order.order_id} qySucHandler:^(id  _Nonnull responseObject) {

        NSInteger row = [self.dataSourceArray indexOfObject:layout];
        [self refreshCellView:row :layout];
        if (block) {
            block();
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        NSInteger code = [responseObject[@"c"] intValue];



        if (code == 10078) {
            return;
        }
        NSInteger row = [self.dataSourceArray indexOfObject:layout];
        [self refreshCellViewByTen:row :layout];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:YES];
}


- (void)refreshCellView:(NSInteger)row :(QYCLA_PrivateChatDetailOrderLayout *)layout{

    layout.qyParm_chatModel.order.action_status = 1;
    [layout qyFunc_layoutWithChatModel:layout.qyParm_chatModel];
    [self.dataSourceArray replaceObjectAtIndex:row withObject:layout];
    [self.tableView reloadRow:row inSection:0 withRowAnimation:UITableViewRowAnimationNone];
}

- (void)refreshCellViewByTen:(NSInteger)row :(QYCLA_PrivateChatDetailOrderLayout *)layout{

    layout.qyParm_chatModel.order.action_status = -1;
    [layout qyFunc_layoutWithChatModel:layout.qyParm_chatModel];
    [self.dataSourceArray replaceObjectAtIndex:row withObject:layout];
    [self.tableView reloadRow:row inSection:0 withRowAnimation:UITableViewRowAnimationNone];
}


- (void)qyFunc_cell:(QYCLA_PrivateChatDetailPhotoCell *)cell didTouchToBrowsePhotoWithLayout:(QYCLA_PrivateChatDetailPhotoLayout *)layout indexPath:(NSIndexPath *)indexPath {
    
    [self hn_browsePhotoWithCell:cell layout:layout indexPath:indexPath qyParm_isFlash:NO];
    
}

- (void)hn_browsePhotoWithCell:(QYCLA_PrivateChatDetailPhotoCell *)cell layout:(QYCLA_PrivateChatDetailPhotoLayout *)layout indexPath:(NSIndexPath *)indexPath  qyParm_isFlash:(BOOL)qyParm_isFlash {
    
    
    QYCLA_PrivateChatDetailBaseModel *playModel = layout.qyParm_chatModel;
    
    NSMutableArray *items = [NSMutableArray new];
    
    YYPhotoGroupItem *item = [YYPhotoGroupItem new];
    UIView *qyParm_fromView = cell.qyParm_photoImageView;
    item.qyParm_thumbView = cell.qyParm_photoImageView;
    item.qyParm_largeImageURL = [NSURL URLWithString:playModel.file.fileUrl];
    [items addObject:item];
    
    
    QYCLA_YYPhotoGroupView *view = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:items];
    [view qyFunc_presentFromImageView:qyParm_fromView toContainer:self.navigationController.tabBarController.view animated:YES completion:^{
        
        if (qyParm_isFlash == YES) {
            [cell qyFunc_setCellDataWithLayout:layout];
        }
    } qyParm_isFlash:qyParm_isFlash];
}

- (void)qyFunc_cell:(QYCLA_PrivateChatDetailVideoCell *)cell didTouchToBrowseVideoWithLayout:(QYCLA_PrivateChatDetailVideoLayout *)layout indexPath:(NSIndexPath *)indexPath {
    
    
    [self hn_browseVideoWithCell:cell layout:layout indexPath:indexPath];
    
    
}

- (void)hn_browseVideoWithCell:(QYCLA_PrivateChatDetailVideoCell *)cell layout:(QYCLA_PrivateChatDetailVideoLayout *)layout indexPath:(NSIndexPath *)indexPath{
    QYCLA_HNPrivateChatVideoPlayerController *qyParm_videoPlayer = [[QYCLA_HNPrivateChatVideoPlayerController alloc] init];
    if (layout.qyParm_chatModel.file.fileUrl.isNotBlank) {
        qyParm_videoPlayer.qyParm_videoUrl = [NSURL URLWithString:layout.qyParm_chatModel.file.fileUrl];
    } else {
        
        NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeVideo];
        
        NSString *imageFilePath = [giftIconDirectory stringByAppendingPathComponent:layout.qyParm_chatModel.file.videoExtension];
        
        qyParm_videoPlayer.qyParm_videoUrl = [NSURL fileURLWithPath:imageFilePath];
    }
    qyParm_videoPlayer.modalPresentationStyle = UIModalPresentationOverCurrentContext;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentViewController:qyParm_videoPlayer animated:YES completion:nil];
}




- (void)qyFunc_homePageFollowStatus:(NSString *)qyParm_follow {
    
    
}

- (void)qyFunc_sendMessageWithText:(NSString *)text {
    
    NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
    dataDic[@"content"] = text;


    dataDic[@"msgType"] = kHMD("word");



    
    [self qyFunc_sendMessageWithParameters:dataDic];
    
}
- (void)qyFunc_sendMessageWithPhoto {
    
    self.maxImagesCount = 9;
    self.allowPickingGif = YES;
    self.allowPickingVideo = NO;
    self.allowPickingImage = YES;
    self.uploadByself = YES;
    self.allowTakePicture = YES;
    kWeakObj(self);
    [self qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        kStrongObj(self);
        
        
        [QYCLA_YZEUploadProcessTool qyParm_uploadFileWithFilePath:url type:CZHUploadFilePhoto qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
            [self hn_sendPhotoUrlString:qyParm_urlString];
        } qyFiaHandler:^{
            
        }];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } progressHandler:^(CGFloat progress) {
        
    }];
    
}


- (void)qyFunc_taskPhoto {
    
    [self qyFunc_takePhotoWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        
        [self hn_sendPhotoUrlString:url];
        
    }];
    
}


- (void)hn_sendPhotoUrlString:(NSString *)qyParm_urlString {






    
    
    NSMutableDictionary *file = [NSMutableDictionary dictionary];
    file[kHMD("duration")] = @(0);


    file[kHMD("fileUrl")] = qyParm_urlString;


    
    NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
    dataDic[kHMD("file")] = file;


    dataDic[@"msgType"] = kHMD("image");



    
    [self qyFunc_sendMessageWithParameters:dataDic];
}

- (void)qyFunc_sendGiftUrlString:(XZGiftItemBaseModel *)model {
    





    
    
    NSMutableDictionary *file = [NSMutableDictionary dictionary];
    file[kHMD("duration")] = @(0);


    file[kHMD("fileUrl")] = model.expression_gif_image;


    
    NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
    dataDic[kHMD("file")] = file;


    dataDic[@"msgType"] = kHMD("expression");



    dataDic[@"content"] = @"[表情]";
    dataDic[kHMD("emotionId")] = model.expression_id;

    
    [self qyFunc_sendMessageWithParameters:dataDic];
    
}

- (void)qyFunc_sendMessageWithHi {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = self.user_id;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/sayHi") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];


        NSString *say_hi_content = [data valueForKey:kHMD("say_hi_content")];
        
        NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
        dataDic[@"content"] = say_hi_content;
        dataDic[@"msgType"] = kHMD("say_hi");
        [self qyFunc_sendMessageWithParameters:dataDic];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)qyFunc_sendMessageWithHiMsg:(NSString *)msg {
    
    NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
    dataDic[@"content"] = msg;


    dataDic[@"msgType"] = kHMD("say_hi");



    [self qyFunc_sendMessageWithParameters:dataDic];
    
}

- (void)qyFunc_sendMessageWithVoicePath:(NSString *)voicePath {
    
    NSInteger duration = [QYCLA_CZHAvRelationTool czh_getLocalAvTimeWithLocalPath:voicePath];
    
    
    NSMutableDictionary *file = [NSMutableDictionary dictionary];
    file[kHMD("duration")] = @(duration);


    NSString *wavLocalPath;
    if ([voicePath hasSuffix:kHMD("amr")]) {

        wavLocalPath = [QYCLA_CZHFileManager czh_voiceUrlIsExistInLocalWithLastPathComponent:[voicePath lastPathComponent]];
        if (wavLocalPath.length <= 0) {
            wavLocalPath = [QYCLA_CZHFileManager czh_convertAMRToWavWithVoiceFilePath:voicePath];
        }
        [QYCLA_CZHFileManager czh_removeFile:voicePath];
    } else {
        wavLocalPath = voicePath;
    }
    file[kHMD("fileUrl")] = wavLocalPath;


    
    NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
    dataDic[kHMD("file")] = file;


    dataDic[@"msgType"] = kHMD("voice");




    
    NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
    qyParm_toUser[@"user_avatar"] = self.userModel.user_avatar;
    qyParm_toUser[@"user_id"] = self.user_id;
    qyParm_toUser[@"user_nickname"] = self.userModel.user_nickname;


    
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailManager qyFunc_getChatModelWithParameters:dataDic qyParm_toUser:qyParm_toUser];
    
    QYCLA_PrivateChatDetailBaseLayout *layout = [self qyFunc_addModelToArrayWithModel:qyParm_chatModel];
    
    NSInteger row = [self.dataSourceArray indexOfObject:layout];
    
    [QYCLA_YZEUploadProcessTool qyParm_uploadFileWithFilePath:voicePath type:CZHUploadFileAudio qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
        
        [self.tableView beginUpdates];
        
        [self.dataSourceArray removeObject:layout];
        [self.tableView deleteRowAtIndexPath:[NSIndexPath indexPathForRow:row inSection:0] withRowAnimation:UITableViewRowAnimationNone];
        [self.qyParm_msgArr removeObjectAtIndex:row];
        [self.tableView endUpdates];
        
        [self qyFunc_sendVoiceUrlString:qyParm_urlString duration:duration];
    } qyFiaHandler:^{
        
    }];
    
}

- (void)qyFunc_sendVoiceUrlString:(NSString *)qyParm_urlString duration:(NSInteger)duration {
    
    NSMutableDictionary *file = [NSMutableDictionary dictionary];
    file[kHMD("duration")] = @(duration);


    file[kHMD("fileUrl")] = qyParm_urlString;


    
    NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
    dataDic[kHMD("file")] = file;


    dataDic[@"msgType"] = kHMD("voice");




    
    [self qyFunc_sendMessageWithParameters:dataDic];
    
}


- (void)qyFunc_sendMessageWithVideo {
    
    self.maxImagesCount = 1;
    self.allowPickingGif = NO;
    self.allowPickingVideo = YES;
    self.allowPickingImage = NO;
    self.uploadByself = YES;
    
    kWeakObj(self);
    [self qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        kStrongObj(self);
        
        [self qyFunc_sendVideoWithUrlString:url];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } progressHandler:^(CGFloat progress) {
        
    }];
    
}

- (void)qyFunc_sendVideoWithUrlString:(NSString *)qyParm_urlString {
    
    UIImage *cover = self.selectedPhotos.firstObject;
    
    NSString *coverFileName = [[[qyParm_urlString lastPathComponent] lowercaseString] stringByReplacingOccurrencesOfString:kHMD("mp4") withString:kHMD("png")];

    
    __block NSInteger row;
    __block QYCLA_PrivateChatDetailBaseLayout *layout;
    
    
    dispatch_group_t group = dispatch_group_create();
    
    __block NSString *qyParm_videoUrl;
    __block NSString *coverUrl;
    
    dispatch_group_enter(group);
    
    dispatch_group_async(group, dispatch_get_global_queue(0, 0), ^{
        
        
        [QYCLA_YZEUploadProcessTool qyParm_uploadFileWithFilePath:qyParm_urlString type:CZHUploadFileVideo qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
            dispatch_group_leave(group);
            qyParm_videoUrl = qyParm_urlString;
        } qyFiaHandler:^{
            dispatch_group_leave(group);
        }];
        
    });
    
    dispatch_group_enter(group);
    
    dispatch_group_async(group, dispatch_get_global_queue(0, 0), ^{
        
        [QYCLA_CZHFileTool qyFunc_writeImageToFileWithImage:cover imageFileName:coverFileName successBlock:^(NSString * _Nonnull newFilePath) {
            
            dispatch_async(dispatch_get_main_queue(), ^{
                
                NSMutableDictionary *file = [NSMutableDictionary dictionary];
                
                file[kHMD("duration")] = @(0);


                file[kHMD("videoPath")] = qyParm_urlString;

                file[kHMD("videoCoverPath")] = newFilePath;

                file[kHMD("videoExtension")] = [qyParm_urlString lastPathComponent];

                
                NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
                dataDic[kHMD("file")] = file;


                dataDic[@"msgType"] = @"video";



                
                NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
                qyParm_toUser[@"user_avatar"] = self.userModel.user_avatar;
                qyParm_toUser[@"user_id"] = self.user_id;
                qyParm_toUser[@"user_nickname"] = self.userModel.user_nickname;


                
                QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailManager qyFunc_getChatModelWithParameters:dataDic qyParm_toUser:qyParm_toUser];
                
                layout = [self qyFunc_addModelToArrayWithModel:qyParm_chatModel];
                
                row = [self.dataSourceArray indexOfObject:layout];
                
            });
            
            [QYCLA_YZEUploadProcessTool qyParm_uploadFileWithFilePath:newFilePath type:CZHUploadFilePhoto qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
                coverUrl = qyParm_urlString;
                dispatch_group_leave(group);
            } qyFiaHandler:^{
                dispatch_group_leave(group);
            }];
            
            
        } qyFiaHandler:^{
            dispatch_group_leave(group);
        }];
        
    });
    
    dispatch_group_notify(group, dispatch_get_main_queue(), ^{
        
        if (coverUrl.length <=0 || qyParm_videoUrl.length <= 0) {
            [Toast showTipsViewWithString:@"视频发送失败"];
            return ;
        };
        
        [self.tableView beginUpdates];
        
        [self.dataSourceArray removeObject:layout];
        [self.tableView deleteRowAtIndexPath:[NSIndexPath indexPathForRow:row inSection:0] withRowAnimation:UITableViewRowAnimationNone];
        [self.qyParm_msgArr removeObjectAtIndex:row];
        [self.tableView endUpdates];
        
        
        NSMutableDictionary *file = [NSMutableDictionary dictionary];
        file[kHMD("duration")] = @(0);


        file[kHMD("fileUrl")] = qyParm_videoUrl;


        file[kHMD("videoCoverUrl")] = coverUrl;

        
        NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
        dataDic[kHMD("file")] = file;


        dataDic[@"msgType"] = @"video";



        
        [self qyFunc_sendMessageWithParameters:dataDic];
        
    });
}



- (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters needAdd:(BOOL)needAdd {
    if (self.is_stranger.isNotBlank) {
        [parameters setObject:self.is_stranger forKey:@"is_stranger"];
    }
    NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
    qyParm_toUser[@"user_avatar"] = self.userModel.user_avatar;
    qyParm_toUser[@"user_id"] = self.user_id;
    qyParm_toUser[@"user_nickname"] = self.userModel.user_nickname;

    __block QYCLA_PrivateChatDetailBaseLayout *layout;
    __block NSInteger row;
    
    [QYCLA_PrivateChatDetailManager qyFunc_sendMessageWithParameters:parameters qyParm_toUser:qyParm_toUser prepareHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        
        [QYCLA_MGJRouter openURL:kHMD("xz_/pushAAAAAAA")];


        
        
        if (needAdd == YES) {
            
            layout = [self qyFunc_addModelToArrayWithModel:qyParm_chatModel];
            
            row = [self.dataSourceArray indexOfObject:layout];
        }
        
    } qySucHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        
        if (self.qyParm_megBackBlock) {
            self.qyParm_megBackBlock(qyParm_chatModel);
        }
        
    } failHandler:^(int code, NSString * _Nonnull msg, QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        
        if (needAdd == YES) {
            
            if (code == 120007) return;
            
            if (code == 120006){
                qyParm_chatModel.timStatus = Msg_Status_UFail;
            }else{
                qyParm_chatModel.timStatus = Msg_Status_Fail;
            }
            
            if (code == 120009){
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:msg leftTitle:@"取消"  rightRititle:@"实名" rightAction:^{
                    QYCLA_UserCertificationController * vc2 = [[QYCLA_UserCertificationController alloc] init];
                    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
                    [vc.navigationController pushViewController:vc2 animated:YES];
                }];
            }
            
            [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
            
            [self.tableView reloadRow:row inSection:0 withRowAnimation:UITableViewRowAnimationNone];
            
            [Toast showTipsViewWithString:msg];
        }
    }];
}


- (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters {
    
    [self qyFunc_sendMessageWithParameters:parameters needAdd:YES];
    
}




- (void)qyFunc_didReceiveNormalMessage:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    if (data == nil) {
        return;;
    }
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailBaseModel qyFunc_modelWithJson:data];
    
    
    if (([qyParm_chatModel.toUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && [qyParm_chatModel.fromUser.user_id isEqualToString:self.user_id]) || ([qyParm_chatModel.toUser.user_id isEqualToString:self.user_id] && [qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id])) {
        
        kWeakObj(self);
        [self.qyParm_conversation setReadMessage:nil succ:^{
            kStrongObj(self);
            if (self.qyParm_updateUnread) {
                self.qyParm_updateUnread();
            }else{
                [QYCLA_MGJRouter openURL:qyParm_MCOVoiceRoomDialogReadedRouter withUserInfo:@{@"user_id":self.user_id} completion:nil];



            }
        } fail:^(int code, NSString *msg) {
        }];
        
        [self.qyParm_msgArr addObject:[self.qyParm_conversation getLastMsg]?[self.qyParm_conversation getLastMsg]:@""];




        [self qyFunc_addModelToArrayWithModel:qyParm_chatModel];
    }
}


- (void)qyFunc_sendBySelfNotInPrivateChat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailBaseModel qyFunc_modelWithJson:data];
    
    
    if (([qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && [qyParm_chatModel.toUser.user_id isEqualToString:self.user_id]) || ([qyParm_chatModel.fromUser.user_id isEqualToString:self.user_id] && [qyParm_chatModel.toUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id])) {
        
        
        
        
        [self qyFunc_addModelToArrayWithModel:qyParm_chatModel];
        
    }
    
}


- (void)qyFunc_revokeMessage:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSInteger MsgSeq = [[NSString stringWithFormat:@"%@", [data valueForKey:@"MsgSeq"]] integerValue];
    NSString *from_user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"from_user_id"]];
    NSString *qyParm_to_user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"to_user_id"]];
    
    if (([from_user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && [qyParm_to_user_id isEqualToString:self.user_id]) || ([from_user_id isEqualToString:self.user_id] && [qyParm_to_user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id])) {
        
        
        NSMutableArray *mutable = [NSMutableArray arrayWithArray:self.dataSourceArray];
        
        [Toast showTipsViewWithString:@"内容违规已被删除!"];
        
        for (QYCLA_PrivateChatDetailBaseLayout *layout in mutable) {
            
            if (layout.qyParm_chatModel.msgSeq == MsgSeq) {
                
                NSInteger index = [self.dataSourceArray indexOfObject:layout];
                [self.dataSourceArray removeObject:layout];
                [self.tableView beginUpdates];
                [self.tableView deleteRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:index inSection:0]] withRowAnimation:UITableViewRowAnimationFade];
                [self.qyParm_msgArr removeObjectAtIndex:index];
                [self.tableView endUpdates];
                [self qyFunc_scrollToBottomWithAnimated:YES];
                
                return;
            }
        }
        
        
        
    }
    
    
    
    
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_PrivateChatDetailBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    return layout.cellHeight;
    
}

- (NSMutableArray *)transUIMsgFromIMMsgByBackstage:(NSArray *)msgs
{
    NSMutableArray *uiMsgs = [NSMutableArray array];
    for (NSInteger k = 0; k < msgs.count; k++) {
        NSDictionary *msg = msgs[k];
        
        NSString *jsonString = [msg objectForKey:kHMD("user_chat_extra")];

        NSDictionary * msgDict = @{};
        if (jsonString.isNotBlank) {
            msgDict = [QYCLA_YZEGlobalTool qyFunc_convertJsonStringIntoObjectWithJsonString:jsonString];
        }
    
        if ([msgDict objectForKey:@"data"]) {

            QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailBaseModel yy_modelWithJSON:[msgDict objectForKey:@"data"]];

            if (qyParm_chatModel) {
                if (([qyParm_chatModel.fromUser.user_id isEqualToString:self.user_id] && [qyParm_chatModel.toUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) || ([qyParm_chatModel.toUser.user_id isEqualToString:self.user_id] && [qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id])) {
                    [uiMsgs addObject:qyParm_chatModel];
                }
                
                qyParm_chatModel.user_chat_forbid_flg = [msg objectForKey:kHMD("user_chat_forbid_flg")];

                [self.qyParm_msgArr insertObject:msg atIndex:0];
            }
        }
    }
    return uiMsgs;
}



- (void)qyFunc_scrollToBottomWithAnimated:(BOOL)animated {
    
    if (self.dataSourceArray.count > 0) {
        [self.tableView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0] atScrollPosition:UITableViewScrollPositionBottom animated:animated];
    }
}


- (void)BhandleModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    QYCLA_UserModel *user = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    if ([qyParm_chatModel.toUser.user_id isEqualToString:user.user_id]) {
        qyParm_chatModel.fromUser.user_bubble_info = self.userModel.user_bubble_info;
        qyParm_chatModel.fromUser.user_frame_source = self.userModel.user_frame_source;
        qyParm_chatModel.fromUser.user_avatar_frame_svga = self.userModel.user_avatar_frame_svga;

        qyParm_chatModel.toUser.user_bubble_info = user.user_bubble_info;
        qyParm_chatModel.toUser.user_frame_source = user.user_frame_source;
        qyParm_chatModel.toUser.user_avatar_frame_svga = user.user_frame_source;
    }
    
    if ([qyParm_chatModel.toUser.user_id isEqualToString:self.user_id]) {
        qyParm_chatModel.fromUser.user_bubble_info = user.user_bubble_info;
        qyParm_chatModel.fromUser.user_frame_source = user.user_frame_source;
        qyParm_chatModel.fromUser.user_avatar_frame_svga = user.user_avatar_frame_svga;

        qyParm_chatModel.toUser.user_bubble_info = self.userModel.user_bubble_info;
        qyParm_chatModel.toUser.user_frame_source = self.userModel.user_frame_source;
        qyParm_chatModel.toUser.user_avatar_frame_svga = self.userModel.user_avatar_frame_svga;
    }
}


- (void)hn_distinguishTypeWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel dataSourceArray:(NSMutableArray *)dataSourceArray  {
    
    [self BhandleModel:qyParm_chatModel];
    
    
    QYCLA_PrivateChatDetailBaseLayout *layout;
    if (qyParm_chatModel.chatType == HNPrivateChatTypeRoomInvite) {
        
        layout = [[QYCLA_PrivateChatDetailInviteRoomLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray insertObject:layout atIndex:0];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeNotice || qyParm_chatModel.chatType == HNPrivateChatTypeBeat) {
        
        layout = [[QYCLA_PrivateChatDetailNoticeLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray insertObject:layout atIndex:0];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeHi) {
        
        layout = [[QYCLA_PrivateChatDetailHiLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray insertObject:layout atIndex:0];
        
    }  else if (qyParm_chatModel.chatType == HNPrivateChatTypeWord || qyParm_chatModel.chatType == HNPrivateChatTypInvite) {
        
        layout = [[QYCLA_PrivateChatDetailWordLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray insertObject:layout atIndex:0];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeVoice) {
        
        layout = [[QYCLA_PrivateChatDetailVoiceLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray insertObject:layout atIndex:0];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeVideo) {
        
        layout = [[QYCLA_PrivateChatDetailVideoLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray insertObject:layout atIndex:0];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeImage) {
        
        layout = [[QYCLA_PrivateChatDetailPhotoLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray insertObject:layout atIndex:0];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeGift) {
        
        layout = [[QYCLA_PrivateChatDetailGiftLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray insertObject:layout atIndex:0];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeOrder) {
        
        layout = [[QYCLA_PrivateChatDetailOrderLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray insertObject:layout atIndex:0];
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeEmoticons) {
        layout = [[QYCLA_XZPrivateChatDetailExpressionLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray insertObject:layout atIndex:0];
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypCallMsg) {
        layout = [[QYCLA_XZPrivateChatDetailCallWordLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray insertObject:layout atIndex:0];
    }else if (qyParm_chatModel.chatType == HNPrivateChatTypeMatch) {
        layout = [[QYCLA_PrivateChatDetailMatchLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray insertObject:layout atIndex:0];
    }else if (qyParm_chatModel.chatType == HNPrivateChatTypeRelation) {
        layout = [[QYCLA_PrivateChatDetailBtwLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray insertObject:layout atIndex:0];
    }else if (qyParm_chatModel.chatType == HNPrivateChatTypeXdlm) {
        layout = [[QYCLA_PrivateChatXdlmLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray insertObject:layout atIndex:0];
    }else if (qyParm_chatModel.chatType == HNPrivateChatTypeRedPack) {
        layout = [[QYCLA_PrivateChatRedLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray insertObject:layout atIndex:0];
    }
    
}


- (QYCLA_PrivateChatDetailBaseLayout *)qyFunc_addModelToArrayWithModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [self BhandleModel:qyParm_chatModel];
    
    
    [self.tableView beginUpdates];
    
    qyParm_chatModel.lastTime = self.qyParm_lastTime;
    self.qyParm_lastTime = qyParm_chatModel.time;
    
    if (self.dataSourceArray.count == 0) {
        
    }
    QYCLA_PrivateChatDetailBaseLayout *layout;
    if (qyParm_chatModel.chatType == HNPrivateChatTypeRoomInvite) {
        
        layout = [[QYCLA_PrivateChatDetailInviteRoomLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray addObject:layout];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeNotice) {
        
        layout = [[QYCLA_PrivateChatDetailNoticeLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray addObject:layout];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeHi) {
        
        layout = [[QYCLA_PrivateChatDetailHiLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray addObject:layout];
        
    }  else if (qyParm_chatModel.chatType == HNPrivateChatTypeWord || qyParm_chatModel.chatType == HNPrivateChatTypInvite) {
        
        layout = [[QYCLA_PrivateChatDetailWordLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray addObject:layout];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeVoice) {
        
        layout = [[QYCLA_PrivateChatDetailVoiceLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray addObject:layout];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeVideo) {
        
        layout = [[QYCLA_PrivateChatDetailVideoLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray addObject:layout];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeImage) {
        
        layout = [[QYCLA_PrivateChatDetailPhotoLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray addObject:layout];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeGift) {
        
        layout = [[QYCLA_PrivateChatDetailGiftLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray addObject:layout];
        
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeOrder) {
        
        layout = [[QYCLA_PrivateChatDetailOrderLayout alloc] init];
        
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        
        [self.dataSourceArray addObject:layout];
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypeEmoticons) {
        layout = [[QYCLA_XZPrivateChatDetailExpressionLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray addObject:layout];
    } else if (qyParm_chatModel.chatType == HNPrivateChatTypCallMsg) {
        layout = [[QYCLA_XZPrivateChatDetailCallWordLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray addObject:layout];
    }else if (qyParm_chatModel.chatType == HNPrivateChatTypeMatch) {
        layout = [[QYCLA_PrivateChatDetailMatchLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray addObject:layout];
    }else if (qyParm_chatModel.chatType == HNPrivateChatTypeRelation) {
        layout = [[QYCLA_PrivateChatDetailBtwLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray addObject:layout];
    }else if (qyParm_chatModel.chatType == HNPrivateChatTypeXdlm) {
        layout = [[QYCLA_PrivateChatXdlmLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray addObject:layout];
    }else if (qyParm_chatModel.chatType == HNPrivateChatTypeRedPack) {
        layout = [[QYCLA_PrivateChatRedLayout alloc] init];
        [layout qyFunc_layoutWithChatModel:qyParm_chatModel];
        [self.dataSourceArray addObject:layout];
    }


    
    if (self.qyParm_msgArr.count != self.dataSourceArray.count) {
        [self.qyParm_msgArr addObject:[self.qyParm_conversation getLastMsg]?[self.qyParm_conversation getLastMsg]:@""];




    }
    
    
    [self.tableView insertRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0]] withRowAnimation:UITableViewRowAnimationFade];
    
    [self.tableView endUpdates];
    
    if (self.dataSourceArray.count > 0) {
        [self qyFunc_scrollToBottomWithAnimated:YES];
    }
    
    return layout;
}







- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSMutableArray *)qyParm_msgArr{
    if (!_qyParm_msgArr) {
        _qyParm_msgArr = [NSMutableArray array];
    }
    return _qyParm_msgArr;
}

- (void)dealloc {
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    kLog(@"---%@销毁了", self);
}

@end
