#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_BaseGiftMenuView.h"
#import "QYCLA_BaseGiftDetailView.h"
#import "QYCLA_BaseGiftFunctionView.h"
#import "QYCLA_BaseGiftChooseCountView.h"
#import "QYCLA_DownloadGiftTool.h"
#import "QYCLA_BaseGiftPackView.h"
#import "QYCLA_BaseGiftContinueView.h"

#import "QYCLA_GiftExpressionWallView.h"
#import "LEEAlert.h"
#import "QYCLA_XZTransparentPopView.h"

#import "QYCLA_YZEUIKit.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WHPBtwAddVC.h"
#import "HWPanModal.h"
#import "QYCLA_NavigationController.h"
#import "QYCLA_OneClickGiveView.h"

#import "QYCLA_RoomRedEnvelopesVC.h"

@interface QYCLA_BaseGiftMaskView ()<UIGestureRecognizerDelegate, YZEBaseGiftMenuViewDelegate, YZEBaseGiftDetailViewDelegate, YZEBaseGiftFunctionViewDelegate, YZEBaseGiftChooseCountViewDelegate, YZEBaseGiftPackViewDelegate, YZEBaseGiftContinueViewDelegate>

@property (nonatomic, strong) NSMutableArray *qyParm_giftArray;

@property (nonatomic, weak) QYCLA_GiftExpressionWallView *qyParm_expressionWallView;

@property (nonatomic, weak) QYCLA_BaseGiftMenuView *qyParm_menuView;
@property (nonatomic, weak) QYCLA_BaseGiftDetailView *qyParm_detailView;
@property (nonatomic, weak) QYCLA_BaseGiftPackView *qyParm_packView;
@property (nonatomic, weak) QYCLA_BaseGiftChooseCountView *qyParm_chooseCountView;
@property (nonatomic, weak) QYCLA_BaseGiftContinueView *qyParm_continueView;
@property (nonatomic, weak) QYCLA_OneClickGiveView *qyParm_oneClickGiveView;

@property (nonatomic, strong) NSMutableArray *qyParm_packArray;
@property (nonatomic, assign) BOOL qyParm_isPackGift;


@property (nonatomic, copy) NSString *qyParm_select_knapsack_item_id;
@property (nonatomic, strong) QYCLA_BaseGiftDetailModel *qyParm_selectPackDetailModel;
@property (nonatomic, assign) BOOL qyParm_isClickContinue;
@property (nonatomic, strong) NSMutableDictionary *qyParm_parameter;
@property (nonatomic, assign) NSInteger qyParm_continueTimes;

@property (nonatomic, assign) BOOL qyParm_isRoom;

@property (nonatomic, assign) BOOL qyParm_isConnected;
@end

@implementation QYCLA_BaseGiftMaskView

- (NSString *)qyParm_select_gift_number{
    if(!_qyParm_select_gift_number){
        _qyParm_select_gift_number = @"1";
        if([[NSUserDefaults standardUserDefaults]objectForKey:@"qyParm_select_gift_number"]){
            _qyParm_select_gift_number = [[NSUserDefaults standardUserDefaults]objectForKey:@"qyParm_select_gift_number"];
        }
    }
    return _qyParm_select_gift_number;
}

- (instancetype)initWithFrameInRoom:(CGRect)frame roomId:(NSString *)roomId{
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
        [self qyFunc_addGesture];
        self.qyParm_isRoom = true;
        self.qyParm_public_chat_room_id = roomId;
        [self qyFunc_getGiftData];
        self.qyParm_continueTimes = 1;
        [self setViewFrame];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_getGiftData];
    
        self.qyParm_continueTimes = 1;
        [self setViewFrame];
    }
    return self;
}

- (void)treasureGiftSwtich:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *switch_gift = [NSString stringWithFormat:@"%@",[data objectForKey:@"switch_gift"]];
    
    if([switch_gift isEqualToString:@"Y"] && self.hidden == NO){
        [self.qyParm_giftArray removeAllObjects];
        [self qyFunc_getGiftData];
    }
    
}

- (void)qyFunc_addGesture {
        
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView)];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (void)setUser_id:(NSString *)user_id{
    _user_id = user_id;

}

- (void)qyFunc_getPackData{
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/knapsack/gift") pamameters:@{@"room_id":self.qyParm_public_chat_room_id.isNotBlank ? self.qyParm_public_chat_room_id : self.qyParm_music_game_room_id.isNotBlank ? self.qyParm_music_game_room_id:@"",@"gift_treasure":@"1"} qySucHandler:^(id  _Nonnull responseObject) {
        
        [self.qyParm_packArray removeAllObjects];
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *lits = [data valueForKey:@"list"];
        NSMutableArray *detailArray = [NSMutableArray array];
        
        for (NSDictionary *dic in lits) {
            
            QYCLA_BaseGiftDetailModel *detailmodel = [QYCLA_BaseGiftDetailModel qyFunc_modelWithJson:dic];
            [detailArray addObject:detailmodel];
        }
        
        QYCLA_BaseGiftModel *qyParm_giftModel = [[QYCLA_BaseGiftModel alloc] init];;
        qyParm_giftModel.items = [detailArray copy];
        qyParm_giftModel.rowCount = 2;
        qyParm_giftModel.itemCountPerRow = 4;
        qyParm_giftModel.needBackDelete = NO;
        [self.qyParm_packArray addObject:qyParm_giftModel];
        
        [self.qyParm_packView qyFunc_setViewDataWithArray:self.qyParm_packArray];
        [self.qyParm_oneClickGiveView.qyParm_packView qyFunc_setViewDataWithArray:self.qyParm_packArray];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        if (self.qyParm_packArray.count > 0) {
        }else{
            [self.qyParm_packView qyFunc_setNetworkError];
            [self.qyParm_oneClickGiveView.qyParm_packView qyFunc_setNetworkError];
        }
    }];
    
}

