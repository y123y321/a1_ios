
#import "QYCLA_VoiceRoomMessageController.h"
#import "QYCLA_VoiceRoomMessageNormalCell.h"
#import "QYCLA_VoiceRoomMessageContentCell.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
#import "QYCLA_VoiceRoomMessageGradientCell.h"
#import "QYCLA_VoiceRoomMessageChatCell.h"

#import "QYCLA_VoiceRoomMessageRedBagCell.h"
#import "QYCLA_RoomInviteOnSeatCell.h"

#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_VoiceRoomMessageGiftCell.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_BaseGiftDetailModel.h"
#import "QYCLA_VoiceRoomFollowRoomCell.h"
#import "QYCLA_VoiceRoomMessageBuyGuardModel.h"

#import "QYCLA_XZVioceRoomUpWheatCell.h"

#import "LEEAlert.h"
#import "QYCLA_RedEnvelopesGetDetailVC.h"
#import "QYCLA_VoiceRoomRedBagDetailView.h"
#import "QYCLA_XZVoiceExpressionCell.h"
#import "QYCLA_VoiceRoomMsgWarningCell.h"
#import "QYCLA_VoiceRoomGameLayout.h"
#import "QYCLA_VoiceRoomGameCell.h"
#import "QYCLA_VoiceRoomMessageSpgcetravel.h"
#import "QYCLA_VoiceRoomMessageLassonCattle.h"
#import "QYCLA_VoiceRoomMessageDragon.h"
#import "QYCLA_VoiceGameInfoModel.h"

@interface QYCLA_VoiceRoomMessageController ()<UITableViewDataSource, UITableViewDelegate,YZEVoiceRoomMessageRedBagCellDelegate,QYCLA_VoiceRoomMessageCommonLayoutDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) CAGradientLayer *qyParm_gradientLayer;

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_unreadButton;
@property (nonatomic, assign) NSInteger qyParm_unreadCount;
@property (nonatomic, assign) BOOL needShowUnread;
@property (nonatomic, assign) BOOL qyParm_isDragging;
@property (nonatomic, assign) NSInteger qyParm_msgCount;

@property (nonatomic, assign) CGFloat qyParm_beginDraggingOffsetY;


@property (nonatomic, strong) NSMutableArray *needShowArray;
@end

@implementation QYCLA_VoiceRoomMessageController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.qyParm_unreadCount = 0;
    
    [self qyFunc_setUpView];
    
    if ([self.type isEqualToString:@"game"]){
        [self addGameNotification];
    }else if ([self.type isEqualToString:@"chat"]){
        [self qyFunc_addNotification];
    }else{
        [self addGameNotification];
        [self qyFunc_addNotification];
    }
    
    [self addObserverBlockForKeyPath:kHMD("needShowUnread") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {
        kLog(@"_needShowUnread---old=%@---new%@", oldVal, newVal);
    }];
    [self addObserverBlockForKeyPath:kHMD("qyParm_unreadCount") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {
        kLog(@"_qyParm_unreadCount---old=%@---new%@", oldVal, newVal);
    }];
    
}
//游戏的消息
-(void)addGameNotification{
    
    //宝箱
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomGiftMessage2:) name:YZERoomSendGiftNotification3 object:nil];
    //宝箱
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_openTreasure:) name:qyParm_MCORoomOpenTreasureMsgNotification object:nil];
    
    //全屏漂萍礼物
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_superGift:) name:qyParm_MCOVoiceRoomSuperGiftNotification object:nil];
    
    
    //游戏
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_gameInfoForMessageGift:) name:qyParm_MCOVoiceRoomGameInfoGiftNotification object:nil];
  
}


- (void)qyFunc_addNotification {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomGiftMessage:) name:YZERoomSendGiftNotification2 object:nil];

    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomInfo:) name:qyParm_MCORoomInfoNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_updateRoomInfo:) name:qyParm_MCOUpdateRoomInfoNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_userJoinRoom:) name:qyParm_MCOJoinRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomCollection:) name:qyParm_MCORoomCollectionNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomFollow:) name:qyParm_MCORoomLiveFollowNotification object:nil];
   

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomAddAdmin:) name:qyParm_MCORoomAddAdminNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomCancelAdmin:) name:qyParm_MCORoomCancelAdminNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_prohibitTalk:) name:qyParm_MCOProhibitTalkNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_cancelProhibitTalk:) name:qyParm_MCOCancelProhibitTalkNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterHostSeat:) name:qyParm_MCOEnterHostSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveHostSeat:) name:qyParm_MCOLeaveHostSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterNormalSeat:) name:qyParm_MCOEnterNoramlSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveNormalSeat:) name:qyParm_MCOLeaveNormalSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_changeNormalSeat:) name:qyParm_MCOChangeSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomPublicMessage:) name:qyParm_MCORoomPublicMessageNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomPublicDrawLotsMessage:) name:qyParm_MCORoomPublicMessageDrawLotsNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomWarningMessage:) name:kHMD("qyParm_MCORoomPublicMessageWarningNotification") object:nil];


    
   
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_donotFollow) name:qyParm_MCOVoiceRoomDoNotFollowNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_buyGuardSuccess:) name:qyParm_MCOBuyGuardSuccessNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redPacketWillStart:) name:qyParm_MCORedPacketWillStartNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redPacketStart:) name:qyParm_MCORedPacketStartNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redPacketEnd:) name:qyParm_MCORedPacketEndNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_sytemjw:) name:qyParm_MCOIMJWNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(clearInfo) name:kHMD("room_more_function_room_clear") object:nil];

    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(invitationPK:) name:kHMD("room_pk_invite") object:nil];

    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redBagChange:) name:qyParm_MCORoomRedBagChangeMsgNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redBagComing:) name:qyParm_MCORoomRedBagComingMsgNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_openTreasure:) name:qyParm_MCORoomOpenTreasureMsgNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(xz_addUpWheat) name:@"Up" object:nil];




    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(xz_wecomle:) name:kHMD("wecomle") object:nil];



    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_inviteOnSeat:) name:qyParm_MCOInviteOnSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(joinFansteamNot:) name:qyParm_W_join_fans_not object:nil];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(allRoomNot:) name:kHMD("qyParm_room_system_notify") object:nil];
}

- (void)qyFunc_voiceRoomMessageCommonRefreshCell:(QYCLA_VoiceRoomMessageCommonLayout *)layout{
    NSInteger index = [self.dataSourceArray indexOfObject:layout];
    [self.dataSourceArray replaceObjectAtIndex:index withObject:layout];
    [self.tableView reloadRow:index inSection:0 withRowAnimation:UITableViewRowAnimationNone];
}

- (void)qyFunc_clickRedBag:(QYCLA_VoiceRoomMessageChatLayout *)layout{
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)layout.model;
    YZERoomRedBagState stat = model.redBagState;
    if (stat == 0 || model.fall_msg.isNotBlank) {
        QYCLA_VoiceRoomRedBagDetailView *cardView = [[QYCLA_VoiceRoomRedBagDetailView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 390)];
        MJWeakSelf
        [cardView setModel:layout withBlock:^(QYCLA_VoiceRoomMessageChatLayout * _Nullable layout, YZERoomRedBagState state, NSString *fall_msg) {
            NSInteger index = [weakSelf.dataSourceArray indexOfObject:layout];
            QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)layout.model;
            model.redBagState = state;
            model.fall_msg = fall_msg;
            [weakSelf.dataSourceArray replaceObjectAtIndex:index withObject:layout];
            [weakSelf.tableView reloadRow:index inSection:0 withRowAnimation:UITableViewRowAnimationNone];
        }];
        [LEEAlert alert].config
        .LeeBackGroundColor([UIColor clearColor])
        .
        LeeHeaderColor([UIColor clearColor])
        .LeeMaxWidth(cardView.qyParm_bgImgView.width)
        .LeeAddCustomView(^(LEECustomView *custom) {
            custom.view = cardView;
            custom.positionType = LEECustomViewPositionTypeCenter;
        })
        .LeeClickBackgroundClose(YES)
        .LeeCloseComplete(^{
            [cardView qyFunc_dellocView];
        })
        .LeeShow();
    }else{
        [QYCLA_MGJRouter openURL:qyParm_MCORoomViewTouchRedBagRouter withUserInfo:@{@"t_id":((QYCLA_VoiceRoomMessageChatModel *)layout.model).t_id} completion:nil];

    }
}


- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    
    tableView.estimatedRowHeight = 0;
    tableView.estimatedSectionHeaderHeight = 0;
    tableView.estimatedSectionFooterHeight = 0;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    _qyParm_gradientLayer  = [CAGradientLayer layer];
    _qyParm_gradientLayer.frame = self.view.bounds;

    UIColor *colorOne = [UIColor colorWithRed:(216/255.0) green:(0/255.0) blue:(18/255.0) alpha:1.0];
    UIColor *colorTwo = [UIColor colorWithRed:(216/255.0) green:(0/255.0) blue:(18/255.0) alpha:0.0];
    _qyParm_gradientLayer.colors = @[(__bridge id)colorTwo.CGColor, (__bridge  id)colorOne.CGColor];
    _qyParm_gradientLayer.locations = @[@0.0,self.qyParm_isFull?@0.05:@0.1];
    
    _qyParm_gradientLayer.startPoint = CGPointMake(0, 0);
    _qyParm_gradientLayer.endPoint = CGPointMake(0, 1.0);
    [self.view.layer setMask:_qyParm_gradientLayer];
    
    QYCLA_CustomButton *qyParm_unreadButton = [[QYCLA_CustomButton alloc] init];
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
    
    
    [self.tableView registerClass:[QYCLA_XZVoiceExpressionCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZVoiceExpressionCell")];

    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
  
    
    [self.qyParm_unreadButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScaleWidth(100));
        make.height.mas_equalTo(kScaleWidth(30));
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(self.view);
    }];
    [self.qyParm_unreadButton qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(30) * 0.5];

    
}

-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return self.view.height*0.05;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_VoiceRoomMessageCommonLayout *layout = self.dataSourceArray[indexPath.row];
    
    if ([layout isKindOfClass:[QYCLA_VoiceRoomMessageGradientLayout class]]) {
        
        QYCLA_VoiceRoomMessageGradientCell *cell = [QYCLA_VoiceRoomMessageGradientCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageGradientLayout *)layout];
        return cell;
    } else if ([layout isKindOfClass:[QYCLA_XZUpWheatLayout class]]) {
        
        QYCLA_XZVioceRoomUpWheatCell *cell = [QYCLA_XZVioceRoomUpWheatCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithLayout:(QYCLA_XZUpWheatLayout *)layout];
        return cell;
        
    } else if ([layout isKindOfClass:[QYCLA_VoiceRoomFollowRoomLayout class]]) {
        
        QYCLA_VoiceRoomFollowRoomCell *cell = [QYCLA_VoiceRoomFollowRoomCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomFollowRoomLayout *)layout];
        return cell;
        
    }else if ([layout isKindOfClass:[QYCLA_VoiceRoomGameLayout class]]) {
        QYCLA_VoiceRoomGameCell *cell = [QYCLA_VoiceRoomGameCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomGameLayout *)layout];
        return cell;

    }else if ([layout isKindOfClass:[QYCLA_VoiceRoomMessageContentLayout class]]) {
        QYCLA_VoiceRoomMessageContentCell *cell = [QYCLA_VoiceRoomMessageContentCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageContentLayout *)layout];
        return cell;
    }  else if ([layout isKindOfClass:[QYCLA_VoiceRoomMessageChatLayout class]]) {
        
        //聊天的ChatLayout Cell
        if (((QYCLA_VoiceRoomMessageChatModel*)((QYCLA_VoiceRoomMessageChatLayout *)layout).model).isInviteOnSeat) {
            QYCLA_RoomInviteOnSeatCell *cell = [QYCLA_RoomInviteOnSeatCell qyFunc_cellWithTableView:tableView];
            [cell qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageChatLayout *)layout];
            return cell;
        }else if (((QYCLA_VoiceRoomMessageChatModel*)((QYCLA_VoiceRoomMessageChatLayout *)layout).model).isRedBag) {
            QYCLA_VoiceRoomMessageRedBagCell *cell = [QYCLA_VoiceRoomMessageRedBagCell qyFunc_cellWithTableView:tableView];
            cell.delegate = self;
            [cell qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageChatLayout *)layout];
            return cell;
        } else if (((QYCLA_VoiceRoomMessageChatModel*)((QYCLA_VoiceRoomMessageChatLayout *)layout).model).isGift) {
            QYCLA_XZVoiceExpressionCell *cell = [QYCLA_XZVoiceExpressionCell qyFunc_cellWithTableView:tableView];
            [cell qyFunc_setCellDataWithLayout:(QYCLA_XZVoiceRoomMsgGifLayout *)layout];
            return cell;
        } else {
            QYCLA_VoiceRoomMessageChatCell *cell = [QYCLA_VoiceRoomMessageChatCell qyFunc_cellWithTableView:tableView];
            [cell qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageChatLayout *)layout];
            return cell;
        }
    } else if ([layout isKindOfClass:[QYCLA_VoiceRoomMessageGiftLayout class]]) {
        QYCLA_VoiceRoomMessageGiftCell *cell = [QYCLA_VoiceRoomMessageGiftCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageGiftLayout *)layout];
        return cell;
        
    }  else if ([layout isKindOfClass:[QYCLA_VoiceRoomMsgWarningLayout class]]) {
        
        QYCLA_VoiceRoomMsgWarningCell *cell = [QYCLA_VoiceRoomMsgWarningCell qyFunc_cellWithTableView:tableView];
        return cell;
    } else {
        QYCLA_VoiceRoomMessageNormalCell *cell = [QYCLA_VoiceRoomMessageNormalCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageNormalLayout *)layout];
        return cell;
    }
    
    
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_VoiceRoomMessageCommonLayout *layout = self.dataSourceArray[indexPath.row];
    
    return layout.cellHeight;
    
}




- (void)clearInfo {
    
    [self.dataSourceArray removeAllObjects];
    [self.tableView reloadData];
    
}

- (void)qyFunc_sytemjw:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        QYCLA_VoiceRoomMessageCommonModel *system = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
        system.content = data[@"content"];


        system.messageType = YZEVoiceRoomMessageSystemJwNotice;
        QYCLA_VoiceRoomMessageContentLayout *systemLayout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
        [systemLayout qyFunc_layoutWithModel:system];
        [self.dataSourceArray addObject:systemLayout];
        
    } animated:NO];
}

