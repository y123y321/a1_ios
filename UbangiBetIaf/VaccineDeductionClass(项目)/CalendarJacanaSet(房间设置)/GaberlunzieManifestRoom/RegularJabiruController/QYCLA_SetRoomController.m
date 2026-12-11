
#import "QYCLA_SetRoomController.h"
#import "QYCLA_SetRoomTagsView.h"
#import "QYCLA_SetRoomStatusView.h"
#import "QYCLA_SetRoomMicStyleView.h"
#import "QYCLA_SetRoomCodeView.h"
#import "QYCLA_SetRoomNeedCodeView.h"
#import "QYCLA_SetRoomBackgroundView.h"
#import "QYCLA_SetRoomCoverView.h"
#import "QYCLA_SetRoomNameView.h"
#import "QYCLA_SetRoomOffLineView.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "UIViewController+Extension.h"
#import "QYCLA_SetRoomHoneyStatusView.h"
#import "QYCLA_VoiceRoomBaseModel.h"


@interface QYCLA_SetRoomController ()<YZESetRoomNameViewDelegate, YZESetRoomCoverViewDelegate, YZESetRoomBackgroundViewDelegate, YZESetRoomNeedCodeViewDelegate, YZESetRoomCodeViewDelegate, YZESetRoomMicStyleViewDelegate, YZESetRoomStatusViewDelegate, YZESetRoomTagsViewDelegate, YZESetRoomHoneyStatusViewDelegate, YZESetRoomOffLineViewDelegate>

@property (nonatomic, strong) QYCLA_RoomSettingModel *model;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) QYCLA_SetRoomNameView *qyParm_nameView;
@property (nonatomic, weak) QYCLA_SetRoomCoverView *qyParm_coverView;
@property (nonatomic, weak) QYCLA_SetRoomBackgroundView *backgroundView;
@property (nonatomic, weak) QYCLA_SetRoomNeedCodeView *needCodeView;
@property (nonatomic, weak) QYCLA_SetRoomCodeView *qyParm_codeView;

@property (nonatomic, weak) QYCLA_SetRoomMicStyleView *qyParm_micStyleView;
@property (nonatomic, weak) QYCLA_SetRoomStatusView *qyParm_statusView;

@property (nonatomic, weak) QYCLA_SetRoomTagsView *qyParm_tagsView;
@property (nonatomic, weak) QYCLA_SetRoomHoneyStatusView *qyParm_honeyView;

@property (nonatomic, weak) QYCLA_SetRoomOffLineView *qyParm_offLineView;


@end

@implementation QYCLA_SetRoomController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"房间信息";
    [self qyFunc_setNavigationBar];
    
    self.view.backgroundColor = kBackgroundColor;
    self.maxImagesCount = 1;
    self.allowPickingVideo = NO;
    self.allowCrop = YES;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
    
 
}

- (void)qyFunc_setNavigationBar {
    
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_saveRoomSet) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"保存"];
    
}

- (void)qyFunc_saveRoomSet {
    
    [self.view endEditing:true];

    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("room_name")] = self.model.room_name;
    
    parameters[kHMD("room_cover")] = self.model.room_cover;
        
    parameters[kHMD("room_background")] = self.model.room_background;
    
    parameters[@"room_background_image"] = self.model.room_background_image;
    
    parameters[kHMD("room_auth_flg")] = self.model.room_auth_flg;
    
    if ([self.model.room_auth_flg isEqualToString:@"Y"]) {
        parameters[kHMD("room_auth_pass")] = self.model.room_code;
    }
    parameters[kHMD("room_live_model")] = self.model.room_live_model;
        
    parameters[kHMD("room_open_flg")] = self.model.room_open_flg;
        
    parameters[kHMD("room_offline_mode_flg")] = self.model.room_offline_mode_flg;
        
    parameters[kHMD("room_category")] = self.model.room_category;
        
    parameters[kHMD("room_heart_stat_open_flg")] = self.model.room_heart_stat_open_flg;
    
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;
        
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/updateSetting") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_own_room_id = room_id;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];

        if (self.qyParm_donotPop == YES) {
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {
                [self qyFunc_removeViewControllerFromNavigationController:@[self]];
            }];
        } else {
            NSString *message = [responseObject valueForKey:@"m"];
            [Toast showTipsViewWithString:message];
            [self.navigationController popViewControllerAnimated:YES];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
}