- (void)qyFunc_getGiftData {
    
    NSLog(@"获取礼物列表");
    [[QYCLA_DownloadGiftTool shareInstance] qyFunc_downloadGiftWithGiftData:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *gift = [data valueForKey:kHMD("gift")];

        if(gift.count > 0){
            [self.qyParm_giftArray removeAllObjects];
        }
        
        for (NSInteger i = 0; i < gift.count; i++) {
            QYCLA_BaseGiftModel *qyParm_giftModel = [QYCLA_BaseGiftModel qyFunc_modelWithJson:gift[i]];
            qyParm_giftModel.rowCount = 2;
            qyParm_giftModel.itemCountPerRow = 4;
            qyParm_giftModel.needBackDelete = NO;
            [self.qyParm_giftArray addObject:qyParm_giftModel];
        }
        if (self.qyParm_giftArray.count > 0) {
            QYCLA_BaseGiftModel *qyParm_giftModel = self.qyParm_giftArray[0];
//            QYCLA_BaseGiftDetailModel *m0oeee2 = [QYCLA_BaseGiftDetailModel new];
//            m0oeee2.gift_id = kHMD("-1234");
//            m0oeee2.gift_name = @"亲密关系";
            NSMutableArray *arr = [NSMutableArray arrayWithArray:qyParm_giftModel.items];
//            [arr insertObject:m0oeee2 atIndex:0];
            qyParm_giftModel.items = arr;
        }

        
        
        BOOL needSelectDefault = YES;
        if (self.qyParm_onlyShowPack == YES && [self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            needSelectDefault = NO;
        }
        [self.qyParm_menuView qyFunc_setViewDataWithArray:self.qyParm_giftArray needSelectDefault:needSelectDefault];
        if (self.qyParm_giftArray.count > 0 && self.showRedBagGift) {
        }
        [self.qyParm_detailView qyFunc_setViewDataWithArray:self.qyParm_giftArray];
    } qyParm_isRoom:self.qyParm_isRoom isMuicRoom:self.qyParm_music_game_room_id.isNotBlank];
    
    
 
}
- (void)qyFunc_recieveUserWithUser_avatar:(NSString *)user_avatar user_nickname:(NSString *)user_nickname {
    self.user_avatar = user_avatar;
    self.user_nickname = user_nickname;
    [self.qyParm_recieveUserView qyFunc_recieveUserWithUser_avatar:user_avatar user_nickname:user_nickname];
    [self.qyParm_oneClickGiveView.qyParm_recieveUserView qyFunc_recieveUserWithUser_avatar:user_avatar user_nickname:user_nickname];
}


- (void)qyFunc_setUpView {
    
    UIColor *defaultColor = kRGBColor(0x05001A, 1);
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = NORMAL_GIFT_VIEW_HEIGHT;;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = defaultColor;
    containerView.frame = containerViewF;
    [self addSubview:containerView];
    self.containerView = containerView;
    
    
    self.backgroundColor = defaultColor;
    
    
    
    
    QYCLA_BaseGiftMenuView *qyParm_menuView = [[QYCLA_BaseGiftMenuView alloc] init];
    qyParm_menuView.backgroundColor = defaultColor;
    qyParm_menuView.delegate = self;
    [containerView addSubview:qyParm_menuView];
    self.qyParm_menuView = qyParm_menuView;
    
    QYCLA_BaseGiftDetailView *qyParm_detailView = [[QYCLA_BaseGiftDetailView alloc] init];
    qyParm_detailView.delegate = self;
    [containerView addSubview:qyParm_detailView];
    self.qyParm_detailView = qyParm_detailView;
    qyParm_detailView.backgroundColor = defaultColor;
    
    QYCLA_BaseGiftFunctionView *qyParm_functionView = [[QYCLA_BaseGiftFunctionView alloc] init];
    qyParm_functionView.delegate = self;
    [containerView addSubview:qyParm_functionView];
    self.qyParm_functionView = qyParm_functionView;
    qyParm_functionView.backgroundColor = defaultColor;
    
    
    
    
    QYCLA_GiftExpressionWallView *giftWallView = [[QYCLA_GiftExpressionWallView alloc] init];
    [containerView addSubview:giftWallView];
    self.qyParm_expressionWallView = giftWallView;
    
    
    QYCLA_BaseGiftRecieveUserView *qyParm_recieveUserView = [[QYCLA_BaseGiftRecieveUserView alloc] init];
    [containerView addSubview:qyParm_recieveUserView];
    qyParm_recieveUserView.backgroundColor = defaultColor;
    self.qyParm_recieveUserView = qyParm_recieveUserView;
    
    QYCLA_BaseGiftContinueView *qyParm_continueView = [[QYCLA_BaseGiftContinueView alloc] init];
    qyParm_continueView.delegate = self;
    [containerView addSubview:qyParm_continueView];
    self.qyParm_continueView = qyParm_continueView;
    

    UILabel *line = [UILabel new];
    [line setBackgroundColor:kRGBColor(0xffffff, 0.1)];
    [containerView addSubview:line];
    line.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpaceToView(0, qyParm_recieveUserView).whc_Height(1);

}

- (void)qyFunc_meneView:(QYCLA_BaseGiftMenuView *)qyParm_menuView didSelectItemAtIndex:(NSInteger)index {
    
    
    [self.qyParm_packView qyFunc_setGiftPackViewStatus:YES];
    
    [qyParm_menuView qyFunc_setPackStatus:NO];
    
    [self.qyParm_detailView scrollToFaceGroupIndex:index];
    
    [self.qyParm_packView qyFunc_hidePrompt:nil];
    
    [self.qyParm_oneClickGiveView.qyParm_packView qyFunc_hidePrompt:nil];
    
    [self.qyParm_functionView showOneClickBtn:NO];
}

- (void)qyFunc_didTouchPackWithMeneView:(QYCLA_BaseGiftMenuView *)qyParm_menuView {
    [self qyFunc_showDarwView:false];
    
    [self.qyParm_packView qyFunc_setGiftPackViewStatus:NO];
    
    [qyParm_menuView qyFunc_setPackStatus:YES];
    
    [self.qyParm_functionView qyFunc_changeToScore:NO];
    
    [self qyFunc_didBackWithFunctionView:false];
    
    if(self.qyParm_onlyShowPack || !self.qyParm_isRoom){
        [self.qyParm_functionView showOneClickBtn:YES];
    }else{
        [self.qyParm_functionView showOneClickBtn:NO];
    }
}

- (void)qyFunc_packViewScrollToMenuIndex:(NSInteger)index {
    
}