- (void)qyFunc_roomInfo:(NSNotification *)noti {
    
    
    NSDictionary *data = noti.object;
    
    QYCLA_VoiceRoomBaseModel *qyParm_baseModel = [QYCLA_VoiceRoomBaseModel qyFunc_modelWithJson:data];
    
    self.qyParm_baseModel = qyParm_baseModel;
    
    kWeakObj(self);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        if ([[data valueForKey:kHMD("is_firstTime")] isEqualToString:@"1"]) {

            if (qyParm_baseModel.system_notice.isNotBlank) {
                kWeakObj(self);
                [self qyFunc_addDataUpdateHandler:^{
                    kStrongObj(self);
                    QYCLA_VoiceRoomMessageCommonModel *system = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
                    system.content = qyParm_baseModel.system_notice;
                    system.messageType = YZEVoiceRoomMessageSystemNotice;
                    QYCLA_VoiceRoomMessageContentLayout *systemLayout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
                    [systemLayout qyFunc_layoutWithModel:system];
                    [self.dataSourceArray addObject:systemLayout];
                } animated:NO];
            }
            if (qyParm_baseModel.room_welcome_word.isNotBlank) {
                kWeakObj(self);
                [self qyFunc_addDataUpdateHandler:^{
                    kStrongObj(self);
                    QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
                    model.content = qyParm_baseModel.room_welcome_word;
                    model.messageType = YZEVoiceRoomMessageWelcome;
                    QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
                    [layout qyFunc_layoutWithModel:model];
                    [self.dataSourceArray addObject:layout];
                } animated:NO];
            }
            if ([qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]&&qyParm_baseModel.room_notice_word.isNotBlank) {
                kWeakObj(self);
                [self qyFunc_addDataUpdateHandler:^{
                    kStrongObj(self);
                    QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
                    model.content = qyParm_baseModel.room_notice_word;
                    model.messageType = YZEVoiceRoomMessageNowLiveNotice;
                    QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
                    [layout qyFunc_layoutWithModel:model];
                    [self.dataSourceArray addObject:layout];
                } animated:NO];
            }
            
        }
        
        
        if (![qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            [self qyFunc_addDataUpdateHandler:^{
                
                kStrongObj(self);
                NSString *content;
                if ([qyParm_baseModel.room_live_model isEqualToString:kHMD("free")]) {

                    content = @"当前房间为自由麦模式";
                } else {
                    content = @"当前房间为排麦模式";
                }
                
                [self qyFunc_addNormalDataWithContent:content user_id:@"" messageType:YZEVoiceRoomMessageSort];




                
            } animated:NO];
        }

        

        
        if (qyParm_baseModel.msg_show.isNotBlank) {
            
            kWeakObj(self);
            [self qyFunc_addDataUpdateHandler:^{
                
                kStrongObj(self);
                QYCLA_VoiceRoomMessageCommonModel *system = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
                system.content = qyParm_baseModel.msg_show;
                system.messageType = YZEVoiceRoomMessageSystemNotice;
                QYCLA_VoiceRoomMessageContentLayout *systemLayout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
                [systemLayout qyFunc_layoutWithModel:system];
                
                [self.dataSourceArray addObject:systemLayout];
                
            } animated:NO];
            
        }
        
        
        
    });
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/getRoomChat") pamameters:@{@"room_id":qyParm_baseModel.room_id} qySucHandler:^(id  _Nonnull responseObject) {

            
            NSArray *arr2 = [responseObject objectForKey:@"d"][@"list"];

            
            NSMutableArray *array = [NSMutableArray arrayWithArray:arr2];
            NSMutableArray *resultArr = (NSMutableArray *)[[array reverseObjectEnumerator] allObjects];
            if (resultArr.count > 0) {
//                weakSelf.needShowArray = resultArr;
                CGFloat time2 = resultArr.count * 0.5;
                __block YYTimer *time = [YYTimer timerWithTimeInterval:0.5 target:self selector:@selector(showMesag) repeats:true];

                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(time2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [time invalidate];
                    time = nil;
                });



            }
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    });
}

- (void)showMesag {
    if (self.needShowArray && self.needShowArray.count > 0) {
        MJWeakSelf
            QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel yy_modelWithDictionary:self.needShowArray[0]];
            [self qyFunc_addDataUpdateHandler:^{
                QYCLA_VoiceRoomMessageChatModel *qyParm_chatModel = [QYCLA_VoiceRoomMessageChatModel yy_modelWithDictionary:self.needShowArray[0]];
                qyParm_chatModel.fUser = qyParm_userModel;
                QYCLA_VoiceRoomMessageChatLayout *layout;
                if ([qyParm_chatModel.chat_type isEqualToString:kHMD("expression")]) {

                    layout = [[QYCLA_XZVoiceRoomMsgGifLayout alloc] init];
                    qyParm_chatModel.isGift = true;
                } else {
                    layout = [[QYCLA_VoiceRoomMessageChatLayout alloc] init];
                }
                [layout qyFunc_layoutWithModel:qyParm_chatModel];
                [weakSelf.dataSourceArray addObject:layout];
                [weakSelf.needShowArray removeFirstObject];
            }];

    }
}

- (void)weclomeTipAction:(NSString *)jsonString withUserName:(NSString *)userName userId:(NSString *)userId {
    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel yy_modelWithJSON:jsonString];
    if (self.needShowUnread == YES) {
        self.qyParm_unreadCount ++;
        
        self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
        
        [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
        
    } else {
        
        self.qyParm_unreadButton.hidden = YES;
        
        self.qyParm_unreadCount = 0;
    }
    
    if (qyParm_userModel.user_id.isNotBlank || qyParm_userModel.user_id.intValue != 0) {
        
        kWeakObj(self);
        [self qyFunc_addDataUpdateHandler:^{
            kStrongObj(self);
            QYCLA_VoiceRoomMessageChatModel *qyParm_chatModel = [[QYCLA_VoiceRoomMessageChatModel alloc] init];
            qyParm_chatModel.fUser = qyParm_userModel;
            qyParm_chatModel.user_role_flg = qyParm_userModel.user_role_flg;
            NSString *lastString = @"来到我的房间";
            if ([qyParm_chatModel.user_role_flg isEqualToString:kHMD("admin")]) {


                lastString = [NSString stringWithFormat:@"来到%@",self.qyParm_baseModel.room_name];
            }
            qyParm_chatModel.content = [NSString stringWithFormat:@"欢迎 @%@ %@",userName,lastString];
            qyParm_chatModel.user_radio_guard_top_flg = qyParm_userModel.user_radio_guard_top_flg;
            qyParm_chatModel.welcomeUserName = userName;
            qyParm_chatModel.welcomeUserId = userId;
            QYCLA_VoiceRoomMessageChatLayout *layout = [[QYCLA_VoiceRoomMessageChatLayout alloc] init];
            [layout qyFunc_layoutWithModel:qyParm_chatModel];
            
            [self.dataSourceArray addObject:layout];
            
        }];
    }
    
}


- (void)allRoomNot:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *room_type = [NSString stringWithFormat:@"%@",[data objectForKey:@"room_type"]];
    NSString *room_id = [NSString stringWithFormat:@"%@",[data objectForKey:@"room_id"]];
    NSArray *content = [data objectForKey:kHMD("content_array")];

    
    BOOL isShow = false;
    
    if ([room_type isEqualToString:@"0"]) {

        isShow = true;
    }else if ([room_type isEqualToString:@"1"]){

        if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            isShow = true;
        }
    }else if ([room_type isEqualToString:@"2"]){

        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            isShow = true;
        }
    }else if ([room_type isEqualToString:@"3"]){

        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            if ([self.qyParm_baseModel.is_certification_live isEqualToString:@"Y"]) {

                isShow = true;
            }
        }
    }else if ([room_type isEqualToString:@"4"]){

        if ([self.qyParm_baseModel.room_id isEqualToString:room_id]) {
            isShow = true;
        }
    }

    if (!isShow) {
        return;
    }
    if (content.count > 0) {
        NSMutableAttributedString *att1 = [NSMutableAttributedString new];
        for (NSDictionary *dic in content) {
            UIColor *color = [UIColor colorWithHexString:[dic objectForKey:kHMD("color")]];

            NSString *str1 = [NSString stringWithFormat:@"%@",dic[@"text"]];
            [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:str1 color:color font:kGlobelRegularFont(15)]];
        }
        QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
        model.content_attr = att1;
        model.messageType = YZEVoiceRoomMessageAllNotice;
        QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        kWeakObj(self);
        [self qyFunc_addDataUpdateHandler:^{
            kStrongObj(self);
            [self.dataSourceArray addObject:layout];
        } animated:NO];
    }
}

