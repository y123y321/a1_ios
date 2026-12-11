
#import "QYCLA_MessageBaseController.h"
#import "QYCLA_PrivateChatListBaseCell.h"
#import "QYCLA_PrivateChatListBaseLayout.h"
#import "QYCLA_PrivateChatListBaseModel.h"
#import "QYCLA_MessageBaseTipsView.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import <ImSDK/ImSDK.h>
#import "QYCLA_PrivateChatDetailBaseModel.h"
#import "QYCLA_MessagePrivateChatListController.h"
#import "QYCLA_OpenPushNotificationView.h"
#import "QYCLA_XZMsgHeaderView.h"
#import "SWEET_NewHotChatMainVC.h"
#import "WHC_AutoLayout.h"

@implementation MsgTopRoomModel

@end


@interface QYCLA_MessageBaseController ()
@property (nonatomic, weak) QYCLA_MessagePrivateChatListController *qyParm_listVc;

@property (nonatomic, strong) QYCLA_XZMsgHeaderView *qyParm_headerNew;

@property (nonatomic, weak) QYCLA_MessageBaseTipsView *qyParm_tipsView;

@property(nonatomic, strong) NSArray *qyParm_topRoomArr;
@end

@implementation QYCLA_MessageBaseController

- (UIView *)listView{
    return self.view;
}

- (void)qyFunc_addObserver2 {
    return;
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didEnterBackgroud) name:UIApplicationDidEnterBackgroundNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didBecomeActive) name:UIApplicationDidBecomeActiveNotification object:nil];
}

- (void)qyFunc_didEnterBackgroud {
}

- (void)qyFunc_didBecomeActive {
    if (self.isViewLoaded && self.view.window) {
    }
}

-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    if (self.qyParm_headerNew) {
        [self.qyParm_headerNew qyFunc_reloadData];
    }
   
}



- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.qyParm_tipsView.hidden = [QYCLA_YZEGlobalTool qyFunc_isUserNotificationEnable];
    if ([QYCLA_YZEGlobalTool qyFunc_isUserNotificationEnable] == NO) {
        [self.qyParm_tipsView qyFunc_showView];
        self.qyParm_listVc.view.whc_TopSpaceToView(3, self.qyParm_tipsView);
    }else{
        self.qyParm_listVc.view.whc_TopSpace(3);
    }
    
}
- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
}

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("message");

}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_addObserver];
    [self qyFunc_addObserver2];

    [self qyFunc_needOpenJpush];
    
    [self refreshMsgRoomData];
}

- (void)qyFunc_needOpenJpush {
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [QYCLA_OpenPushNotificationView qyFunc_notificationView];
        
        self.qyParm_tipsView.hidden = [QYCLA_YZEGlobalTool qyFunc_isUserNotificationEnable];
    });
    
    
}

- (void)qyFunc_addObserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(appWillEnterForeground) name:UIApplicationWillEnterForegroundNotification object:nil];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/msg/hot") toHandler:^(NSDictionary *routerParameters) {



        SWEET_NewHotChatMainVC *hotChat = [[SWEET_NewHotChatMainVC alloc] init];
        [self.navigationController pushViewController:hotChat animated:YES];
    
    }];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/msg/hot/gift") toHandler:^(NSDictionary *routerParameters) {


        SWEET_NewHotChatMainVC *hotChat = [[SWEET_NewHotChatMainVC alloc] init];
        hotChat.isGift = true;
        [self.navigationController pushViewController:hotChat animated:YES];
    }];
}

- (void)appWillEnterForeground {
    
    self.qyParm_tipsView.hidden = [QYCLA_YZEGlobalTool qyFunc_isUserNotificationEnable];
    if ([QYCLA_YZEGlobalTool qyFunc_isUserNotificationEnable] == NO) {
        [self.qyParm_tipsView qyFunc_showView];
        self.qyParm_listVc.view.whc_TopSpaceToView(3, self.qyParm_tipsView);
    } else {
        [self.qyParm_tipsView qyFunc_hideView];
        self.qyParm_listVc.view.whc_TopSpace(3);
    }
}


- (void)refreshMsgRoomData {
    return;;
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/getMsgPageRoom") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *arr = [NSArray yy_modelArrayWithClass:[MsgTopRoomModel class] json:[responseObject[@"d"][@"list"] yy_modelToJSONString]];



        BOOL change = false;
        if (weakSelf.qyParm_topRoomArr.count == 0 && arr.count > 0) {
            change = true;
        }
        if (arr.count == 0 && weakSelf.qyParm_topRoomArr.count > 0) {
            change = true;
        }
        
        weakSelf.qyParm_topRoomArr = arr;
        [weakSelf.qyParm_headerNew setQyParm_roomDataArr:arr];
        
        if (change) {
            if (arr.count > 0) {
                weakSelf.qyParm_headerNew.height = HEADER_VIEW_HEIGHT;
            }else{
                weakSelf.qyParm_headerNew.height = kScaleWidth(100);
            }
            weakSelf.qyParm_listVc.tableView.tableHeaderView = weakSelf.qyParm_headerNew;
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];

}

- (void)qyFunc_setUpView {
    
    
    QYCLA_MessagePrivateChatListController *qyParm_listVc = [[QYCLA_MessagePrivateChatListController alloc] init];
    qyParm_listVc.hideStranger = true;
    [self addChildViewController:qyParm_listVc];
    [self.view addSubview:qyParm_listVc.view];
    self.qyParm_listVc = qyParm_listVc;
    
    MJWeakSelf
    [qyParm_listVc setQyParm_refreshBlock:^{
        [weakSelf refreshMsgRoomData];
    }];
    
    [self.qyParm_listVc.view whc_AutoSize:0 top:3 right:0 bottom:kTabbarHeight];
    
    
    QYCLA_XZMsgHeaderView *qyParm_headerView = [[QYCLA_XZMsgHeaderView alloc] init];
    qyParm_headerView.frame = CGRectMake(0, 0, kWidth, kScaleWidth(100));
    qyParm_listVc.tableView.tableHeaderView = qyParm_headerView;
    self.qyParm_headerNew = qyParm_headerView;
    
    qyParm_listVc.tableView.tableFooterView = [UIView new];
    
    kWeakObj(self);
    QYCLA_MessageBaseTipsView *qyParm_tipsView = [[QYCLA_MessageBaseTipsView alloc] init];
    qyParm_tipsView.qyParm_dissBack = ^{
        kStrongObj(self);
        [self.qyParm_tipsView qyFunc_hideView];
        self.qyParm_listVc.view.whc_TopSpace(0);
    };
    [self.view insertSubview:qyParm_tipsView aboveSubview:self.qyParm_headerNew];
    self.qyParm_tipsView = qyParm_tipsView;
    
}


- (void)qyFunc_ignoreAll {
    
    [QYCLA_MGJRouter openURL:qyParm_MCOIgnoreAllDialogRouter];
    
    [self.qyParm_listVc qyFunc_ignoreAll];
}

- (void)viewDidLayoutSubviews{
    [super viewDidLayoutSubviews];
    
    
}



- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


- (void)viewToTop {
    [self.qyParm_listVc.tableView scrollToTop];
}

- (NSArray *)qyParm_topRoomArr{
    if (!_qyParm_topRoomArr) {
        _qyParm_topRoomArr = @[];
    }
    return _qyParm_topRoomArr;;
}
@end