- (void)qyFunc_packViewDidSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BaseGiftModel *qyParm_giftModel = self.qyParm_packArray[indexPath.section];
    
    QYCLA_BaseGiftDetailModel *qyParm_detailModel = qyParm_giftModel.items[indexPath.item];
    
    self.qyParm_selectPackDetailModel = qyParm_detailModel;
    
    self.qyParm_select_knapsack_item_id = qyParm_detailModel.knapsack_item_id;
    

    [self.qyParm_detailView qyFunc_hidePrompt:^{
        if([qyParm_detailModel.goods_category isEqualToString:@"treasure"] || [qyParm_detailModel.goods_category isEqualToString:@"lucky_gold"]){
            [self.qyParm_detailView showRuleUrl:qyParm_detailModel];
        }
    }];
        
}

- (void)qyFunc_detailViewScrollToMenuIndex:(NSInteger)index {
    if(index >= self.qyParm_giftArray.count){
        return;
    }
    QYCLA_BaseGiftModel *baseGiftModel = self.qyParm_giftArray[index];
    if ([baseGiftModel.category_id isEqualToString:@"99"]) {
        [self.qyParm_functionView qyFunc_changeToScore:YES];
    } else {
        [self.qyParm_functionView qyFunc_changeToScore:NO];
    }
    [self.qyParm_menuView scrollToMenuIndex:index];
    
}

- (void)qyFunc_detailViewDidSelectItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    
    
    [self.qyParm_functionView endEditing:true];
    [self.qyParm_expressionWallView endEditing:true];
    
    if (indexPath.row == -100) {
        if (![[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"Y"]) {

            LEEAlert.alert.config.LeeContent(@"发送红包需要实名认证哦～").LeeAction(@"知道了", nil).LeeAction(@"去实名", ^{
                [QYCLA_MGJRouter openURL:kHMD("YZERoomPushUserCertification")];
            }).LeeShow();
            return;
        }
        [self qyFunc_hideView];

        
        if(self.qyParm_isRoom){
            [QYCLA_MGJRouter openURL:qyParm_MCORoomPushHandRedBagRouter];
        }else{
            QYCLA_RoomRedEnvelopesVC *ran1k = [[QYCLA_RoomRedEnvelopesVC alloc] init];
            ran1k.redVCType = SendRedVCTypePrivate;
            ran1k.user_id = self.user_id;
            ran1k.user_nickname = self.user_nickname;
            ran1k.user_avatar = self.user_avatar;
            ran1k.gk_navTitle = @"发红包";
            UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            [vc.navigationController pushViewController:ran1k animated:YES];
        }
        return;
    }
    if (indexPath.row == -1234) {
        [self clickBtw];
        return;
    }
    
    QYCLA_BaseGiftModel *qyParm_giftModel = self.qyParm_giftArray[indexPath.section];
    
    QYCLA_BaseGiftDetailModel *qyParm_detailModel = qyParm_giftModel.items[indexPath.item];
    
    self.qyParm_selectNormalDetailModel = qyParm_detailModel;
    
    self.qyParm_select_gift_id = qyParm_detailModel.gift_id;
    [self qyFunc_showDarwView:[qyParm_detailModel.gift_draw_flg isEqualToString:@"Y"]];

}

- (void)qyFunc_showDarwView:(BOOL)show{
    
}
- (void)showGift {
}

- (void)clickBtw {
    [self showBtw:self.user_id :self.user_avatar];
}

- (void)showBtw:(NSString *)user_id :(NSString *)user_avatar{
    QYCLA_WHPBtwAddVC *vc = [QYCLA_WHPBtwAddVC new];
    QYCLA_UserModel *userm = [QYCLA_UserModel new];
    userm.user_id = user_id;
    userm.user_avatar = user_avatar;
    vc.user = userm;
    QYCLA_NavigationController *nav = [QYCLA_NavigationController rootVC:vc];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentPanModal:nav];
}


- (void)qyFunc_didTouchToChooseCountWithFunctionView:(QYCLA_BaseGiftFunctionView *)qyParm_functionView {
    
    CGFloat x = qyParm_functionView.qyParm_chooseButton.centerX;
    
    CGRect chooseF = [qyParm_functionView.qyParm_chooseButton convertRect:qyParm_functionView.qyParm_chooseButton.frame toView:self];
    
    [self.qyParm_chooseCountView qyFunc_showViewWithPoint:CGPointMake(x, chooseF.origin.y - kScaleWidth(15))];
    
    [self qyFunc_didBackWithFunctionView:false];
    
}

- (void)qyFunc_didBackWithFunctionView:(BOOL)showCount{
    if (showCount) {
        [self hideExpressionWallView];
    }else{
        [self.qyParm_detailView qyFunc_hidePrompt:^{
        }];
        [self.qyParm_packView qyFunc_hidePrompt:nil];
        
        [self.qyParm_oneClickGiveView.qyParm_packView qyFunc_hidePrompt:nil];
    }
}



- (void)refreshPriceLabel:(NSInteger)price {
    
    NSString *monstr = [NSString stringWithFormat:kHMD("%ld"),price];


    NSString *prompt = [NSString stringWithFormat:@"需花费%@%@",monstr,kCoinName];
    NSRange range = [prompt rangeOfString:monstr];
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:prompt color:[UIColor whiteColor] font:kGlobelRegularFont(14)];
    [attr yy_setColor:kThemeColor2 range:range];
    [self.qyParm_expressionWallView.needPriceLabel setAttributedText:attr];
}
- (void)qyFunc_updateNeedPrice:(NSInteger)count{
    [self refreshPriceLabel:MAX(count, 1) * [self.qyParm_selectNormalDetailModel.gift_coin intValue]];
}

- (void)showExpressionWallView {
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = YES;
    
    [[IQKeyboardManager sharedManager]setKeyboardDistanceFromTextField:kScaleWidth(80)];
    
    [self.qyParm_functionView qyFunc_byDraw];
    [self qyFunc_didBackWithFunctionView:false];
    [self.qyParm_expressionWallView setModel:self.qyParm_selectNormalDetailModel];
    if (self.user_id.isNotBlank) {
        NSString *user_ids = self.user_id;
        NSArray *userArray = [user_ids componentsSeparatedByString:@","];




        NSInteger count = userArray.count;
        [self refreshPriceLabel:MAX(count, 1) * [self.qyParm_selectNormalDetailModel.gift_coin intValue]];
    }
    [UIView animateWithDuration:0.3 animations:^{
        [self.containerView setHeight:NORMAL_GIFT_VIEW_HEIGHT - kScaleWidth(70)];
        self.containerView.bottom = self.height;
        [self setViewFrame];
        self.qyParm_menuView.hidden = true;
        [self.qyParm_expressionWallView setMj_x:0];
    }];
}