- (void)joinFansteamNot:(NSNotification *)noti {
    NSDictionary *data = noti.userInfo;
    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:data];

    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        NSString *content = [NSString stringWithFormat:@"%@ %@",qyParm_userModel.user_nickname,@"加入了粉丝团"];
        [self qyFunc_addNormalDataWithContent:content user_id:@"" messageType:YZEVoiceRoomMessageSystemNotice];

    } animated:NO];

}


- (void)qyFunc_inviteOnSeat:(NSNotification *)noti  {
    NSDictionary *data = noti.object;
    QYCLA_VoiceRoomBaseUserModel *qyParm_baseModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:data];
    if (qyParm_baseModel.user_id.isNotBlank&&![qyParm_baseModel.user_id isEqualToString:@"0"]) {



        kWeakObj(self);
        [self qyFunc_addDataUpdateHandler:^{
            kStrongObj(self);
            QYCLA_VoiceRoomMessageChatModel *qyParm_chatModel = [[QYCLA_VoiceRoomMessageChatModel alloc] init];
            qyParm_chatModel.fUser = qyParm_baseModel;
            qyParm_chatModel.room_id = self.qyParm_baseModel.room_id;
            qyParm_chatModel.isInviteOnSeat = true;
            QYCLA_VoiceRoomMessageChatLayout *systemLayout = [[QYCLA_VoiceRoomMessageChatLayout alloc] init];
            [systemLayout qyFunc_layoutWithModel:qyParm_chatModel];
            [self.dataSourceArray addObject:systemLayout];
        } animated:NO];
    }

    
}

- (void)qyFunc_updateRoomInfo:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    QYCLA_VoiceRoomBaseModel *qyParm_baseModel = [QYCLA_VoiceRoomBaseModel qyFunc_modelWithJson:data];
    kWeakObj(self);
    if ([qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        return;
    }
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        NSString *content;
        if ([qyParm_baseModel.room_live_model isEqualToString:kHMD("free")]) {

            content = @"当前房间为自由麦模式";
        } else {
            content = @"当前房间为排麦模式";
        }
        
        [self qyFunc_addNormalDataWithContent:content user_id:@"" messageType:YZEVoiceRoomMessageSort];




        
    } animated:NO];
}

- (void)invitationPK:(NSNotification *)noti {
    
    NSDictionary *data = noti.userInfo;
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        kStrongObj(self);
        QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
        model.messageType = YZEVoiceRoomMessagePKInvite;
        QYCLA_XZUpWheatLayout *layout = [[QYCLA_XZUpWheatLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        layout.qyParm_pk_content = [NSString stringWithFormat:@"%@发起PK邀请",data[@"pk_room_name"]];
        [self.dataSourceArray addObject:layout];
    }];
    
}

- (void)qyFunc_userJoinRoom:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    if ([data valueForKey:kHMD("intimacy_relation_enter_notify")]) {

        NSDictionary *not12 = [data valueForKey:kHMD("intimacy_relation_enter_notify")];

        if ([not12 valueForKey:kHMD("notify")] && [not12 objectForKey:kHMD("color_text")]) {

            NSString *str1 = [NSString stringWithFormat:@"%@",[not12 valueForKey:@"notify"]];
            
            NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:str1 color:kWhiteColor font:kGlobelRegularFont(15)];
            for (NSDictionary *dic in [not12 objectForKey:kHMD("color_text")]) {

                UIColor *color = [UIColor colorWithHexString:[dic objectForKey:kHMD("color")]];

                NSString *str12 = [NSString stringWithFormat:@"%@",dic[@"text"]];
                NSRange rang = [str1 rangeOfString:str12];
                [att1 replaceCharactersInRange:rang withAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:str12 color:color font:kGlobelRegularFont(15)]];
            }
            QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
            model.content_attr = att1;
            model.messageType = YZEVoiceRoomMessageAllNotice;
            QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
            [layout qyFunc_layoutWithModel:model];
            kWeakObj(self);
            [self qyFunc_addDataUpdateHandler:^{
                kStrongObj(self);
                [self.dataSourceArray addObject:layout];
            }];
            return;
        }
    }
    
    NSString *is_all_notice = [data valueForKey:kHMD("is_all_notice")]?[data valueForKey:kHMD("is_all_notice")]:@"";


    NSString *invite_user_id = [data valueForKey:kHMD("invite_user_id")];

    NSString *invite_user_nickname = [data valueForKey:kHMD("invite_user_nickname")];

    NSString *invite_user_gender = [data valueForKey:kHMD("invite_user_gender")];

    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
        model.user_nickname = qyParm_userModel.user_nickname;
        model.messageType = YZEVoiceRoomMessageEnter;
        model.user_gender = qyParm_userModel.user_gender;
        model.user_id = qyParm_userModel.user_id;
        model.user_nobility_source = qyParm_userModel.user_nobility_source;
        model.user_show_new = qyParm_userModel.user_show_new;
        model.user_agent_category = qyParm_userModel.user_agent_category;
        model.user_rich_level = qyParm_userModel.user_rich_level;
        model.invite_user_id = invite_user_id;
        model.is_all_notice = is_all_notice;
        model.invite_user_nickname = invite_user_nickname;
        model.invite_user_gender = invite_user_gender;
        model.enter_room_day_number = [data valueForKey:kHMD("enter_room_day_number")];

        
        
        QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        
        [self.dataSourceArray addObject:layout];
        
    }];
}

- (void)qyFunc_roomFollow:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *user_id = [data valueForKey:@"user_id"];



    NSString *user_nickname = [data valueForKey:@"user_nickname"];


    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        kStrongObj(self);
        QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
        model.content = [NSString stringWithFormat:@"%@ 关注了主播", user_nickname];
        model.messageType = YZEVoiceRoomMessageCollection;
        model.user_id = user_id;
        QYCLA_VoiceRoomMessageGradientLayout *layout = [[QYCLA_VoiceRoomMessageGradientLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        [self.dataSourceArray addObject:layout];
    }];
}
- (void)qyFunc_roomCollection:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        kStrongObj(self);
        QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
        model.content = [NSString stringWithFormat:@"%@ 收藏了房间", qyParm_userModel.user_nickname];
        model.messageType = YZEVoiceRoomMessageCollection;
        model.user_id = qyParm_userModel.user_id;
        QYCLA_VoiceRoomMessageGradientLayout *layout = [[QYCLA_VoiceRoomMessageGradientLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        [self.dataSourceArray addObject:layout];
    }];
}

- (void)xz_addUpWheat {
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        kStrongObj(self);
        QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
        model.messageType = YZEVoiceRoomMessageFreePop;
        QYCLA_XZUpWheatLayout *layout = [[QYCLA_XZUpWheatLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        [self.dataSourceArray addObject:layout];
    }];
}

- (void)qyFunc_roomAddAdmin:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_nickname = [data valueForKey:@"user_nickname"];


    NSString *user_id = [data valueForKey:@"user_id"];



    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        
        [self qyFunc_addNormalDataWithContent:[NSString stringWithFormat:@"%@ 已被房主设置成管理员", user_nickname] user_id:user_id];
        
    }];
    
    
}

- (void)qyFunc_roomCancelAdmin:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_nickname = [data valueForKey:@"user_nickname"];


    NSString *user_id = [data valueForKey:@"user_id"];



    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        [self qyFunc_addNormalDataWithContent:[NSString stringWithFormat:@"%@ 已被房主取消管理员", user_nickname] user_id:user_id];
        
    }];
    
    
}

- (void)qyFunc_prohibitTalk:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    
    
    if ([user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        kWeakObj(self);
        [self qyFunc_addDataUpdateHandler:^{
            
            kStrongObj(self);
            [self qyFunc_addNormalDataWithContent:@"您已被房主/管理员禁言" user_id:@""];
            
        }];
    }
}


