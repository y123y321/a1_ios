
#import "QYCLA_XZMineVC.h"

#import "LEEAlert.h"
#import "UILabel+YBAttributeTextTapAction.h"
#import "QYCLA_WLogUpTool.h"

#import "SDCycleScrollView.h"
#import "UIViewController+Extension.h"


#import "THLabel.h"
#import "qyta-Swift.h"

#import "QYCLA_XZMineView.h"
#import "QYCLA_XZMainFansListVC.h"
#import "QYCLA_MineEditDataController.h"
#import "QYCLA_HNMyZoneBaseController.h"
#import "QYCLA_MyCoinController.h"
#import "QYCLA_MyEarningVC.h"
#import "QYCLA_MyCollectionRoomController.h"
#import "QYCLA_HomePageBaseController.h"
#import "QYCLA_HS_DecorationMallController.h"
#import "QYCLA_XZOrderListBaseVC.h"
#import "QYCLA_TaskMainVC.h"
#import "QYCLA_RichLevelController.h"
#import "QYCLA_CharmLevelController.h"
#import "QYCLA_CommonProblemController.h"
#import "QYCLA_MineSettingController.h"
#import "QYCLA_XZSkillsCerCategoryVC.h"
#import "QYCLA_SetRoomController.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_TitleOfNobilityNewMainVC.h"
#import "QYCLA_NewWalletVC.h"
#import "QYCLA_YZEWalletExchangeController.h"
#import "QYCLA_XZLeadSingerMainVC.h"
#import "QYCLA_UserCertificationController.h"
#import "QYCLA_FansMainVC.h"
#import "QYCLA_CreateLiveRoomVC.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_GradientView.h"
#import "QYCLA_MineActivityCenterVC.h"

#import "QYCLA_NewGreatGodVC.h"
#import "QYCLA_MainOrderVC.h"
#import "QYCLA_BaseLevelMainVC.h"
#import "QYCLA_XZSkillManagementVC.h"
#import "WSkillMainVC.h"
#import "WSkillBossListVC.h"
#import "QYCLA_AllSkillVC.h"
#import "QYCLA_MyAllSkillVC.h"
#import "QYCLA_UserLsjVC.h"
#import "QYCLA_GuildNewMainVC.h"
#import "QYCLA_GuildDetailVC.h"
#import "QYCLA_GiftVideoPlayView.h"
#import "QYCLA_NewMyDotViewController.h"
#import "QYCLA_SignInPopView.h"


@interface QYCLA_XZMineVC ()<XZMineViewDelegate,UIScrollViewDelegate,SDCycleScrollViewDelegate>

@property (strong, nonatomic) QYCLA_XZMineView *mineView;

@property(nonatomic, assign) BOOL qyParm_isFirst;

@property(nonatomic, weak) UIScrollView *scrllView;

@end

@implementation QYCLA_XZMineVC

-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [self qyFunc_getData];
}

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("mine");
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_navigationBar.hidden = true;
    [self setupView];
}



- (void)setupView {
   
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.delegate = self;
    scrollView.backgroundColor = [UIColor clearColor];
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:scrollView];
    self.scrllView = scrollView;
    [scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.bottom.offset(-kTabbarHeight);
    }];

    self.mineView = [[QYCLA_XZMineView alloc] init];
    self.mineView.delegate = self;
    [scrollView addSubview:self.mineView];
    
    [self.mineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.offset(0);
        make.width.offset(kWidth);
    }];
    
}


- (void)qyFunc_back {
    
    [self qyFuncMineViewDidTouchEventWithButtonType:YZEMineHeaderSetting];
}