- (void)hideExpressionWallView {
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = NO;
    [[IQKeyboardManager sharedManager]setKeyboardDistanceFromTextField:10];
    
    [self.qyParm_expressionWallView setDataText:@""];




    [self.qyParm_functionView qyFunc_showCount];
    [self.qyParm_expressionWallView endEditing:true];
    [UIView animateWithDuration:0.3 animations:^{
        [self.containerView setHeight:NORMAL_GIFT_VIEW_HEIGHT];
        self.containerView.bottom = self.height;
        [self setViewFrame];
        self.qyParm_menuView.hidden = false;
        
        [self.qyParm_expressionWallView setMj_x:kWidth];
    }];
}

//一键送礼
- (void)qyFunc_didTouchToOneClickGiveWithFunctionView:(QYCLA_BaseGiftFunctionView *)qyParm_functionView{
    self.qyParm_oneClickGiveView.hidden = NO;
    
    //还原页面数据和按钮状态
    [self.qyParm_oneClickGiveView.qyParm_packView selectedAll:NO];
    [self.qyParm_oneClickGiveView.allSelectedBtn setSelected:NO];
    [self.qyParm_oneClickGiveView checkButtonStatus];
    
    [self.containerView bringSubviewToFront:self.qyParm_oneClickGiveView];
    
    MJWeakSelf;
    self.qyParm_oneClickGiveView.qyParm_sendHandler = ^(NSArray * _Nonnull giftArrs) {
        
        [weakSelf OneClickSendRequest:giftArrs];
        
//        dispatch_group_t group = dispatch_group_create();
//        dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
//        for (QYCLA_BaseGiftDetailModel *qyParm_giftDetailModel in giftArrs) {
//
//            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
//
//            if (!self.qyParm_music_game_room_id.isNotBlank) {
//                parameters[@"room_id"] = weakSelf.qyParm_public_chat_room_id;
//
//            }
//            parameters[kHMD("user_ids")] = weakSelf.user_id;
//
//            dispatch_group_enter(group);
//            dispatch_sync(queue, ^{
//                [weakSelf qyFunc_sendGiftWithParameters:parameters detailModel:qyParm_giftDetailModel completeBlock:^{
//                    dispatch_group_leave(group);
//                }];
//            });
//        }
//
//        dispatch_group_notify(group, dispatch_get_main_queue(), ^{
//            NSLog(@"请求完成后走这里,回到主线程 刷新UI");
//        });
    };
    
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_oneClickGiveView.frame = CGRectMake(0, 0, self.containerView.frame.size.width, self.containerView.frame.size.height);
    }];
}

- (void)OneClickSendRequest:(NSArray *)giftArrs{
    
    if(giftArrs.count){
        
        __block NSMutableArray *arr = [NSMutableArray arrayWithArray:giftArrs];
        
        QYCLA_BaseGiftDetailModel *qyParm_giftDetailModel = arr.firstObject;
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        
        if (!self.qyParm_music_game_room_id.isNotBlank) {
            parameters[@"room_id"] = self.qyParm_public_chat_room_id;

        }
        parameters[kHMD("user_ids")] = self.user_id;
        
        MJWeakSelf;
        [self qyFunc_sendGiftWithParameters:parameters detailModel:qyParm_giftDetailModel completeBlock:^{
            [arr removeFirstObject];
            if(arr.count){
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [weakSelf OneClickSendRequest:arr];
                });
            }
        }];
        
    }
}

- (void)qyFunc_didTouchToSendGiftWithFunctionView:(QYCLA_BaseGiftFunctionView *)qyParm_functionView {
    
    [self qyFunc_sendGift];
    
}

- (void)qyFunc_didChangeGiftCountWithFunctionView:(NSString *)qyParm_giftCount{
    self.qyParm_select_gift_number = qyParm_giftCount;
}

- (void)qyFunc_chooseCountViewDidSelectRowAtIndex:(NSInteger)index {
    
    
    YZEBaseGiftChooseCountModel *model = self.qyParm_chooseCountView.dataSourceArray[index];
    
    [self.qyParm_functionView qyFunc_updateCount:model.count];
    
    self.qyParm_select_gift_number = model.count;
}



- (void)qyFunc_sendGift {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    
    if (self.qyParm_posts_id.isNotBlank) {
        parameters[kHMD("posts_id")] = self.qyParm_posts_id;


    } else {
        parameters[kHMD("user_ids")] = self.user_id;

    }
    
    [self qyFunc_sendGiftWithParameters:parameters];
}


- (void)qyFunc_didTouchContinueWithView:(QYCLA_BaseGiftContinueView *)qyParm_continueView {
    
    if (_qyParm_isConnected) {
        return;
    }
    _qyParm_isConnected = true;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.qyParm_isConnected = false;
    });
    
    NSInteger selectGiftNumber = [self.qyParm_select_gift_number integerValue];
    
    if (self.qyParm_packView.hidden == YES) {
        
        
        if ([self.qyParm_selectNormalDetailModel.gift_buy_category isEqualToString:kHMD("score")]) {


            
            
            NSInteger score = [self.qyParm_selectNormalDetailModel.gift_score integerValue];
            
            
            NSInteger selfScore = [[QYCLA_UserDefaults qyFunc_getUserModel].user_score integerValue];
            
            if (selfScore >= score * selectGiftNumber
                && selfScore < score * selectGiftNumber *1
                ) {
                
                [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:@"积分不足,请赚取积分" message:@"" cancelHandler:^{
                    
                } sureHandler:^{
                    [self qyFunc_gotoTask];
                }];
                
                [self.qyParm_continueView qyFunc_hideContinueView];
                
                [self qyFunc_sendGiftWithRequestParameters:self.qyParm_parameter];
                
                return;
            }
            
        } else {
            
            NSInteger coin = [self.qyParm_selectNormalDetailModel.gift_coin integerValue];
            
            
            NSInteger qyParm_selfCoin = [[QYCLA_UserDefaults qyFunc_getUserModel].user_coin integerValue];
            
            if (qyParm_selfCoin >= coin * selectGiftNumber
                && qyParm_selfCoin < coin * selectGiftNumber
                ) {
                
                [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:@"余额不足,请充值" message:@"" cancelHandler:^{
                    
                } sureHandler:^{
                    [self.qyParm_functionView qyFunc_recharge];
                }];
                
                [self.qyParm_continueView qyFunc_hideContinueView];
                
                [self qyFunc_sendGiftWithRequestParameters:self.qyParm_parameter];
                
                return;
            }
        }
    } else {
        
        
        NSInteger selfNumber = [self.qyParm_selectPackDetailModel.gift_number integerValue];
        
        if (selfNumber >= selectGiftNumber && selfNumber < selectGiftNumber
            ) {
            
            [Toast showTipsViewWithString:@"亲,礼物数量不够哦~"];
            
            [self.qyParm_continueView qyFunc_hideContinueView];
            
            [self qyFunc_sendGiftWithRequestParameters:self.qyParm_parameter];
            
            
            
            return;
        }
    }
    
    self.qyParm_isClickContinue = YES;
    
    self.qyParm_continueTimes++;
    
    
    [self.qyParm_continueView qyFunc_setContinueContentWithNumber:@(self.qyParm_continueTimes).stringValue];
    
    [self.qyParm_continueView qyFunc_showContinueView];
    [self qyFunc_sendGiftWithRequestParameters:self.qyParm_parameter];
    
}