- (void)qyFunc_cancelProhibitTalk:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    
    
    if ([user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        kWeakObj(self);
        [self qyFunc_addDataUpdateHandler:^{
            
            kStrongObj(self);
            [self qyFunc_addNormalDataWithContent:@"您已被房主/管理员解除禁言" user_id:@""];
            
        }];
    }
}

- (void)qyFunc_enterHostSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        [self qyFunc_addNormalDataWithContent:[NSString stringWithFormat:@"%@ 上了主持位", qyParm_userModel.user_nickname] user_id:qyParm_userModel.user_id];
        
    }];
    
}

- (void)qyFunc_leaveHostSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        [self qyFunc_addNormalDataWithContent:[NSString stringWithFormat:@"%@ 下了主持位", qyParm_userModel.user_nickname] user_id:qyParm_userModel.user_id];
        
    }];
    
}

- (void)qyFunc_enterNormalSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    NSInteger seat_number = [[data valueForKey:@"seat_number"] integerValue];

    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        NSString *text = @"";
        if (seat_number == 9) {
            text = [NSString stringWithFormat:@"%@ 上了老板位", qyParm_userModel.user_nickname];
        }else{
            text = [NSString stringWithFormat:@"%@ 上了%ld号麦", qyParm_userModel.user_nickname, seat_number];
        }
        [self qyFunc_addNormalDataWithContent:text user_id:qyParm_userModel.user_id];
        
    }];
    
}

- (void)qyFunc_leaveNormalSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    NSInteger seat_number = [[data valueForKey:@"seat_number"] integerValue];

    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        NSString *text = @"";
        if (seat_number == 9) {
            text = [NSString stringWithFormat:@"%@ 下了老板位", qyParm_userModel.user_nickname];
        }else{
            text = [NSString stringWithFormat:@"%@ 下了%ld号麦", qyParm_userModel.user_nickname, seat_number];
        }
        
        [self qyFunc_addNormalDataWithContent:text user_id:qyParm_userModel.user_id];
        
    }];
    
}

- (void)qyFunc_changeNormalSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSInteger seat_number = [[data valueForKey:kHMD("new_seat_number")] integerValue];

    
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        NSString *text = @"";
        if (seat_number == 9) {
            text = [NSString stringWithFormat:@"%@ 上了老板位", qyParm_userModel.user_nickname];
        }else{
            text = [NSString stringWithFormat:@"%@ 上了%ld号麦", qyParm_userModel.user_nickname, seat_number];
        }
        
        [self qyFunc_addNormalDataWithContent:text user_id:qyParm_userModel.user_id];
        
    }];
    
}

- (void)qyFunc_roomPublicMessage:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *value_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"change_room_host_value_flg"]];
    if ([value_flg isEqualToString:@"Y"]) {



        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_XZRoomHotChangeNotification object:[data valueForKey:kHMD("room_hot_value")]];

    }
    
    NSString *content = [NSString stringWithFormat:@"%@", [data valueForKey:@"content"]];
    
    NSString *content_type = [NSString stringWithFormat:@"%@", [data valueForKey:@"content_type"]];
    
    NSString *qyParm_user_role_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_role_flg"]];
    NSString *user_radio_guard_top_flg;
    if ([data valueForKey:kHMD("user_radio_guard_top_flg")]) {

        user_radio_guard_top_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_radio_guard_top_flg"]];
    } else {
        user_radio_guard_top_flg = @"";

    }
    
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];

    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel yy_modelWithJSON:qyParm_fuser];
    
    if (self.needShowUnread == YES) {
        self.qyParm_unreadCount ++;
        
        self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
        
        [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
        
    } else {
        
        self.qyParm_unreadButton.hidden = YES;
        
        self.qyParm_unreadCount = 0;
    }
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        QYCLA_VoiceRoomMessageChatModel *qyParm_chatModel = [[QYCLA_VoiceRoomMessageChatModel alloc] init];
        qyParm_chatModel.fUser = qyParm_userModel;
        qyParm_chatModel.user_role_flg = qyParm_user_role_flg;
        qyParm_chatModel.content = content;
        qyParm_chatModel.user_radio_guard_top_flg = user_radio_guard_top_flg;
        if ([data valueForKey:kHMD("color_word")]) {

            qyParm_chatModel.color_word = [NSString stringWithFormat:@"%@", [data valueForKey:@"color_word"]];
            qyParm_chatModel.word_color = [NSString stringWithFormat:@"%@", [data valueForKey:@"word_color"]];
        }

        QYCLA_VoiceRoomMessageChatLayout *layout;
        if ([content_type isEqualToString:kHMD("expression")]) {
            layout = [[QYCLA_XZVoiceRoomMsgGifLayout alloc] init];
            qyParm_chatModel.isGift = true;
        } else {
            layout = [[QYCLA_VoiceRoomMessageChatLayout alloc] init];
        }
        [layout qyFunc_layoutWithModel:qyParm_chatModel];
        [self.dataSourceArray addObject:layout];
        
    }];
}

- (void)qyFunc_roomPublicDrawLotsMessage:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel yy_modelWithJSON:qyParm_fuser];
    
    if (self.needShowUnread == YES) {
        self.qyParm_unreadCount ++;
        self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
        [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
    } else {
        self.qyParm_unreadButton.hidden = YES;
        self.qyParm_unreadCount = 0;
    }
    
    NSString *content = [NSString stringWithFormat:@"%@", [data valueForKey:@"info"]];
    NSString *type = [NSString stringWithFormat:@"%@", [data valueForKey:@"type"]];
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        QYCLA_VoiceRoomMessageChatModel *qyParm_chatModel = [[QYCLA_VoiceRoomMessageChatModel alloc] init];
        qyParm_chatModel.fUser = qyParm_userModel;
        qyParm_chatModel.user_role_flg = @"";
        qyParm_chatModel.content = content;
        qyParm_chatModel.user_radio_guard_top_flg = @"";
        qyParm_chatModel.get_type = type; // @"drawlot" ,@"dice" ,@"finger"

        QYCLA_VoiceRoomGameLayout *layout= [[QYCLA_VoiceRoomGameLayout alloc] init];
        [layout qyFunc_layoutWithModel:qyParm_chatModel];
        [self.dataSourceArray addObject:layout];
        
    }];
}


- (void)qyFunc_roomWarningMessage:(NSNotification *)noti {
    [self qyFunc_roomPublicMessage:noti];
    [self qyFunc_addWarningMesg];
}

- (void)qyFunc_addWarningMesg {
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        kStrongObj(self);
        QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
        QYCLA_VoiceRoomMsgWarningLayout *systemLayout = [[QYCLA_VoiceRoomMsgWarningLayout alloc] init];
        [systemLayout qyFunc_layoutWithModel:model];
        [self.dataSourceArray addObject:systemLayout];
    } animated:NO];
}