- (void)qyFunc_getData {
    kWeakObj(self);

    if (!self.qyParm_isFirst) {
        NSString* deviceId = [QYCLA_YZEGlobalTool qyFunc_getDeviceUniqueIdentifier];
        [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSelfUserInfo pamameters:@{kHMD("shumei_device_id"):deviceId} qySucHandler:^(id  _Nonnull responseObject) {

            NSDictionary *data = [responseObject valueForKey:@"d"];

            QYCLA_UserModel *qyParm_userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
            [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
            kStrongObj(self);
            [self.mineView qyFunc_updateHeaderView];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
        self.qyParm_isFirst = true;
        return;;
    }
    [QYCLA_CommonRequestManager qyFunc_getSelfUserInfoWithSuccessHandler:^{
        kStrongObj(self);
        [self.mineView qyFunc_updateHeaderView];
    }];
}


- (void)qyFuncMineViewDidTouchEventWithButtonType:(XZMineHeaderButtonType)type {
    
    UIViewController *defaultVC;

    if (type == YZEMineHeaderGuild) {

        QYCLA_GuildNewMainVC *vc = [[QYCLA_GuildNewMainVC alloc] init];
            defaultVC = vc;

        
    }else if (type == YZEMineHeaderLsj) {
        QYCLA_UserLsjVC *vc = [[QYCLA_UserLsjVC alloc] init];
        defaultVC = vc;

    } else if (type == YZEMineHeaderEdit) {
        QYCLA_MineEditDataController *vc = [[QYCLA_MineEditDataController alloc] init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderFollow) {
        
        QYCLA_XZMainFansListVC *qyParm_follow = [[QYCLA_XZMainFansListVC alloc] init];
        qyParm_follow.qyParm_vcType = XZMainFansListVCTypeConcern;
        defaultVC = qyParm_follow;
        
    } else if (type == YZEMineHeaderFans) {
        QYCLA_XZMainFansListVC *qyParm_follow = [[QYCLA_XZMainFansListVC alloc] init];
        qyParm_follow.qyParm_vcType = XZMainFansListVCTypeFans;
        defaultVC = qyParm_follow;
    } else if (type == YZEMineHeaderDynamic) {
        
        QYCLA_HNMyZoneBaseController *qyParm_dynamic = [[QYCLA_HNMyZoneBaseController alloc] init];
        defaultVC = qyParm_dynamic;
        
        
    } else if (type == YZEMineHeaderCoin) {
        
        QYCLA_MyCoinController *myCoin = [[QYCLA_MyCoinController alloc] init];
        defaultVC = myCoin;
        
    } else if (type == YZEMineHeaderEarn) {
        QYCLA_NewMyDotViewController *myEarn = [[QYCLA_NewMyDotViewController alloc] init];
//        QYCLA_MyEarningVC *myEarn = [[QYCLA_MyEarningVC alloc] init];
        defaultVC = myEarn;
        
    } else if (type == YZEMineHeaderCollection) {
        
        QYCLA_MyCollectionRoomController *vc = [[QYCLA_MyCollectionRoomController alloc] init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderUserInfo) {
        QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
        UIImageView *img = [self.view viewWithTag:888];
        homePage.qyParm_headImg = img.image;
        homePage.user_id = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
        defaultVC = homePage;
    }else if (type == YZEMineHeaderOder) {
        QYCLA_MainOrderVC *vc = [[QYCLA_MainOrderVC alloc] init];
        defaultVC = vc;
    }else if (type == YZEMineHeaderDecoration) {
        QYCLA_HS_DecorationMallController *vc = [[QYCLA_HS_DecorationMallController alloc] init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderTask) {
        QYCLA_TaskMainVC *vc = [[QYCLA_TaskMainVC alloc] init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderRich) {
        QYCLA_RichLevelController *vc = [[QYCLA_RichLevelController alloc] init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderCharm) {
        QYCLA_CharmLevelController *vc = [[QYCLA_CharmLevelController alloc] init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderHelp) {
        QYCLA_CommonProblemController *vc = [[QYCLA_CommonProblemController alloc] init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderSetting) {
        QYCLA_MineSettingController *vc = [[QYCLA_MineSettingController alloc] init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderTitleOfNobility){
        QYCLA_TitleOfNobilityNewMainVC *vc = [[QYCLA_TitleOfNobilityNewMainVC alloc]init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderTechnician) {
        QYCLA_YZEWalletExchangeController *vc = [[QYCLA_YZEWalletExchangeController alloc]init];
        defaultVC = vc;
    } else if (type == YZEMineHeaderWalltect) {
            defaultVC = [[QYCLA_MyCoinController alloc]init];
    } else if (type == YZEMineHeaderLeadSinger) {
        defaultVC = [[QYCLA_XZLeadSingerMainVC alloc] init];
    }else if (type == YZEMineHeaderLiveCerCenter){
        QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
        qyParm_web.url = KLocalUserDefault.vipModel.anchor_center_url;
        defaultVC = qyParm_web;

    }else if (type == YZEMineHeaderLiveCer){
        [QYCLA_BuriedPointTool insertPointType:PointHostAuthentication];
        QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
        qyParm_web.url = [[qyParm_YZLiveCerPtotocol qyFunc_returnWebUrl] stringByAppendingString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
        defaultVC = qyParm_web;
    }else if (type == YZEMineHeaderInvite){
        QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
        qyParm_web.url = [[QYCLA_UserDefaults qyFunc_getUserModel].invite_page_url qyFunc_returnWebUrlForKiwi];
        defaultVC = qyParm_web;
    }else if (type == YZEMineHeaderActivityCenter){
        QYCLA_MineActivityCenterVC *vc = [QYCLA_MineActivityCenterVC new];
        defaultVC = vc;
    }else if (type == YZEMineHeaderLevel) {
        QYCLA_BaseLevelMainVC *vc = [[QYCLA_BaseLevelMainVC alloc] init];
        defaultVC = vc;
    }else if (type == YZEMineHeaderSkillLevel){
        WSkillMainVC *vc = [[WSkillMainVC alloc] init];
        defaultVC = vc;
    }else if (type == YZEMineHeaderSkillMgr){
        [QYCLA_BuriedPointTool insertData:kHMD("apply_manage")];
        QYCLA_MyAllSkillVC *vc = [QYCLA_MyAllSkillVC new];
        defaultVC = vc;
    }else if (type == YZEMineHeaderSkillTask){
        WSkillBossListVC *vc2 = [[WSkillBossListVC alloc] init];
        vc2.type = WHomeVCTypeRecommend;
        defaultVC = vc2;
    }else if (type == YZEMineHeaderSkillOrderList){
        QYCLA_MainOrderVC *ordervc = [[QYCLA_MainOrderVC alloc] init];
        ordervc.qyParm_urlString = kHMD("technician/order/getList");

        defaultVC = ordervc;
        [QYCLA_BuriedPointTool insertData:kHMD("apply_order_record")];

    }else if(type == YZEMineHeaderFansTeam){
        QYCLA_FansMainVC *ordervc = [[QYCLA_FansMainVC alloc] init];
        defaultVC = ordervc;
    }else if(type == YZEMineHeaderOpinion){
        QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
        qyParm_web.url = KLocalUserDefault.vipModel.opinion_collection_url;
        defaultVC = qyParm_web;
    }else if (type == YZEMineHeaderDefualt){
        defaultVC = [[QYCLA_XZSkillsCerCategoryVC alloc] init];

    }else if (type == YZEMineHeaderVerified){
        
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].technician_flg isEqualToString:@"Y"]) {
            defaultVC = [[QYCLA_MyAllSkillVC alloc] init];
            [QYCLA_BuriedPointTool insertData:kHMD("apply_manage")];
        } else {
            [QYCLA_YZEGlobalTool cofigSkillVCModel:nil];
            return;
        }
    }else if (type == YZEMineHeaderPersonal){
        [self qyFunc_room];
        return;

    }else if (type == YZEMineHeaderStartLive){
        if (![[QYCLA_UserDefaults qyFunc_getUserModel].anchor_status isEqualToString:@"Y"]) {
            [self qyFuncMineViewDidTouchEventWithButtonType:YZEMineHeaderLiveCer];
        }
        return;

    }else if (type == YZEMineHeaderGiftWall){
        QYCLA_UserModel *model = [QYCLA_UserDefaults qyFunc_getUserModel];
        GiftWallMainVC *vc = [[GiftWallMainVC alloc] init];
        GiftWallUserModel *userModel = [[GiftWallUserModel alloc] init];
        userModel.userName = model.user_nickname;
        userModel.avatar = model.user_avatar;
        userModel.userID = model.user_id;
        userModel.giftListNum = model.gift_list_num;
        userModel.totalNumber = model.total_user_gift_get_number;

        vc.userModel = userModel;
        defaultVC = vc;
    }
    
    [self.navigationController pushViewController:defaultVC animated:YES];
}



- (void)showCertifiction_flg {
    NSDictionary *dic = [QYCLA_UserDefaults qyFunc_getUserModel].open_live_room_rule;
    
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(290), 120)];
    UIButton *but = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:dic[kHMD("btn_text")]];

    but.backgroundColor = kThemeColor;
    but.layer.cornerRadius = 20;
    
    UIButton *qyParm_protocolBtn = [[UIButton alloc] init];
    [qyParm_protocolBtn setImage:[UIImage imageNamed:kHMD("ios_normol_cer")] forState:(UIControlStateNormal)];

    [qyParm_protocolBtn setImage:[UIImage imageNamed:kHMD("ios_seleted_cer")] forState:(UIControlStateSelected)];


    
    NSString *tit1 = dic[kHMD("checkbox_text")];

    NSString *tit12 = [NSString stringWithFormat:@"《%@开播协议》",kPRODUCTNAME];
    NSMutableAttributedString *baseString = [[NSMutableAttributedString alloc] initWithString:kstrForMat(@"  ",tit1)];

    baseString.yy_font = kGlobelRegularFont(12);
    baseString.yy_color = kTitleColor666;

    NSMutableAttributedString *baseString1 = [[NSMutableAttributedString alloc] initWithString:tit12];
    baseString1.yy_color = kThemeColor;
    baseString1.yy_font = kGlobelRegularFont(12);
    [baseString appendAttributedString:baseString1];
    [qyParm_protocolBtn setAttributedTitle:baseString forState:UIControlStateNormal];
    [qyParm_protocolBtn.titleLabel setAttributedText:baseString];
    [qyParm_protocolBtn.titleLabel setQyParm_enabledTapEffect:false];
    [qyParm_protocolBtn.titleLabel qyFunc_addAttributeTapActionWithStrings:@[tit12] tapClicked:^(NSString *string, NSRange range, NSInteger index) {
        [LEEAlert closeWithCompletionBlock:nil];
        QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
        NSString *rule_url = [NSString stringWithFormat:@"%@",dic[@"rule_url"]].qyFunc_returnWebUrlForKiwi;
        qyParm_web.url = rule_url;
        [self.navigationController pushViewController:qyParm_web animated:YES];
    }];
    [qyParm_protocolBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *  _Nonnull sender) {
        sender.selected = !sender.selected;
    }];
    qyParm_protocolBtn.selected = true;
    

    [view addSubview:but];
    but.whc_CenterX(0).whc_TopSpace(30).whc_Size(kScaleWidth(100), 40);
    [view addSubview:qyParm_protocolBtn];
    qyParm_protocolBtn.whc_CenterX(0).whc_TopSpaceToView(25, but);
    
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        if (qyParm_protocolBtn.selected) {
            [LEEAlert closeWithCompletionBlock:nil];
            QYCLA_UserCertificationController * vc = [[QYCLA_UserCertificationController alloc] init];
            [self.navigationController pushViewController:vc animated:true];
        }else{
            [Toast showTipsViewWithString:@"请勾选协议"];
        }
    }];
    
    LEEAlert.alert.config
    .LeeAddTitle(^(UILabel * _Nonnull label) {
        label.text = dic[kHMD("title")];

        label.textColor = kTitleColor222;
        label.font = kGlobelMediumFont(16);
    }).LeeAddContent(^(UILabel * _Nonnull label) {
        label.text = dic[@"content"];

        label.textColor = kTitleColor666;
        label.font = kGlobelRegularFont(14);
    }).LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = view;
    }).LeeClickBackgroundClose(true).LeeShow();
    
}

- (void)clickLive {
    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneMyRoom]) {
        return;
    }
    if (![[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"Y"]) {


        [self showCertifiction_flg];

    }else{
        if ([QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
            QYCLA_CreateLiveRoomVC  *vc = [QYCLA_CreateLiveRoomVC new];
            [self.navigationController pushViewController:vc animated:true];
        }
    }
}
- (void)qyFunc_room {
    
    
    [QYCLA_BuriedPointTool insertPointType:PointMineParty];
    if (![[QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id isEqualToString:@"0"]) {
        MJWeakSelf
        [QYCLA_YZEGlobalTool qyFunc_showSheet:@[@"个人直播间",@"派对房间"] blockArray:@[^{[weakSelf clickLive];},^{[weakSelf clickRoom];}]];
    }else{
        [self clickLive];
    }
}
- (void)clickRoom {
        if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneMyRoom]) {
            return;
        }
    if (![[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"Y"]) {

        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:@"实名认证通过后才能开启房间哦~" leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
                QYCLA_UserCertificationController * vc = [[QYCLA_UserCertificationController alloc] init];
                [self.navigationController pushViewController:vc animated:true];
        }];
        return;
    }
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        if (!qyParm_userModel.user_phone.isNotBlank) {
        }else if ([qyParm_userModel.user_own_room_id integerValue] <= 0 || !qyParm_userModel.user_own_room_id.isNotBlank) {
            QYCLA_SetRoomController *setRoom = [[QYCLA_SetRoomController alloc] init];
            setRoom.qyParm_donotPop = YES;
            [self.navigationController pushViewController:setRoom animated:YES];
        } else {
            [Toast showTipsViewWithString:@"进入房间"];
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:qyParm_userModel.user_own_room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel * _Nonnull qyParm_baseModel) {
            }];
            
        }
}

- (void)viewToTop {
    
}
@end