- (void)qyFunc_didEndContinueWithView:(QYCLA_BaseGiftContinueView *)qyParm_continueView {
    self.qyParm_isClickContinue = false;
    self.qyParm_functionView.qyParm_sendButton.hidden = false;
    [self qyFunc_hideView];
}


- (void)qyFunc_showContinue {
    self.qyParm_isClickContinue = YES;
    self.qyParm_continueTimes = 1;
    
    self.qyParm_functionView.qyParm_sendButton.hidden = YES;
    
    [self.qyParm_continueView qyFunc_showContinueView];
    
    [self.qyParm_continueView qyFunc_setContinueContentWithNumber:@(self.qyParm_continueTimes).stringValue];
    
    [self.containerView bringSubviewToFront:self.qyParm_continueView];
    
}


- (void)qyFunc_sendGiftWithParameters:(NSMutableDictionary *)parameters{
    [self qyFunc_sendGiftWithParameters:parameters detailModel:nil completeBlock:^{
        
    }];
}
//dModel为背包礼物一键赠送参数,赠送数量直接为拥有数量
- (void)qyFunc_sendGiftWithParameters:(NSMutableDictionary *)parameters detailModel:(QYCLA_BaseGiftDetailModel *)dModel completeBlock:(void (^)(void))complete{
    
    QYCLA_BaseGiftDetailModel *detailModel = self.qyParm_selectNormalDetailModel;
    
    if(dModel != nil){
        detailModel = dModel;
    }
    
    if (self.qyParm_onlyShowPack == YES && [self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && ![detailModel.goods_category isEqualToString:@"treasure"]) {
        
        if ([detailModel.gift_buy_category isEqualToString:kHMD("score")]) {
            [Toast showTipsViewWithString:@"积分礼物不能送自己哦"];
            if(complete){
                complete();
            }
            return;
        }
//        else if ([detailModel.gift_buy_category isEqualToString:kHMD("coin")]){
//
//            if(complete){
//                complete();
//            }
//            [Toast showTipsViewWithString:@"金币礼物不能送自己哦"];
//            return;
//        }
        else if ([detailModel.gift_buy_category isEqualToString:@"get"]) {
            if(complete){
                complete();
            }
            [Toast showTipsViewWithString:@"热度礼物不能送自己哦~"];
            return;
        }
    }
    
    [self.qyParm_parameter removeAllObjects];
    
    self.qyParm_parameter = parameters;
    
    
    NSInteger count = 0;
    kLog(@"---点击赠送%@", [QYCLA_UserDefaults qyFunc_getUserModel].user_coin);
    
    
    if (self.qyParm_posts_id.isNotBlank) {
        
        count = 1;
        
    } else {
        
        NSString *user_ids = [parameters valueForKey:kHMD("user_ids")];
        
        
        NSArray *userArray = [user_ids componentsSeparatedByString:@","];
        
        
        
        
        
        count = userArray.count;
    }
    
    if (self.qyParm_packView.hidden == YES) {
        if (!self.qyParm_select_gift_id.isNotBlank) {
            [Toast showTipsViewWithString:@"请选择您想要赠送的礼物~"];
            if(complete){
                complete();
            }
            return;
        }
        parameters[kHMD("gift_id")] = self.qyParm_select_gift_id;
        
        if ([detailModel.gift_buy_category isEqualToString:kHMD("score")]) {
            
            
            NSInteger score = [detailModel.gift_score integerValue];
            NSInteger number = [self.qyParm_select_gift_number integerValue];
            NSInteger selfScore = [[QYCLA_UserDefaults qyFunc_getUserModel].user_score integerValue];
            if (selfScore < count * score * number) {
                [QYCLA_YZEGlobalTool qyFunc_gotoTaskWithTitle:@"积分不足,请赚取积分" message:@"" cancelHandler:^{
                } sureHandler:^{
                    [self qyFunc_gotoTask];
                }];
                if(complete){
                    complete();
                }
                return;
            }
        } else {
            NSInteger coin = [detailModel.gift_coin integerValue];
            NSInteger number = [self.qyParm_select_gift_number integerValue];
            NSInteger qyParm_selfCoin = [[QYCLA_UserDefaults qyFunc_getUserModel].user_coin integerValue];
            
            NSInteger coinAll = count * coin * number;
            if([detailModel.goods_category isEqualToString:@"treasure"] && detailModel.discount_ratio_num.isNotBlank){
                coinAll = coinAll - detailModel.discount_ratio_num.integerValue;
            }
            
            if (qyParm_selfCoin < coinAll) {
                [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:@"余额不足,请充值" message:@"" cancelHandler:^{
                } sureHandler:^{
                    [self.qyParm_functionView qyFunc_recharge];
                }];
                if(complete){
                    complete();
                }
                return;
            }
        }
    } else {
        
        if(dModel){
            parameters[kHMD("knapsack_item_id")] = detailModel.knapsack_item_id;
        }else{
            
            if (!self.qyParm_select_knapsack_item_id.isNotBlank) {
                [Toast showTipsViewWithString:@"请选择您想要赠送的礼物~"];
                if(complete){
                    complete();
                }
                return;
            }
            
            parameters[kHMD("knapsack_item_id")] = self.qyParm_select_knapsack_item_id;
            
            NSInteger number = [self.qyParm_select_gift_number integerValue];
            NSInteger selfNumber = [self.qyParm_selectPackDetailModel.gift_number integerValue];
            if (selfNumber < count * number) {
                [Toast showTipsViewWithString:@"亲,礼物数量不够哦~"];
                if(complete){
                    complete();
                }
                return;
            }
        }
    }
    
    
    if (self.qyParm_packView.hidden == YES) {
        if ([detailModel.gift_love_wall_flg isEqualToString:@"Y"]) {
            

            if (self.qyParm_menuView.hidden) {
                NSString *qyParm_str = self.qyParm_expressionWallView.textView.text;
                parameters[@"love_wall_content"] = qyParm_str.isNotBlank?qyParm_str:@"爱在不言中";
                [self hideExpressionWallView];
                [self qyFunc_hideView];
                [self qyFunc_sendGiftWithRequestParameters:parameters];
            }else{
                [self showExpressionWallView];
            }
            
            if(complete){
                complete();
            }
            return;
        }
    }
    
    self.qyParm_isConnected = true;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.qyParm_isConnected = false;
    });
    
    if (count > 1) {
        [self qyFunc_hideView];
    } else {
        if(!dModel && ![detailModel.goods_category isEqualToString:@"treasure"] && ![detailModel.goods_category isEqualToString:@"lucky_gold"]){
            [self qyFunc_showContinue];
        }
    }
    
    if(dModel){
        [self qyFunc_sendGiftWithRequestParameters:parameters detailModel:dModel completeBlock:complete];
    }else{
        [self qyFunc_sendGiftWithRequestParameters:parameters];
    }
}