- (void)qyFunc_redBagComing:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *content = [NSString stringWithFormat:@"%@", [data valueForKey:@"content"]];
    NSString *qyParm_user_role_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_role_flg"]];
    NSString *user_radio_guard_top_flg;
    if ([data valueForKey:kHMD("user_radio_guard_top_flg")]) {
        user_radio_guard_top_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_radio_guard_top_flg"]];
    } else {
        user_radio_guard_top_flg = @"";
    }
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    if (self.needShowUnread == YES) {
        self.qyParm_unreadCount ++;
        self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
        [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
    } else {
        self.qyParm_unreadButton.hidden = YES;
        self.qyParm_unreadCount = 0;
    }
    
    kWeakObj(self);
    if ([[data valueForKey:kHMD("get_type")] isEqualToString:kHMD("all")]) {



        [self qyFunc_addDataUpdateHandler:^{
            
            QYCLA_VoiceRoomMessageChatModel *qyParm_chatModel = [[QYCLA_VoiceRoomMessageChatModel alloc] init];
            qyParm_chatModel.fUser = qyParm_userModel;
            qyParm_chatModel.user_role_flg = qyParm_user_role_flg;
            qyParm_chatModel.isFullRedBag = true;
            qyParm_chatModel.user_radio_guard_top_flg = user_radio_guard_top_flg;
            qyParm_chatModel.t_id = [data valueForKey:@"t_id"];
            qyParm_chatModel.room_name = [data valueForKey:@"room_name"];
            qyParm_chatModel.room_id = [data valueForKey:@"room_id"];
            qyParm_chatModel.start_time = [data valueForKey:kHMD("start_time")];

            QYCLA_VoiceRoomMessageChatLayout *layout = [[QYCLA_VoiceRoomMessageChatLayout alloc] init];
            [layout qyFunc_layoutWithModel:qyParm_chatModel];
            [self.dataSourceArray addObject:layout];
        }];
    }else{
        [self qyFunc_addDataUpdateHandler:^{
            kStrongObj(self);
            
            QYCLA_VoiceRoomMessageChatModel *qyParm_chatModel = [[QYCLA_VoiceRoomMessageChatModel alloc] init];
            qyParm_chatModel.fUser = qyParm_userModel;
            qyParm_chatModel.user_role_flg = qyParm_user_role_flg;
            qyParm_chatModel.isRedBag = true;
            qyParm_chatModel.content = content;
            qyParm_chatModel.user_radio_guard_top_flg = user_radio_guard_top_flg;
            qyParm_chatModel.t_id = [data valueForKey:@"t_id"];
            qyParm_chatModel.room_name = [data valueForKey:@"room_name"];
            qyParm_chatModel.room_id = [data valueForKey:@"room_id"];
            qyParm_chatModel.start_time = [data valueForKey:kHMD("start_time")];

            QYCLA_VoiceRoomMessageChatLayout *layout = [[QYCLA_VoiceRoomMessageChatLayout alloc] init];
            [layout qyFunc_layoutWithModel:qyParm_chatModel];
            [self.dataSourceArray addObject:layout];
        }];
    }
}

- (void)qyFunc_redBagChange:(NSNotification *)noti {
    NSDictionary *dic = noti.object;
    
    if (self.needShowUnread == YES) {
        self.qyParm_unreadCount ++;
        self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
        [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
    } else {
        self.qyParm_unreadButton.hidden = YES;
        self.qyParm_unreadCount = 0;
    }
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        kStrongObj(self);
        QYCLA_VoiceRoomMessageCommonModel *qyParm_giftModel = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
        qyParm_giftModel.messageType = YZEVoiceRoomMessageRedBag;
        qyParm_giftModel.user_nickname = [dic valueForKey:kHMD("get_user_nickname")];

        qyParm_giftModel.invite_user_nickname = [dic valueForKey:kHMD("to_user_nickname")];

        qyParm_giftModel.user_id = [dic valueForKey:kHMD("get_user_id")];

        qyParm_giftModel.invite_user_id = [dic valueForKey:kHMD("to_user_id")];

        qyParm_giftModel.content = [dic valueForKey:kHMD("state")];

        QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
        [layout qyFunc_layoutWithModel:qyParm_giftModel];
        [self.dataSourceArray addObject:layout];
        
    }];
}

- (void)qyFunc_openTreasure:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    if (![self qyParm_canShow:data]) {
        return;
    }

    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    NSArray *qyParm_gift_list = [data valueForKey:kHMD("gift_list")];

    
    if (self.needShowUnread == YES) {
        if (qyParm_gift_list.count > 0) {
            self.qyParm_unreadCount += qyParm_gift_list.count;
        }
        self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
        [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
    } else {
        self.qyParm_unreadButton.hidden = YES;
        self.qyParm_unreadCount = 0;
    }
    
    for (NSDictionary *dic in qyParm_gift_list) {
        
        kWeakObj(self);
        [self qyFunc_addDataUpdateHandler:^{
            
            kStrongObj(self);
            
            QYCLA_VoiceRoomMessageGiftModel *qyParm_giftModel = [[QYCLA_VoiceRoomMessageGiftModel alloc] init];
            qyParm_giftModel.fUser = qyParm_userModel;
            qyParm_giftModel.user_nickname = qyParm_userModel.user_nickname;
            qyParm_giftModel.user_avatar = qyParm_userModel.user_avatar;
            qyParm_giftModel.user_id = qyParm_userModel.user_id;
            qyParm_giftModel.gift_id = [dic objectForKey:kHMD("gift_id")];
            if ([dic objectForKey:kHMD("intimacy_relation")]) {

                qyParm_giftModel.intimacy_relation = [dic objectForKey:kHMD("intimacy_relation")];

            }
            
            qyParm_giftModel.gift_logo = [dic objectForKey:kHMD("gift_logo")];

            qyParm_giftModel.gift_name = [dic objectForKey:kHMD("gift_name")];

            qyParm_giftModel.gift_number = [dic objectForKey:kHMD("gift_number")];

            qyParm_giftModel.treasure_number = [data valueForKey:kHMD("treasure_number")];;

            qyParm_giftModel.treasure_icon = [data valueForKey:kHMD("treasure_icon")];

            qyParm_giftModel.treasure_name = [data valueForKey:kHMD("treasure_name")];


            qyParm_giftModel.treasure_category = [data valueForKey:kHMD("treasure_category")];

            
            QYCLA_VoiceRoomMessageGiftLayout *layout = [[QYCLA_VoiceRoomMessageGiftLayout alloc] init];
            [layout qyFunc_layoutWithModel:qyParm_giftModel];
            
            [self.dataSourceArray addObject:layout];
        }];
        
    }
}

- (void)qyFunc_roomGiftMessage:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    

    if ([data valueForKey:@"room_id"]){

        NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
        if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
            return;
        }
    }
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    NSString *qyParm_gift_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_id"]];
    NSString *qyParm_gift_logo = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_logo"]];
    NSString *qyParm_gift_name = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_name"]];
    NSString *qyParm_gift_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_number"]];
    
    NSArray *qyParm_user_list = [data valueForKey:@"user_list"];


    
    for (NSDictionary *dic in qyParm_user_list) {
        
        if (self.needShowUnread == YES) {
            self.qyParm_unreadCount ++;
            
            self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
            
            [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
            
        } else {
            
            self.qyParm_unreadButton.hidden = YES;
            
            self.qyParm_unreadCount = 0;
        }
        
        kWeakObj(self);
        [self qyFunc_addDataUpdateHandler:^{
            
            kStrongObj(self);
            
            NSString *user_id = [NSString stringWithFormat:@"%@", [dic valueForKey:@"user_id"]];
            NSString *user_nickname = [NSString stringWithFormat:@"%@", [dic valueForKey:@"user_nickname"]];
            
            QYCLA_VoiceRoomMessageGiftModel *qyParm_giftModel = [[QYCLA_VoiceRoomMessageGiftModel alloc] init];
            qyParm_giftModel.fUser = qyParm_userModel;
            qyParm_giftModel.user_nickname = user_nickname;
            qyParm_giftModel.user_id = user_id;
            qyParm_giftModel.gift_id = qyParm_gift_id;
            qyParm_giftModel.gift_logo = qyParm_gift_logo;
            qyParm_giftModel.gift_name = qyParm_gift_name;
            qyParm_giftModel.gift_number = qyParm_gift_number;
            if ([dic objectForKey:kHMD("intimacy_relation")]) {

                qyParm_giftModel.intimacy_relation = [dic objectForKey:kHMD("intimacy_relation")];

            }

            if ([data valueForKey:kHMD("treasure_number")]) {

                NSString *treasure_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"treasure_number"]];
                if (qyParm_gift_number.isNotBlank) {
                    qyParm_giftModel.treasure_number = treasure_number;
                    qyParm_giftModel.treasure_icon = [data valueForKey:kHMD("treasure_icon")];

                    qyParm_giftModel.treasure_name = [data valueForKey:kHMD("treasure_name")];

                    qyParm_giftModel.treasure_category = [data valueForKey:kHMD("treasure_category")];

                }
            }
            QYCLA_VoiceRoomMessageGiftLayout *layout = [[QYCLA_VoiceRoomMessageGiftLayout alloc] init];
            layout.delegate = self;
            [layout qyFunc_layoutWithModel:qyParm_giftModel];

            [self.dataSourceArray addObject:layout];
        }];
        
    }
    
}