- (void)qyFunc_setUpView {
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.bounces = NO;
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    scrollView.backgroundColor = kBackgroundColor;
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    QYCLA_SetRoomNameView *qyParm_nameView = [[QYCLA_SetRoomNameView alloc] init];
    qyParm_nameView.delegate = self;
    [scrollView addSubview:qyParm_nameView];
    self.qyParm_nameView = qyParm_nameView;
    
    QYCLA_SetRoomCoverView *qyParm_coverView = [[QYCLA_SetRoomCoverView alloc] init];
    qyParm_coverView.delegate = self;
    [scrollView addSubview:qyParm_coverView];
    self.qyParm_coverView = qyParm_coverView;
    
    QYCLA_SetRoomTagsView *qyParm_tagsView = [[QYCLA_SetRoomTagsView alloc] init];
    qyParm_tagsView.delegate = self;
    [scrollView addSubview:qyParm_tagsView];
    self.qyParm_tagsView = qyParm_tagsView;
    
    QYCLA_SetRoomBackgroundView *backgroundView = [[QYCLA_SetRoomBackgroundView alloc] init];
    backgroundView.delegate = self;
    [scrollView addSubview:backgroundView];
    self.backgroundView = backgroundView;
    
    QYCLA_SetRoomNeedCodeView *needCodeView = [[QYCLA_SetRoomNeedCodeView alloc] init];
    needCodeView.delegate = self;
    [scrollView addSubview:needCodeView];
    self.needCodeView = needCodeView;
    
    QYCLA_SetRoomCodeView *qyParm_codeView = [[QYCLA_SetRoomCodeView alloc] init];
    qyParm_codeView.hidden = YES;
    qyParm_codeView.delegate = self;
    [scrollView addSubview:qyParm_codeView];
    self.qyParm_codeView = qyParm_codeView;
    
    //上麦模式
    QYCLA_SetRoomMicStyleView *qyParm_micStyleView = [[QYCLA_SetRoomMicStyleView alloc] init];
    qyParm_micStyleView.hidden = YES;
    qyParm_micStyleView.delegate = self;
    [scrollView addSubview:qyParm_micStyleView];
    self.qyParm_micStyleView = qyParm_micStyleView;
    
    //房间状态的View
    QYCLA_SetRoomStatusView *qyParm_statusView = [[QYCLA_SetRoomStatusView alloc] init];
    qyParm_statusView.hidden = YES;
    qyParm_statusView.delegate = self;
    [scrollView addSubview:qyParm_statusView];
    self.qyParm_statusView = qyParm_statusView;
    
    //离线的View
    QYCLA_SetRoomOffLineView *qyParm_offlineView = [[QYCLA_SetRoomOffLineView alloc] init];
    qyParm_offlineView.hidden = YES;
    qyParm_offlineView.delegate = self;
    [scrollView addSubview:qyParm_offlineView];
    self.qyParm_offLineView = qyParm_offlineView;
    
    //甜心值的View
    QYCLA_SetRoomHoneyStatusView *qyParm_honeyView = [[QYCLA_SetRoomHoneyStatusView alloc] init];
    qyParm_honeyView.hidden = YES;
    qyParm_honeyView.delegate = self;
    [scrollView addSubview:qyParm_honeyView];
    self.qyParm_honeyView = qyParm_honeyView;
 
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    if (self.qyParm_baseModel.room_id.isNotBlank) {
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;
    }
    parameters[kHMD("room_background")] = @"Y";


    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCORoomSettingInfo pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        QYCLA_RoomSettingModel *model = [QYCLA_RoomSettingModel qyFunc_modelWithJson:data];
        model.room_origin_background = model.room_background;
        model.room_origin_category = model.room_category;
        model.isRequest = YES;
        
        self.model = model;
        
        [self.qyParm_nameView qyFunc_setViewDataWithModel:model];
        
        [self.qyParm_coverView qyFunc_setViewDataWithModel:model];
        
         [self.qyParm_tagsView qyFunc_setViewDataWithModel:model];
        
        [self.backgroundView qyFunc_setViewDataWithModel:model];
        
        [self.needCodeView qyFunc_setViewDataWithModel:model];
        
        [self.qyParm_statusView qyFunc_setViewDataWithModel:model];
        [self.qyParm_offLineView qyFunc_setViewDataWithModel:model];
        
        [self.qyParm_honeyView qyFunc_setViewDataWithModel:model];
        
        [self.qyParm_codeView qyFunc_setViewDataWithModel:model];
        
        [self.qyParm_micStyleView qyFunc_setViewDataWithModel:model];
        
        self.qyParm_statusView.hidden = model.roleType == YZEUserRoleNormal;
        self.qyParm_offLineView.hidden = model.roleType == YZEUserRoleNormal;
        
        if ([model.room_auth_flg isEqualToString:@"Y"]) {
            self.qyParm_codeView.hidden = NO;
        } else {
            self.qyParm_codeView.hidden = YES;
        }
        
        if ([model.room_category isEqualToString:qyParm_MCORoomTagBattle] || [model.room_category isEqualToString:qyParm_MCORoomTagFriend]) {
            self.qyParm_micStyleView.hidden = YES;
            self.qyParm_honeyView.hidden = YES;

        }
        else if ([model.room_category isEqualToString:qyParm_MCORoomTagPatted] || [model.room_category isEqualToString:qyParm_MCORoomTagBiding]){
            self.qyParm_micStyleView.hidden = YES;
        }
        else {
            if ([model.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
                self.qyParm_micStyleView.hidden = YES;
            } else {
                self.qyParm_micStyleView.hidden = NO;
            }
            self.qyParm_honeyView.hidden = model.roleType == YZEUserRoleNormal;
        }
        
        [self.view setNeedsLayout];
        [self.view layoutIfNeeded];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

- (void)qyFunc_roomNameWithName:(NSString *)name {
    self.model.room_name = name;
}
- (void)qyFunc_roomCoverWithCover:(NSString *)cover {
    self.model.room_cover = cover;
}
- (void)qyFunc_rooBackgroundWithBackgroundIndex:(NSString *)bg_id {
    self.model.room_background = bg_id;
}
- (void)qyFunc_rooBackgroundWithAddBackgroundUrl:(NSString *)bgurl{
    self.model.room_background_image = bgurl;
}
- (void)qyFunc_roomNeedCodeWithStatus:(NSString *)status {
    self.model.room_auth_flg = status;
    self.qyParm_codeView.hidden = ![status isEqualToString:@"Y"];
    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];
}
- (void)qyFunc_roomCodeWithCode:(NSString *)code {
    self.model.room_code = code;
}
- (void)qyFunc_roomMicStyleWithStyle:(NSString *)style {
    self.model.room_live_model = style;
}
- (void)qyFunc_roomOpenStatusWithStatus:(NSString *)status {
    self.model.room_open_flg = status;
}
- (void)qyFunc_roomOffLineWithStatus:(NSString *)status {
    self.model.room_offline_mode_flg = status;
}

- (void)qyFunc_roomSelectTypeWithType:(NSString *)type {
    self.model.room_category = type;
    
    
    if ([type isEqualToString:qyParm_MCORoomTagBattle] || [type isEqualToString:qyParm_MCORoomTagFriend]) {
        self.qyParm_micStyleView.hidden = YES;
        self.qyParm_honeyView.hidden = YES;
    }
    else if ([type isEqualToString:qyParm_MCORoomTagPatted]){
        self.qyParm_micStyleView.hidden = YES;
    }
    else if ([type isEqualToString:qyParm_MCORoomTagBiding]){
        self.qyParm_micStyleView.hidden = YES;
    }
    
    else {
        if ([type isEqualToString:qyParm_MCORoomTagRadio]) {
            self.qyParm_micStyleView.hidden = YES;
        } else {
            self.qyParm_micStyleView.hidden = NO;
        }
            self.qyParm_honeyView.hidden = NO;
    }
    
    if ([type isEqualToString:self.model.room_origin_category]) {
        self.model.room_background = self.model.room_origin_background;
    } else {
        if ([self.model.room_origin_background integerValue] <= 3) {
            self.model.room_background = self.model.room_origin_background;
        } else {
            self.model.room_background = @"1";
        }
    }
    
    [self.backgroundView qyFunc_setViewDataWithModel:self.model];
    
    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];
}
//一键锁麦的功能
-(void)qyFunc_roomLockMicWithStatus:(NSString *)status{
    
}
- (void)qyFunc_roomHoneyStatusWithStatus:(NSString *)status {
    self.model.room_heart_stat_open_flg = status;
}

- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    
    CGRect fra = self.view.bounds;
    fra.origin.y += kScaleWidth(8) + kNavigationBarHeight;
    self.scrollView.frame = fra;

    CGFloat nameViewX = kMargin16;
    CGFloat nameViewY = 0;
    CGFloat nameViewW = self.scrollView.width - kScaleWidth(32);
    CGFloat nameViewH = kScaleWidth(46);
    self.qyParm_nameView.frame = CGRectMake(nameViewX, nameViewY, nameViewW, nameViewH);
    
    CGFloat coverViewX = nameViewX;
    CGFloat coverViewY = self.qyParm_nameView.bottom + 0.5;
    CGFloat coverViewW = nameViewW;
    CGFloat coverViewH = kScaleWidth(111);
    self.qyParm_coverView.frame = CGRectMake(coverViewX, coverViewY, coverViewW, coverViewH);
    
    [self.qyParm_nameView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight cornerRadius:kScaleWidth(12)];
    [self.qyParm_coverView qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft|UIRectCornerBottomRight cornerRadius:kScaleWidth(12)];

    CGFloat tagsViewX = nameViewX;
    CGFloat tagsViewY = self.qyParm_coverView.bottom + kScaleWidth(6);
    CGFloat tagsViewW = nameViewW;
    CGFloat tagsViewH = kScaleWidth(48);
    self.qyParm_tagsView.frame = CGRectMake(tagsViewX, tagsViewY, tagsViewW, tagsViewH);
    
    CGFloat backgroundViewX = nameViewX;
    CGFloat backgroundViewY = self.qyParm_tagsView.bottom + 0.5;
    CGFloat backgroundViewW = nameViewW;
    CGFloat backgroundViewH = kScaleWidth(162);
    self.backgroundView.frame = CGRectMake(backgroundViewX, backgroundViewY, backgroundViewW, backgroundViewH);
    
    
    [self.qyParm_tagsView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight cornerRadius:kScaleWidth(12)];
    [self.backgroundView qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft|UIRectCornerBottomRight cornerRadius:kScaleWidth(12)];

    
    CGFloat needCodeViewX = nameViewX;
    CGFloat needCodeViewY = self.backgroundView.bottom + kScaleWidth(6);
    CGFloat needCodeViewW = nameViewW;
    CGFloat needCodeViewH = kScaleWidth(46);
    self.needCodeView.frame = CGRectMake(needCodeViewX, needCodeViewY, needCodeViewW, needCodeViewH);
    
    CGFloat templeHeight = self.needCodeView.bottom;

    

    if ([self.model.room_auth_flg isEqualToString:@"Y"]) {

        CGFloat codeViewX = nameViewX;
        CGFloat codeViewY = templeHeight + 0.5;
        CGFloat codeViewW = nameViewW;
        CGFloat codeViewH = kScaleWidth(46);
        self.qyParm_codeView.frame = CGRectMake(codeViewX, codeViewY, codeViewW, codeViewH);
        
        templeHeight = self.qyParm_codeView.bottom;
        
        
        [self.needCodeView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight cornerRadius:kScaleWidth(12)];
        [self.qyParm_codeView qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft|UIRectCornerBottomRight cornerRadius:kScaleWidth(12)];

    } else {
        [self.needCodeView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];

        self.qyParm_codeView.frame = CGRectZero;
        
    }
    
    
    UIView *topView;
    UIView *fotView;


    if ([self.model.room_category isEqualToString:qyParm_MCORoomTagFriend] || [self.model.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
        
        self.qyParm_micStyleView.frame = CGRectZero;
        
        templeHeight += (kScaleWidth(6) - 0.5);
        
    }
    else if ([self.model.room_category isEqualToString:qyParm_MCORoomTagPatted] ){
        self.qyParm_micStyleView.frame = CGRectZero;
        templeHeight += (kScaleWidth(6) - 0.5);
    }
    else if ([self.model.room_category isEqualToString:qyParm_MCORoomTagBiding] ){
        self.qyParm_micStyleView.frame = CGRectZero;
        templeHeight += (kScaleWidth(6) - 0.5);
    }
    else {
       
        if ([self.model.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
            self.qyParm_micStyleView.frame = CGRectZero;
            
            templeHeight += (kScaleWidth(6) - 0.5);
        } else {
            CGFloat micStyleViewX = nameViewX;
            CGFloat micStyleViewY = templeHeight + kScaleWidth(6);
            CGFloat micStyleViewW = nameViewW;
            CGFloat micStyleViewH = kScaleWidth(46);
            self.qyParm_micStyleView.frame = CGRectMake(micStyleViewX, micStyleViewY, micStyleViewW, micStyleViewH);
            
            topView = self.qyParm_micStyleView;
            
            templeHeight = self.qyParm_micStyleView.bottom;
        }
    }

    if (self.model.roleType != YZEUserRoleNormal) {
        CGFloat statusViewX = nameViewX;
        CGFloat statusViewY = templeHeight + 0.5;
        CGFloat statusViewW = nameViewW;
        CGFloat statusViewH = kScaleWidth(46);
        self.qyParm_statusView.frame = CGRectMake(statusViewX, statusViewY, statusViewW, statusViewH);
        templeHeight = self.qyParm_statusView.bottom;
        if (topView == nil) {
            topView = self.qyParm_statusView;
        }
    } else {
        self.qyParm_statusView.frame = CGRectZero;
    }
    
    if (self.model.roleType != YZEUserRoleNormal) {
        CGFloat statusViewX = nameViewX;
        CGFloat statusViewY = templeHeight + 0.5;
        CGFloat statusViewW = nameViewW;
        CGFloat statusViewH = kScaleWidth(46);
        self.qyParm_offLineView.frame = CGRectMake(statusViewX, statusViewY, statusViewW, statusViewH);
        templeHeight = self.qyParm_offLineView.bottom;
        fotView = self.qyParm_offLineView;
    } else {
        self.qyParm_offLineView.frame = CGRectZero;
    }

    
    
    if ([self.model.room_category isEqualToString:qyParm_MCORoomTagFriend] || [self.model.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
        self.qyParm_honeyView.hidden = true;
        self.qyParm_honeyView.frame = CGRectZero;
    } else {
        if (self.qyParm_baseModel.roleType != YZEUserRoleNormal) {
            CGFloat honeyViewX = nameViewX;
            CGFloat honeyViewY = templeHeight + 0.5;
            CGFloat honeyViewW = nameViewW;
            CGFloat honeyViewH = kScaleWidth(46);
            self.qyParm_honeyView.frame = CGRectMake(honeyViewX, honeyViewY, honeyViewW, honeyViewH);
            
            templeHeight = self.qyParm_honeyView.bottom;
            self.qyParm_honeyView.hidden = false;
            
            fotView = self.qyParm_honeyView;
        } else {
            self.qyParm_honeyView.hidden = true;
            self.qyParm_honeyView.frame = CGRectZero;
        }
    }
    self.qyParm_offLineView.layer.mask = nil;
    self.qyParm_statusView.layer.mask = nil;

    [topView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight cornerRadius:kScaleWidth(12)];
    [fotView qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft|UIRectCornerBottomRight cornerRadius:kScaleWidth(12)];

    
    
    
  
}



@end