- (void)qyFunc_sendGiftWithRequestParameters:(NSMutableDictionary *)parameters{
    
    [self qyFunc_sendGiftWithRequestParameters:parameters detailModel:nil completeBlock:^{
        
    }];
}

- (void)qyFunc_sendGiftWithRequestParameters:(NSMutableDictionary *)parameters detailModel:(QYCLA_BaseGiftDetailModel *)dModel completeBlock:(void (^)(void))complete{
    
    NSInteger count = 0;
    NSString *path;
    
    QYCLA_BaseGiftDetailModel *detailModel = self.qyParm_selectNormalDetailModel;
    
    if (self.qyParm_packView.hidden == NO && self.qyParm_selectPackDetailModel!=nil) {
        detailModel = self.qyParm_selectPackDetailModel;
    }

    if(dModel != nil){
        detailModel = dModel;
    }
    
    
    kLog(@"---点击赠送%@", [QYCLA_UserDefaults qyFunc_getUserModel].user_coin);
    
    if ([detailModel.goods_category isEqualToString:@"treasure"]) {
        if (self.qyParm_onlyShowPack == YES && [self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]){
            path = kHMD("live/treasure/open");
        }else{
            path = kHMD("live/treasure/send");
            parameters[@"client_send_flg_new"] = @"Y";
            if(detailModel.knapsack_category.isNotBlank){
                parameters[@"knapsack_category"] = detailModel.knapsack_category;
            }
        }
        parameters[@"category"] = detailModel.gift_id;
    }else if ([detailModel.goods_category isEqualToString:@"lucky_gold"]){
        
        if (self.qyParm_onlyShowPack == YES && [self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]){
            path = kHMD("live/lucky-gold/open");
        }else{
            path = kHMD("live/lucky-gold/send");
        }
        parameters[@"client_send_flg_new"] = @"Y";
        
        NSString *user_ids = [parameters valueForKey:kHMD("user_ids")];
        NSArray *userArray = [user_ids componentsSeparatedByString:@","];
        count = userArray.count;
        parameters[@"lucky_gold_type_id"] = detailModel.gift_id;

    }else{
        if (self.qyParm_posts_id.isNotBlank) {
            count = 1;
            path = kHMD("user/shortposts/sendGift");
        } else {
            if (self.qyParm_packView.hidden == NO) {
                path = kHMD("user/knapsack/sendGift");
            } else {
                path = kHMD("live/gift/send");
            }
            NSString *user_ids = [parameters valueForKey:kHMD("user_ids")];
            NSArray *userArray = [user_ids componentsSeparatedByString:@","];
            count = userArray.count;
        }
    }
    
    if(dModel){
        if ([detailModel.goods_category isEqualToString:@"lucky_gold"]){
            parameters[kHMD("number")] = @([dModel.gift_number integerValue]);
        }else{
            parameters[kHMD("gift_number")] = @([dModel.gift_number integerValue]);
        }
    }else{
        if ([detailModel.goods_category isEqualToString:@"lucky_gold"]){
            parameters[kHMD("number")] = @([self.qyParm_select_gift_number integerValue]);
        }else{
            parameters[kHMD("gift_number")] = @([self.qyParm_select_gift_number integerValue]);
        }
    }
    NSString *loveStr = [parameters objectForKey:kHMD("love_wall_content")];

    if (loveStr.isNotBlank) {
        parameters[kHMD("gift_number")] = @(1);

    }
    if (self.qyParm_public_chat_room_id.isNotBlank) {
        parameters[kHMD("public_chat_room_id")] = self.qyParm_public_chat_room_id;
    }
    if (self.qyParm_music_game_room_id.isNotBlank) {
        parameters[kHMD("music_game_room_id")] = self.qyParm_music_game_room_id;
    }
    parameters[@"client_send_flg"] = @"Y";
    parameters[@"client_send_flg_user"] = @"Y";
    
    parameters[@"is_help_flg"] = @(self.is_help_flg);

    
    if([detailModel.goods_category isEqualToString:@"treasure"] || [detailModel.goods_category isEqualToString:@"lucky_gold"]){//宝箱
        [self.qyParm_functionView qyFunc_showLoadingOnSendBtn];
    }


    [[RequestManager shareInstance] qyFunc_requestWithPath:path pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
//        NSString *current_time = [NSString stringWithFormat:@"%@",[data objectForKey:@"current_time"]];

        if([parameters[@"client_send_flg_new"] isEqualToString:@"Y"]){
            
            if([data objectForKey:@"push_data_user"]){
                NSArray *push_data = [data objectForKey:@"push_data_user"];
                for (NSDictionary *push in push_data) {
                    NSMutableDictionary *dic = [NSMutableDictionary dictionaryWithDictionary:push];
//                    [dic setObject:current_time forKey:@"current_time"];
                    
                    [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:[NSMutableDictionary dictionaryWithDictionary:@{@"type":@"send_treasure_user",@"data":dic}] groupId:self.qyParm_public_chat_room_id];
                    
                    [self pushToData:push];
                }
            }else if ([data objectForKey:@"push_data"]){
                NSArray *push_data = [data objectForKey:@"push_data"];
                for (NSDictionary *push in push_data) {
                    NSMutableDictionary *dic = [NSMutableDictionary dictionaryWithDictionary:push];
                    [dic setObject:@"Y" forKey:@"old_treasure_show"];
//                    [dic setObject:current_time forKey:@"current_time"];
                    
                    [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:[NSMutableDictionary dictionaryWithDictionary:@{@"type":@"send_gift",@"data":dic}] groupId:self.qyParm_public_chat_room_id];
                    
                    [self pushToData:push];
                }
            }
            
        }else{
            
            if ([data objectForKey:kPushData]) {  ///@"msg_push_data" //普通礼物
                [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:[data objectForKey:kPushData] groupId:self.qyParm_public_chat_room_id];
                NSDictionary *msg_push_data= [NSDictionary dictionaryWithDictionary:[data objectForKey:kPushData]];
                NSDictionary *push = [NSDictionary dictionaryWithDictionary:[msg_push_data valueForKey:@"data"]];
                [self pushToData:push];
            }
        }
        
        NSArray *reward_list = [data valueForKey:kHMD("reward_list")];


        if (reward_list.count > 0) {
            QYCLA_XZTransparentPopView *popView = [[QYCLA_XZTransparentPopView alloc] init];
            popView.qyParm_title_img_url = data[kHMD("title_img_url")];

            popView.qyParm_btn_img_url = data[kHMD("btn_img_url")];

            popView.qyParm_btn_href = data[kHMD("btn_href")];

            popView.data = reward_list;
            [LEEAlert alert].config
            .LeeBackGroundColor([UIColor clearColor])
            .LeeHeaderColor([UIColor clearColor])
            .LeeAddCustomView(^(LEECustomView *custom) {
                custom.view = popView;
            })
            .LeeMaxWidth(popView.width)
            .LeeClickBackgroundClose(true)
            .LeeShow();
        }
        
        NSString *user_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_coin"]];
        
        NSString *user_score = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_score"]];
        
        NSString *rich_exp = [NSString stringWithFormat:@"%@", [data valueForKey:@"rich_exp"]];
        
        NSString *charm_exp = [NSString stringWithFormat:@"%@", [data valueForKey:@"charm_exp"]];
        
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_coin = user_coin;
        qyParm_userModel.user_score = user_score;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        [self.qyParm_functionView qyFunc_updateCoin];
        
        QYCLA_BaseGiftDetailModel *qyParm_detailModel = [[QYCLA_BaseGiftDetailModel alloc] init];
        qyParm_detailModel.charm_exp = charm_exp;
        qyParm_detailModel.rich_exp = rich_exp;
        
        
        QYCLA_BaseGiftDetailModel *selectModel;
        
        if(dModel){
            selectModel = dModel;
        }else{
            if (self.qyParm_packView.hidden == YES) {
                selectModel = self.qyParm_selectNormalDetailModel;
            } else {
                selectModel = self.qyParm_selectPackDetailModel;
            }
        }
        
        qyParm_detailModel.gift_number = [parameters valueForKey:kHMD("gift_number")];


        qyParm_detailModel.gift_id = selectModel.gift_id;
        qyParm_detailModel.gift_logo = selectModel.gift_logo;
        qyParm_detailModel.gift_name = selectModel.gift_name;
        qyParm_detailModel.gift_coin = selectModel.gift_coin;
        
        
        if (self.qyParm_sendGiftSuccessHandler) {
            self.qyParm_sendGiftSuccessHandler(qyParm_detailModel);
        }
        
        [self qyFunc_getPackData];
        
        if([detailModel.goods_category isEqualToString:@"treasure"] || [detailModel.goods_category isEqualToString:@"lucky_gold"]){//宝箱
            [self.qyParm_functionView qyFunc_removeLoadingOnSendBtn];
        }
        if(complete){
            complete();
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        if([detailModel.goods_category isEqualToString:@"treasure"] || [detailModel.goods_category isEqualToString:@"lucky_gold"]){//宝箱
            [self.qyParm_functionView qyFunc_removeLoadingOnSendBtn];
        }
        if(complete){
            complete();
        }
      
    } qyFiaHandler:^(NSError * _Nonnull error) {
        if([detailModel.goods_category isEqualToString:@"treasure"] || [detailModel.goods_category isEqualToString:@"lucky_gold"]){//宝箱
            [self.qyParm_functionView qyFunc_removeLoadingOnSendBtn];
        }
        if(complete){
            complete();
        }
    } qyParm_endRefresh:^{
   
    } showLoading:NO];
    
}