///  宝箱合并
- (void)qyFunc_roomGiftMessage2:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];
    
    NSString *treasure_name = [NSString stringWithFormat:@"%@",[data objectForKey:kHMD("treasure_name")]];
    NSString *treasure_number = [NSString stringWithFormat:@"%@",[data objectForKey:kHMD("treasure_number")]];
    NSString *treasure_icon = [NSString stringWithFormat:@"%@",[data objectForKey:kHMD("treasure_icon")]];
    NSString *treasure_combo_times = [NSString stringWithFormat:@"%@",[data valueForKey:@"treasure_combo_times"]];
    NSString *treasure_category = [NSString stringWithFormat:@"%@",[data valueForKey:@"treasure_category"]];

    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    NSArray *qyParm_user_list = [data valueForKey:@"user_list"];

    
    for (NSDictionary *dic in qyParm_user_list) {
        
        if (self.needShowUnread == YES) {
            self.qyParm_unreadCount ++;
            
            self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
            
            [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
            
        } else {
            
            self.qyParm_unreadButton.hidden = YES;
            
            self.qyParm_unreadCount = 0;
        }
        
        kWeakObj(self);
        [self qyFunc_addDataUpdateHandler:^{
            
            kStrongObj(self);
            
            NSArray *gift_list = [data valueForKey:@"gift_list"];
            if(gift_list.count > 0){
                
                
                QYCLA_VoiceRoomMessageGiftModel *qyParm_giftModel = [QYCLA_VoiceRoomMessageGiftModel yy_modelWithDictionary:data];
                qyParm_giftModel.combo_num = treasure_combo_times;
                qyParm_giftModel.treasure_icon = treasure_icon;
                qyParm_giftModel.treasure_name = treasure_name;
                qyParm_giftModel.treasure_number = treasure_number;
                qyParm_giftModel.treasure_category = treasure_category;

                qyParm_giftModel.fUser = qyParm_userModel;
                qyParm_giftModel.giftList = [NSArray yy_modelArrayWithClass:[QYCLA_VoiceRoomMessageGiftModel class] json:gift_list];
                
                NSString *user_id = [NSString stringWithFormat:@"%@", [dic valueForKey:@"user_id"]];
                NSString *user_nickname = [NSString stringWithFormat:@"%@", [dic valueForKey:@"user_nickname"]];
                qyParm_giftModel.user_nickname = user_nickname;
                qyParm_giftModel.user_id = user_id;
                if ([dic objectForKey:kHMD("intimacy_relation")]) {
                    qyParm_giftModel.intimacy_relation = [dic objectForKey:kHMD("intimacy_relation")];
                }
                
                QYCLA_VoiceRoomMessageGiftLayout *layout = [[QYCLA_VoiceRoomMessageGiftLayout alloc] init];
                layout.delegate = self;
                [layout qyFunc_layoutWithModel:qyParm_giftModel];
                [self.dataSourceArray addObject:layout];
            }
            
        }];
        
    }

}


- (void)qyFunc_superGift:(NSNotification *)noti {
    
    if([[QYCLA_UserDefaults qyFunc_getConfigModel].can_show_public_super isEqualToString:@"N"]){
        return;
    }
    
    
    NSDictionary *data = noti.object;
    if (![self qyParm_canShow:data]) {
        return;
    }
    if (![data objectForKey:kHMD("send_gift_text")]) {

        return;
    }

    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    NSString *qyParm_gift_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_id"]];
    NSString *qyParm_gift_name = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_name"]];
    NSString *qyParm_gift_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_number"]];
    NSString *gift_logo = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_logo"]];

    NSString *room_total_rich = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_total_rich"]];
    NSString *gift_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_coin"]];
    NSString *send_gift_text = [NSString stringWithFormat:@"%@", [data valueForKey:@"send_gift_text"]];
    NSArray *qyParm_user_list = [data valueForKey:@"user_list"];


    
    for (NSDictionary *dic in qyParm_user_list) {
        
        if (self.needShowUnread == YES) {
            self.qyParm_unreadCount ++;
            
            self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
            
            [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
            
        } else {
            
            self.qyParm_unreadButton.hidden = YES;
            
            self.qyParm_unreadCount = 0;
        }
        
        kWeakObj(self);
        [self qyFunc_addDataUpdateHandler:^{
            
            kStrongObj(self);
            
            NSString *user_id = [NSString stringWithFormat:@"%@", [dic valueForKey:@"user_id"]];
            NSString *user_nickname = [NSString stringWithFormat:@"%@", [dic valueForKey:@"user_nickname"]];
            NSString *user_avatar = [NSString stringWithFormat:@"%@", [dic valueForKey:@"user_avatar"]];
            
            
            QYCLA_VoiceRoomMessageGiftModel *qyParm_giftModel = [[QYCLA_VoiceRoomMessageGiftModel alloc] init];
            qyParm_giftModel.messageType = YZEVoiceRoomMessageSuperGift;
            qyParm_giftModel.fUser = qyParm_userModel;
            qyParm_giftModel.user_nickname = user_nickname;
            qyParm_giftModel.user_avatar = user_avatar;
            qyParm_giftModel.user_id = user_id;
            
            qyParm_giftModel.gift_id = qyParm_gift_id;
            qyParm_giftModel.gift_logo = gift_logo;
            qyParm_giftModel.gift_name = qyParm_gift_name;
            qyParm_giftModel.gift_number = qyParm_gift_number;
            qyParm_giftModel.gift_coin = gift_coin;
            
            qyParm_giftModel.room_total_rich = room_total_rich;
            qyParm_giftModel.send_gift_text =send_gift_text;
            
            if ([data valueForKey:kHMD("treasure_name")]) {
                qyParm_giftModel.treasure_number = [data valueForKey:kHMD("treasure_number")];;
                qyParm_giftModel.treasure_icon = [data valueForKey:kHMD("treasure_icon")];
                qyParm_giftModel.treasure_name = [data valueForKey:kHMD("treasure_name")];
                qyParm_giftModel.treasure_category = [data valueForKey:kHMD("treasure_category")];
            }

            
            QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
            [layout qyFunc_layoutWithModel:qyParm_giftModel];
            
            [self.dataSourceArray addObject:layout];
            
        }];
        
    }
}

- (void)qyFunc_gameInfoForMessageGift:(NSNotification *)noti {
    if([[QYCLA_UserDefaults qyFunc_getConfigModel].can_show_public_super isEqualToString:@"N"]){
        return;
    }
    NSDictionary *data = noti.object;
    if (![self qyParm_canShow:data]) {
        return;
    }
    
    if (self.needShowUnread == YES) {
        self.qyParm_unreadCount ++;
        self.qyParm_unreadButton.hidden =  !self.qyParm_unreadCount;
        [self.qyParm_unreadButton setTitle:[NSString stringWithFormat:@"%ld条新消息", self.qyParm_unreadCount] forState:UIControlStateNormal];
    } else {
        self.qyParm_unreadButton.hidden = YES;
        self.qyParm_unreadCount = 0;
    }
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        kStrongObj(self);
        
        QYCLA_VoiceGameInfoModel *gift = [QYCLA_VoiceGameInfoModel qyFunc_modelWithJson:data];
        
        QYCLA_VoiceRoomMessageGiftModel *qyParm_giftModel = [[QYCLA_VoiceRoomMessageGiftModel alloc] init];
        qyParm_giftModel.messageType = YZEVoiceRoomMessageGameInfoMessage;
        qyParm_giftModel.msg = gift.conversationText;

        QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
        [layout qyFunc_layoutWithModel:qyParm_giftModel];
        
        [self.dataSourceArray addObject:layout];
    }];

}