//拍拍房和拍卖房
-(void)pushToData:(NSDictionary *)push{
    
    NSDictionary *room_patted_info = [NSDictionary dictionaryWithDictionary:[push valueForKey:kHMD("room_patted_info")]];
    if (room_patted_info.allKeys.count >0){
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshIntimacyNotification object:room_patted_info];
    }
    NSDictionary *room_intimacys = [NSDictionary dictionaryWithDictionary:[push valueForKey:kHMD("room_intimacys")]];
     if (room_intimacys.allKeys.count >0){
         [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshIntimacyNotification object:room_intimacys];
     }
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    
    if ([touch.view isDescendantOfView:self.containerView] || [touch.view isDescendantOfView:self.qyParm_chooseCountView]) {
        return NO;
    }
    return YES;
}


- (void)qyFunc_showView {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardShow) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(treasureGiftSwtich:) name:kHMD("qyParm_treasure_swtich_notify") object:nil];
    
    self.qyParm_functionView.qyParm_sendButton.hidden = NO;
    
    self.qyParm_menuView.qyParm_onlyShowPack = self.qyParm_onlyShowPack;
    
    if (self.qyParm_giftArray == 0) {
        [self qyFunc_getGiftData];
    }else{
        [self qyFunc_getGiftData];
        
        
        self.qyParm_selectPackDetailModel = nil;
        self.qyParm_select_knapsack_item_id = @"";




        self.qyParm_selectNormalDetailModel = nil;
        self.qyParm_select_gift_id = @"";


        [self.qyParm_detailView qyFunc_resestView];
        [self qyFunc_showDarwView:false];
        if (self.qyParm_menuView.hidden) {
            [self hideExpressionWallView];
        }
    }
    
    [self qyFunc_getPackData];
    
    [self.qyParm_functionView qyFunc_updateCoin];
    
    if (self.qyParm_onlyShowPack == YES && [self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        [self.qyParm_menuView qyFunc_touchPack];
    } else {
        if(self.qyParm_menuView.qyParm_packButton.selected){
            [self.qyParm_menuView qyFunc_touchPack];
        }
    }
    
    self.hidden = NO;
    self.backgroundColor = [UIColor clearColor];
    self.containerView.top = self.height;
    self.qyParm_oneClickGiveView.hidden = YES;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        
    }];
    
}