- (BOOL)qyParm_canShow:(NSDictionary *)data{
    if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        return true;
    }
    if ([data objectForKey:@"room_id"]) {


        if ([[NSString stringWithFormat:@"%@",[data objectForKey:@"room_id"]] isEqualToString:self.qyParm_baseModel.room_id]) {
            return true;
        }
    }
    return false;
}


- (void)xz_wecomle:(NSNotification *)data {
    NSDictionary *object = data.object;
    NSDictionary *qyParm_dict = [object objectForKey:kHMD("wecomle")];


    NSString *name = [object objectForKey:kHMD("userName")];

    NSString *userId = kstrForMat([object objectForKey:@"user_id"], @"");


    [self weclomeTipAction:qyParm_dict.yy_modelToJSONString withUserName:name userId:userId];
}

- (void)qyFunc_donotFollow {
    
    
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        
        QYCLA_VoiceRoomMessageFollowModel *qyParm_follow = [[QYCLA_VoiceRoomMessageFollowModel alloc] init];
        qyParm_follow.is_follow = NO;
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            qyParm_follow.isLive = true;
        }
        
        QYCLA_VoiceRoomFollowRoomLayout *layout = [[QYCLA_VoiceRoomFollowRoomLayout alloc] init];
        [layout qyFunc_layoutWithModel:qyParm_follow];
        
        [self.dataSourceArray addObject:layout];
    }];
    
}


- (void)qyFunc_buyGuardSuccess:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    
    QYCLA_VoiceRoomBaseUserModel *fUser = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    
    kWeakObj(self);
    [self qyFunc_addDataUpdateHandler:^{
        
        kStrongObj(self);
        
        NSString *guard_category = [NSString stringWithFormat:@"%@", [data valueForKey:@"guard_category"]];
        NSString *guard_user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"guard_user_id"]];
        NSString *guard_user_nickname = [NSString stringWithFormat:@"%@", [data valueForKey:@"guard_user_nickname"]];
        
        
        QYCLA_VoiceRoomMessageBuyGuardModel *qyParm_guardModel = [[QYCLA_VoiceRoomMessageBuyGuardModel alloc] init];
        qyParm_guardModel.messageType = YZEVoiceRoomMessageBuyGuard;
        qyParm_guardModel.fUser = fUser;
        qyParm_guardModel.guard_category = guard_category;
        qyParm_guardModel.guard_user_id = guard_user_id;
        qyParm_guardModel.guard_user_nickname = guard_user_nickname;
        
        QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
        [layout qyFunc_layoutWithModel:qyParm_guardModel];
        
        [self.dataSourceArray addObject:layout];
        
    }];
    
}


- (void)qyFunc_redPacketWillStart:(NSNotification *)noti {
    
    NSDictionary *d = noti.object;
    
    if ([d valueForKey:kHMD("msg_show")]) {

        NSString *msg_show = [d valueForKey:kHMD("msg_show")];

        
        if (msg_show.isNotBlank) {
            kWeakObj(self);
            [self qyFunc_addDataUpdateHandler:^{
                
                kStrongObj(self);
                
                QYCLA_VoiceRoomMessageCommonModel *system = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
                system.content = msg_show;
                system.messageType = YZEVoiceRoomMessageSystemNotice;
                QYCLA_VoiceRoomMessageContentLayout *systemLayout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
                [systemLayout qyFunc_layoutWithModel:system];
                
                [self.dataSourceArray addObject:systemLayout];
                
            } animated:NO];
        }
    }
    
}

- (void)qyFunc_redPacketStart:(NSNotification *)noti {
    
    NSDictionary *d = noti.object;
    
    if ([d valueForKey:kHMD("msg_show")]) {

        NSString *msg_show = [d valueForKey:kHMD("msg_show")];

        
        if (msg_show.isNotBlank) {
            kWeakObj(self);
            [self qyFunc_addDataUpdateHandler:^{
                
                kStrongObj(self);
                
                QYCLA_VoiceRoomMessageCommonModel *system = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
                system.content = msg_show;
                system.messageType = YZEVoiceRoomMessageSystemNotice;
                QYCLA_VoiceRoomMessageContentLayout *systemLayout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
                [systemLayout qyFunc_layoutWithModel:system];
                
                [self.dataSourceArray addObject:systemLayout];
                
            } animated:NO];
        }
    }
}

- (void)qyFunc_redPacketEnd:(NSNotification *)noti {
    
    NSDictionary *d = noti.object;
    
    if ([d valueForKey:kHMD("msg_show")]) {

        NSString *msg_show = [d valueForKey:kHMD("msg_show")];

        
        if (msg_show.isNotBlank) {
            kWeakObj(self);
            [self qyFunc_addDataUpdateHandler:^{
                
                kStrongObj(self);
                
                QYCLA_VoiceRoomMessageCommonModel *system = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
                system.content = msg_show;
                system.messageType = YZEVoiceRoomMessageSystemNotice;
                QYCLA_VoiceRoomMessageContentLayout *systemLayout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
                [systemLayout qyFunc_layoutWithModel:system];
                
                [self.dataSourceArray addObject:systemLayout];
                
            } animated:NO];
        }
    }
}

- (void)qyFunc_addNormalDataWithContent:(NSString *)content user_id:(NSString *)user_id messageType:(YZEVoiceRoomMessageType)messageType {
    
    QYCLA_VoiceRoomMessageCommonModel *model = [[QYCLA_VoiceRoomMessageCommonModel alloc] init];
    model.content = content;
    model.messageType = messageType;
    model.user_id = user_id;
    QYCLA_VoiceRoomMessageContentLayout *layout = [[QYCLA_VoiceRoomMessageContentLayout alloc] init];
    [layout qyFunc_layoutWithModel2:model];
    
    [self.dataSourceArray addObject:layout];
}

- (void)qyFunc_addNormalDataWithContent:(NSString *)content user_id:(NSString *)user_id {
    
    [self qyFunc_addNormalDataWithContent:content user_id:user_id  messageType:YZEVoiceRoomMessageNormal];
    
}



- (void)qyFunc_addDataUpdateHandler:(void (^)(void))qyParm_updateHandler animated:(BOOL)animated {
    
    [self.tableView beginUpdates];
    
    if (qyParm_updateHandler) {
        qyParm_updateHandler();
    }
    
    
    
    [self.tableView insertRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0]] withRowAnimation:UITableViewRowAnimationBottom];
    
    [self.tableView endUpdates];
    
    
    if (self.dataSourceArray.count > 0) {
        if (self.qyParm_isDragging || self.needShowUnread) {
            return;
        } else {
            
            [self.tableView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:self.dataSourceArray.count - 1 inSection:0] atScrollPosition:(UITableViewScrollPositionBottom) animated:animated];
        }
    }
}

- (void)qyFunc_addDataUpdateHandler:(void (^)(void))qyParm_updateHandler {
    
    [self qyFunc_addDataUpdateHandler:qyParm_updateHandler animated:YES];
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

- (void)dealloc {
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    [self removeObserverBlocks];
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}
- (UIView *)listView{
    return self.view;
}
@end