- (void)qyFunc_gotoTask {
    [QYCLA_YZEGlobalTool qyFunc_gotoTaskWithRechargeSuccessHandler:^{
        
    }];
}


- (void)qyFunc_hideView {
    [self qyFunc_didBackWithFunctionView:false];
    [self.qyParm_continueView qyFunc_hideContinueView];
    
    
    
    [self.qyParm_functionView endEditing:true];
    [self.qyParm_expressionWallView endEditing:true];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        self.hidden = YES;
        
        if (self.qyParm_hideViewHandler) {
            self.qyParm_hideViewHandler();
        }
        
    }];
    
    [[NSNotificationCenter defaultCenter]removeObserver:self];
    
}


- (void)keyboardShow {
    [self qyFunc_didBackWithFunctionView:false];
}



- (QYCLA_BaseGiftChooseCountView *)qyParm_chooseCountView {
    
    if (!_qyParm_chooseCountView) {
        QYCLA_BaseGiftChooseCountView *qyParm_chooseCountView = [[QYCLA_BaseGiftChooseCountView alloc] initWithFrame:self.bounds];
        qyParm_chooseCountView.delegate = self;
        [self addSubview:qyParm_chooseCountView];
        _qyParm_chooseCountView = qyParm_chooseCountView;
    }
    return _qyParm_chooseCountView;
}

- (NSMutableDictionary *)qyParm_parameter {
    
    if (!_qyParm_parameter) {
        _qyParm_parameter = [NSMutableDictionary dictionary];
    }
    return _qyParm_parameter;
}

-(void)layoutSubviews {
    [super layoutSubviews];
    
}

- (void)setViewFrame {
    CGFloat functionViewH = kScaleWidth(30);
    CGFloat functionViewX = 0;
    CGFloat functionViewY = self.containerView.height - functionViewH - kScaleWidth(5) - kSafeAreaBottomHeight;
    CGFloat functionViewW = self.containerView.width - functionViewX * 2;
    self.qyParm_functionView.frame = CGRectMake(functionViewX, functionViewY, functionViewW, functionViewH);
    
    
    
    
    CGFloat detailViewX = 0;
    CGFloat detailViewH = kScaleWidth(213 + 25);
    CGFloat detailViewY = functionViewY - detailViewH;
    CGFloat detailViewW = self.containerView.width - detailViewX * 2;
    self.qyParm_detailView.frame = CGRectMake(detailViewX, detailViewY, detailViewW, detailViewH);
    
    self.qyParm_packView.frame = self.qyParm_detailView.frame;
    
    
    CGFloat menuViewH = kScaleWidth(34);
    CGFloat menuViewX = 0;
    CGFloat menuViewY = detailViewY - menuViewH;
    CGFloat menuViewW = self.containerView.width - menuViewX * 2;
    self.qyParm_menuView.frame = CGRectMake(menuViewX, menuViewY, menuViewW, menuViewH);
    
    
    CGFloat recieveUserViewX = 0;
    CGFloat recieveUserViewY = 0;
    CGFloat recieveUserViewW = self.width - recieveUserViewX * 2;
    CGFloat recieveUserViewH = RECIEVE_USER_VIEW_HEIGHT;
    self.qyParm_recieveUserView.frame = CGRectMake(recieveUserViewX, recieveUserViewY, recieveUserViewW, recieveUserViewH);
    
    
    CGFloat expressionWallViewH = kScaleWidth(177);
    self.qyParm_expressionWallView.frame = CGRectMake(detailViewW, recieveUserViewH , detailViewW, expressionWallViewH);
    
    self.qyParm_continueView.frame = self.containerView.bounds;
}


- (QYCLA_BaseGiftPackView *)qyParm_packView {
    
    if (!_qyParm_packView) {
        QYCLA_BaseGiftPackView *qyParm_packView = [[QYCLA_BaseGiftPackView alloc] init];
        qyParm_packView.hidden = YES;
        qyParm_packView.delegate = self;
        qyParm_packView.backgroundColor = kRGBColor(0x05001A, 1);
        [self.containerView addSubview:qyParm_packView];
        _qyParm_packView = qyParm_packView;
    }
    return _qyParm_packView;
}

- (QYCLA_OneClickGiveView *)qyParm_oneClickGiveView{
    if (!_qyParm_oneClickGiveView) {
        QYCLA_OneClickGiveView *qyParm_oneClickGiveView = [[QYCLA_OneClickGiveView alloc] initWithFrame:CGRectMake(0, _containerView.frame.size.height, _containerView.frame.size.width, _containerView.frame.size.height)];
        qyParm_oneClickGiveView.hidden = YES;
        [self.containerView addSubview:qyParm_oneClickGiveView];
        _qyParm_oneClickGiveView = qyParm_oneClickGiveView;
    }
    return _qyParm_oneClickGiveView;
}

- (NSMutableArray *)qyParm_giftArray {
    
    if (!_qyParm_giftArray) {
        _qyParm_giftArray = [NSMutableArray array];
    }
    return _qyParm_giftArray;
    
}

- (NSMutableArray *)qyParm_packArray {
    
    if (!_qyParm_packArray) {
        _qyParm_packArray = [NSMutableArray array];
    }
    return _qyParm_packArray;
}

@end



