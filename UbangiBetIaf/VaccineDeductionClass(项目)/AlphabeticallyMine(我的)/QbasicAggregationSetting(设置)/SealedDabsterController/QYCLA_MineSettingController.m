
#import "QYCLA_MineSettingController.h"
#import "QYCLA_CZHFileTool.h"
#import "AppDelegate+Logout.h"

#import "QYCLA_BlackListController.h"
#import "QYCLA_UserCertificationController.h"
#import "QYCLA_UnbindPhoneController.h"
#import "QYCLA_BindPhoneController.h"
#import "QYCLA_AboutUsController.h"
#import <Lottie/Lottie.h>
#import "SWEET_WQWLogoutVC.h"
#import "QYCLA_CloseTeanagerModeController.h"
#import "QYCLA_OpenTeanagerModeController.h"
#import "QYCLA_EditSayHiController.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_MineActivityCenterVC.h"
#import "QYCLA_UpdatePwdVC.h"
#import "QYCLA_APPCollectInfoVC.h"
#import "QYCLA_LoginChangeVC.h"

@interface QYCLA_MineSettingController ()
@property (nonatomic, weak) UIButton *qyParm_logoutButton;
@property (nonatomic, weak) LOTAnimationView *animation;
@end

@implementation QYCLA_MineSettingController



- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"设置";
    self.gk_navBackgroundColor = [UIColor clearColor];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
    
    [self qyFunc_addFooter];
    
    [self qyFunc_addRouter];
    
    [self qyFunc_addObsever];
    
    self.tableView.backgroundColor =kBackgroundColor;
    [self.tableView scrollToTop];
}

- (void)qyFunc_addObsever {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(appWillEnterForeground) name:UIApplicationWillEnterForegroundNotification object:nil];
}


- (void)appWillEnterForeground {
    
    [self qyFunc_setUpItems];
}



- (void)qyFunc_addRouter {
    
    kWeakObj(self);
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOUserBindPhoneSuccessRouter toHandler:^(NSDictionary *routerParameters) {
        
        kStrongObj(self);
 
        [self qyFunc_setUpItems];
        
    }];
    
}


- (void)qyFunc_addFooter {
    
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, self.view.width, kScaleWidth(54 + 30 + 54))];
    [view setBackgroundColor:[UIColor clearColor]];
    
    UIButton *accountButton = [[UIButton alloc] initWithFrame:CGRectMake(0, kScaleWidth(10), self.view.width, kScaleWidth(49))];
    accountButton.backgroundColor = kColor(0xffffff);
    accountButton.titleLabel.font = kGlobelMediumFont(16);
    [accountButton setTitle:@"切换账号" forState:UIControlStateNormal];
    [accountButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    [accountButton addTarget:self action:@selector(changeAccount) forControlEvents:UIControlEventTouchUpInside];
    [view addSubview:accountButton];
    [accountButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.height.offset(kScaleWidth(54));
        make.top.offset(kScaleWidth(10));
    }];
    kCornerViewBorderRadius(accountButton, kScaleWidth(12), 0, [UIColor clearColor]);
    
    
    UIButton *qyParm_logoutButton = [[UIButton alloc] initWithFrame:CGRectMake(0, kScaleWidth(10) + accountButton.whc_maxY, self.view.width, kScaleWidth(49))];
    qyParm_logoutButton.backgroundColor = kColor(0xffffff);
    qyParm_logoutButton.titleLabel.font = kGlobelMediumFont(16);
    [qyParm_logoutButton setTitle:@"退出当前账号" forState:UIControlStateNormal];
    [qyParm_logoutButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    [qyParm_logoutButton addTarget:self action:@selector(qyFunc_logout) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_logoutButton = qyParm_logoutButton;
    [view addSubview:qyParm_logoutButton];
    [qyParm_logoutButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.height.offset(kScaleWidth(54));
        make.top.equalTo(accountButton.mas_bottom).offset(kScaleWidth(10));
    }];
    
    kCornerViewBorderRadius(qyParm_logoutButton, kScaleWidth(12), 0, [UIColor clearColor]);
    
    [self.tableView setTableFooterView:view];
    

}
-(void)changeAccount{
    QYCLA_LoginChangeVC *vc = [QYCLA_LoginChangeVC new];
    [self.navigationController pushViewController:vc animated:true];
}
- (void)qyFunc_setUpItems {
    [super qyFunc_setUpItems];
    kWeakObj(self);

    [self.dataSourceArray removeAllObjects];
    QYCLA_SettingBaseModel *bindcall = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"账号密码"];
    QYCLA_SettingBaseLayout *bindlayout42 = [[QYCLA_SettingBaseLayout alloc] init];
    [bindlayout42 qyFunc_setLayoutWithModel:bindcall];
    bindcall.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhonePwd]) {
            return;
        }
        QYCLA_UpdatePwdVC *vc = [[QYCLA_UpdatePwdVC alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
    };
    


    
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    QYCLA_SettingBaseModel *bind = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"绑定手机"];
    bind.detail = qyParm_userModel.user_phone.isNotBlank ? [qyParm_userModel.user_phone qyFunc_replaceWithString:@"****" range:NSMakeRange(4, 4)] : @"未绑定";
    QYCLA_SettingBaseLayout *bindlayout = [[QYCLA_SettingBaseLayout alloc] init];
    [bindlayout qyFunc_setLayoutWithModel:bind];
    bind.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        if (qyParm_userModel.user_phone.isNotBlank) {
            QYCLA_UnbindPhoneController *unphonePhone = [[QYCLA_UnbindPhoneController alloc] init];
            [self.navigationController pushViewController:unphonePhone animated:YES];
            
        } else {
            QYCLA_BindPhoneController *bindPhone = [[QYCLA_BindPhoneController alloc] init];
            [self.navigationController pushViewController:bindPhone animated:YES];
        }
        
    };
    
    
    QYCLA_SettingBaseModel *auth = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"实名认证"];
    
    if (qyParm_userModel.certificationType == YZEUserCertificationRefuse) {
        auth.detail = @"认证失败";
    } else if (qyParm_userModel.certificationType == YZEUserCertificationSuccess) {
        auth.detail = @"认证成功";
    } else if (qyParm_userModel.certificationType == YZEUserCertificationNotSubmit) {
        auth.detail = @"未认证";
    } else if (qyParm_userModel.certificationType == YZEUserCertificationReviewing) {
        auth.detail = @"认证中";
    }
    QYCLA_SettingBaseLayout *authlayout = [[QYCLA_SettingBaseLayout alloc] init];
    [authlayout qyFunc_setLayoutWithModel:auth];
    
    auth.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self qyFunc_userCertificationWithModel:item layout:authlayout indexPath:indexPath];
    };
    
    
    QYCLA_SettingBaseModel *qyParm_signature = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"打招呼"];
    qyParm_signature.detail = qyParm_userModel.say_hi_content.isNotBlank ? qyParm_userModel.say_hi_content : @"主动打个招呼吧~";
    QYCLA_SettingBaseLayout *qyParm_signatureLayout = [[QYCLA_SettingBaseLayout alloc] init];
    [qyParm_signatureLayout qyFunc_setLayoutWithModel:qyParm_signature];
    
    qyParm_signature.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        
        [self qyFunc_editSignatureWithItem:item indexPath:indexPath qyParm_signatureLayout:qyParm_signatureLayout];
    };

    

    QYCLA_SettingBaseModel *black = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"黑名单"];
    QYCLA_SettingBaseLayout *blacklayout = [[QYCLA_SettingBaseLayout alloc] init];
    [blacklayout qyFunc_setLayoutWithModel:black];
    
    black.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        QYCLA_BlackListController *black = [[QYCLA_BlackListController alloc] init];
        black.user_id = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
        [self.navigationController pushViewController:black animated:YES];
    };
    
    QYCLA_SettingBaseModel *young = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"青少年模式"];
    QYCLA_SettingBaseLayout *younglayout = [[QYCLA_SettingBaseLayout alloc] init];
    [younglayout qyFunc_setLayoutWithModel:young];
    young.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_teenagers_flg isEqualToString:@"N"]) {
            QYCLA_OpenTeanagerModeController *open = [[QYCLA_OpenTeanagerModeController alloc] init];
            [self.navigationController pushViewController:open animated:YES];
        } else {
            QYCLA_CloseTeanagerModeController  *close = [[QYCLA_CloseTeanagerModeController alloc] init];
            [self.navigationController pushViewController:close animated:YES];
        }
    };


    
    
    
    QYCLA_SettingBaseModel *clearMessage = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"清除所有消息"];
    QYCLA_SettingBaseLayout *clearMessagelayout = [[QYCLA_SettingBaseLayout alloc] init];
    [clearMessagelayout qyFunc_setLayoutWithModel:clearMessage];
    
    
    clearMessage.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self qyFunc_removeAllDialog];
    };
    
    
    QYCLA_SettingBaseModel *clearCache = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"清除缓存"];
    QYCLA_SettingBaseLayout *clearCachelayout = [[QYCLA_SettingBaseLayout alloc] init];
    [clearCachelayout qyFunc_setLayoutWithModel:clearCache];
    
    [QYCLA_CZHFileTool qyFunc_getLocalCacheSizeHandler:^(NSString * _Nonnull size) {
        kStrongObj(self);
        clearCache.detail = size;
        
        [clearCachelayout qyFunc_setLayoutWithModel:clearCache];
        
        [self.tableView reloadData];
        
    }];
    
    clearCache.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self qyFunc_clearCacheWithModel:item layout:clearCachelayout indexPath:indexPath];
    };
    
    
    QYCLA_SwitchBaseModel *greet2 = [QYCLA_SwitchBaseModel qyFunc_itemWithTitle:@"主动打招呼" showArrow:NO];
    greet2.isOn = [qyParm_userModel.say_hi_open_flg isEqualToString:@"Y"];
    QYCLA_SwitchBaseLayout *greetlayout2 = [[QYCLA_SwitchBaseLayout alloc] init];
    [greetlayout2 qyFunc_setLayoutWithModel:greet2];
    greet2.swicthHandler = ^(QYCLA_SwitchBaseModel * _Nonnull model, BOOL isOn) {
        kStrongObj(self);
        [self qyFunc_openOrCloseRecieveStrangerGreetWithModel:model layout:greetlayout2 isOn:isOn];
    };
    
    QYCLA_SettingBaseModel *notice = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"消息通知"];
    QYCLA_SettingBaseLayout *noticelayout = [[QYCLA_SettingBaseLayout alloc] init];
    [noticelayout qyFunc_setLayoutWithModel:notice];
    notice.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
            [QYCLA_YZEGlobalTool qyFunc_goToAppSystemSetting];
    };
    
    
    
    QYCLA_SwitchBaseModel *rank = [QYCLA_SwitchBaseModel qyFunc_itemWithTitle:@"榜单展示" showArrow:NO];
    rank.detail = @"关闭后，他人将无法在榜单中查看你的个人信息";
    rank.isOn = [qyParm_userModel.user_rank_show_flg isEqualToString:@"Y"];




    QYCLA_SwitchBaseLayout *ranklayout = [[QYCLA_SwitchBaseLayout alloc] init];
    [ranklayout qyFunc_setLayoutWithModel:rank];
    
    rank.swicthHandler = ^(QYCLA_SwitchBaseModel * _Nonnull model, BOOL isOn) {
        kStrongObj(self);
        
        [self qyFunc_openOrCloseRankWithModel:model layout:ranklayout isOn:isOn];
        
    };
    
    
    QYCLA_SwitchBaseModel *roomShow = [QYCLA_SwitchBaseModel qyFunc_itemWithTitle:@"当前聊天室展示" showArrow:NO];
    roomShow.detail = @"关闭后，他人将无法查看你当前聊天室";
    roomShow.isOn = [qyParm_userModel.user_enter_room_show_flg isEqualToString:@"Y"];




    QYCLA_SwitchBaseLayout *roomShowLayout = [[QYCLA_SwitchBaseLayout alloc] init];
    [roomShowLayout qyFunc_setLayoutWithModel:roomShow];
    
    roomShow.swicthHandler = ^(QYCLA_SwitchBaseModel * _Nonnull model, BOOL isOn) {
        kStrongObj(self);
        
        [self qyFunc_openOrCloseEnterRoomShowWithModel:model layout:roomShowLayout isOn:isOn];
        
    };
    
    
    QYCLA_SwitchBaseModel *admissionShow = [QYCLA_SwitchBaseModel qyFunc_itemWithTitle:@"入场展示" showArrow:NO];
       admissionShow.detail = @"关闭后，他人将无法查看你进入了聊天室";
       admissionShow.isOn = [qyParm_userModel.user_enter_room_info_show_flg isEqualToString:@"Y"];




       QYCLA_SwitchBaseLayout *admissionLayout = [[QYCLA_SwitchBaseLayout alloc] init];
       [admissionLayout qyFunc_setLayoutWithModel:admissionShow];
       
       admissionShow.swicthHandler = ^(QYCLA_SwitchBaseModel * _Nonnull model, BOOL isOn) {
           kStrongObj(self);
           [self qyFunc_openOrCloseAdmissionShowWithModel:model layout:admissionLayout isOn:isOn];
           model.isOn = NO;
       };
    
    
    QYCLA_SwitchBaseModel *homeonShow = [QYCLA_SwitchBaseModel qyFunc_itemWithTitle:@"浏览主页提醒" showArrow:NO];
    homeonShow.detail = @"关闭后，他人将无法知道你浏览了他的主页";
    homeonShow.isOn = [qyParm_userModel.user_scan_profile_notice_flg isEqualToString:@"Y"];
    QYCLA_SwitchBaseLayout *homeonLayout = [[QYCLA_SwitchBaseLayout alloc] init];
    [homeonLayout qyFunc_setLayoutWithModel:homeonShow];
    
    homeonShow.swicthHandler = ^(QYCLA_SwitchBaseModel * _Nonnull model, BOOL isOn) {
        kStrongObj(self);
        [self qyFunc_openOrCloseSeeHomePageWithModel:model layout:homeonLayout isOn:isOn];
        model.isOn = NO;
    };
    
    QYCLA_SwitchBaseModel *personShow = [QYCLA_SwitchBaseModel qyFunc_itemWithTitle:@"是否接收陌生人消息" showArrow:NO];
    personShow.detail = @"关闭后，他人将无法给你发送消息";
    personShow.isOn = [qyParm_userModel.user_get_stranger_msg_flg isEqualToString:@"Y"];
    QYCLA_SwitchBaseLayout *persononLayout = [[QYCLA_SwitchBaseLayout alloc] init];
    [persononLayout qyFunc_setLayoutWithModel:personShow];
    
    personShow.swicthHandler = ^(QYCLA_SwitchBaseModel * _Nonnull model, BOOL isOn) {
        kStrongObj(self);
        [self qyFunc_openOrClosePersonShowWithModel:model layout:persononLayout isOn:isOn];
        model.isOn = NO;
    };
    
    QYCLA_SettingBaseModel *about = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"关于我们"];
    about.descVc = [QYCLA_AboutUsController class];
    QYCLA_SettingBaseLayout *aboutlayout = [[QYCLA_SettingBaseLayout alloc] init];
    [aboutlayout qyFunc_setLayoutWithModel:about];

    QYCLA_SettingBaseModel *version = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"版本更新"];
    QYCLA_SettingBaseLayout *versionlayout = [[QYCLA_SettingBaseLayout alloc] init];
    [versionlayout qyFunc_setLayoutWithModel:version];
    
    QYCLA_SwitchBaseModel *account = [QYCLA_SwitchBaseModel qyFunc_itemWithTitle:@"注销账号"];
    account.detail = @"永久注销，无法恢复，请谨慎操作";
    account.descVc = [SWEET_WQWLogoutVC class];
    QYCLA_SwitchBaseLayout *accountlayout = [[QYCLA_SwitchBaseLayout alloc] init];
    [accountlayout qyFunc_setLayoutWithModel:account];
    
    
    QYCLA_SettingBaseModel *surroundings2 = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"用户协议" showArrow:true];
    QYCLA_SettingBaseLayout *surroundingsLayout2 = [[QYCLA_SettingBaseLayout alloc] init];
    [surroundingsLayout2 qyFunc_setLayoutWithModel:surroundings2];
    surroundings2.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self pushpro:true];
    };
    
    QYCLA_SettingBaseModel *surroundings232 = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"隐私政策" showArrow:true];
    QYCLA_SettingBaseLayout *surroundingsLayout2232 = [[QYCLA_SettingBaseLayout alloc] init];
    [surroundingsLayout2232 qyFunc_setLayoutWithModel:surroundings232];
    surroundings232.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self pushpro:false];
    };

    QYCLA_SettingBaseModel *url1 = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"第三方SDK收集使用说明" showArrow:true];
    QYCLA_SettingBaseLayout *url1layout = [[QYCLA_SettingBaseLayout alloc] init];
    [url1layout qyFunc_setLayoutWithModel:url1];
    url1.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[qyParm_MCOSDKPtotocol qyFunc_returnWebUrl]];
    };
    
    QYCLA_SettingBaseModel *url12 = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"APP收集个人信息清单" showArrow:true];
    QYCLA_SettingBaseLayout *url1layout2 = [[QYCLA_SettingBaseLayout alloc] init];
    [url1layout2 qyFunc_setLayoutWithModel:url12];
    url12.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[qyParm_MCOCollectInfoPtotocol qyFunc_returnWebUrl]];
    };


    
    QYCLA_SectionModel *section01 = [[QYCLA_SectionModel alloc] init];
    section01.items = @[bindlayout,bindlayout42];
    
    QYCLA_SectionModel *section1 = [[QYCLA_SectionModel alloc] init];
    NSMutableArray *arrhihihi = @[ authlayout,noticelayout, ranklayout, roomShowLayout,admissionLayout,homeonLayout,persononLayout].mutableCopy;
    BOOL ishaveorhg = [QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id.isNotBlank && ![[QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id isEqualToString:@"0"];
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].technician_flg isEqualToString:@"Y"] || ishaveorhg) {
        [arrhihihi insertObject:qyParm_signatureLayout atIndex:1];
    }
    
    section1.items = arrhihihi;
    section1.headHeight = kScaleWidth(16);

    
    
    QYCLA_SectionModel *section12 = [[QYCLA_SectionModel alloc] init];
    section12.items = @[surroundingsLayout2,surroundingsLayout2232,url1layout,url1layout2];
    section12.headHeight = kScaleWidth(16);

    
    QYCLA_SectionModel *section2 = [[QYCLA_SectionModel alloc] init];
    section2.headHeight = kScaleWidth(16);
    section2.items = @[blacklayout, younglayout,clearMessagelayout, clearCachelayout,aboutlayout,accountlayout];


    [self.dataSourceArray addObject:section01];
    [self.dataSourceArray addObject:section1];
    [self.dataSourceArray addObject:section2];
    [self.dataSourceArray addObject:section12];

    [self.tableView reloadData];
}

- (void)pushpro:(BOOL)isuser {
    NSString *str = isuser?[qyParm_MCORegistPtotocol qyFunc_returnWebUrl]:[qyParm_MCOPrivacyPtotocol qyFunc_returnWebUrl];
    
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:str];
}


- (void)qyFunc_editSignatureWithItem:(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath qyParm_signatureLayout:(QYCLA_StatusBaseLayout *)qyParm_signatureLayout {
    
    QYCLA_StatusBaseModel *signatureModel = (QYCLA_StatusBaseModel *)item;
    
    QYCLA_EditSayHiController *editSignature = [[QYCLA_EditSayHiController alloc] init];
    [self.navigationController pushViewController:editSignature animated:YES];
    kWeakObj(self);
    editSignature.qyParm_signatureHandler = ^(void) {
        kStrongObj(self);
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];

        signatureModel.detail = qyParm_userModel.say_hi_content = [QYCLA_UserDefaults qyFunc_getUserModel].say_hi_content;
        
        [qyParm_signatureLayout qyFunc_setLayoutWithModel:signatureModel];
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];

    };
}


- (void)qyFunc_userCertificationWithModel:(QYCLA_SettingBaseModel *)model layout:(QYCLA_SettingBaseLayout *)layout indexPath:(NSIndexPath *)indexPath {
    
    QYCLA_UserCertificationController *certification = [[QYCLA_UserCertificationController alloc] init];
    [self.navigationController pushViewController:certification animated:YES];
    kWeakObj(self);
    certification.qyParm_updateHandler = ^{
        kStrongObj(self);
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        if (qyParm_userModel.certificationType == YZEUserCertificationRefuse) {
            model.detail = @"认证失败";
        } else if (qyParm_userModel.certificationType == YZEUserCertificationSuccess) {
            model.detail = @"认证成功";
        } else if (qyParm_userModel.certificationType == YZEUserCertificationNotSubmit) {
            model.detail = @"未认证";
        } else if (qyParm_userModel.certificationType == YZEUserCertificationReviewing) {
            model.detail = @"认证中";
        }
        
        [layout qyFunc_setLayoutWithModel:model];
        
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    };
    
}
- (void)qyFunc_removeAllDialog {
    
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否清除所有消息" leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
        [QYCLA_MGJRouter openURL:qyParm_MCORemoveAllDialogRouter];

    }];

    
}

- (void)qyFunc_clearCacheWithModel:(QYCLA_SettingBaseModel *)model layout:(QYCLA_SettingBaseLayout *)layout indexPath:(NSIndexPath *)indexPath {
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否清理缓存" leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
        [QYCLA_CZHFileTool qyFunc_clearLocalCache];
        model.detail = @"0K";



        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    }];

    
}

- (void)qyFunc_openOrCloseRecieveStrangerGreetWithModel:(QYCLA_SwitchBaseModel *)model layout:(QYCLA_SwitchBaseLayout *)layout isOn:(BOOL)isOn{
    
    NSString *say_hi_open_flg;
    if (isOn == YES) {
        say_hi_open_flg = @"Y";
    } else {
        say_hi_open_flg = @"N";
    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("say_hi_open_flg")] = say_hi_open_flg;
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        
        model.isOn = isOn;
        [layout qyFunc_setLayoutWithModel:model];
        
        [self.tableView reloadData];
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.say_hi_open_flg = parameters[kHMD("say_hi_open_flg")];

        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];

        
    } otherHandler:^{
        model.isOn = YES;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    }];
    
}

- (void)qyFunc_openOrCloseRankWithModel:(QYCLA_SwitchBaseModel *)model layout:(QYCLA_SwitchBaseLayout *)layout isOn:(BOOL)isOn {
    
    NSString *qyParm_user_rank_show_flg;
    if (isOn == YES) {
        qyParm_user_rank_show_flg = @"Y";

    } else {
        qyParm_user_rank_show_flg = @"N";

    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("user_rank_show_flg")] = qyParm_user_rank_show_flg;
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        model.isOn = isOn;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    }otherHandler:^{
        [self.tableView reloadData];
    }];
}


- (void)qyFunc_openOrCloseEnterRoomShowWithModel:(QYCLA_SwitchBaseModel *)model layout:(QYCLA_SwitchBaseLayout *)layout isOn:(BOOL)isOn {
    
    NSString *user_enter_room_show_flg;
    if (isOn == YES) {
        user_enter_room_show_flg = @"Y";




    } else {
        user_enter_room_show_flg = @"N";




    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("user_enter_room_show_flg")] = user_enter_room_show_flg;

    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        
        model.isOn = isOn;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    }];
}

- (void)qyFunc_openOrCloseAdmissionShowWithModel:(QYCLA_SwitchBaseModel *)model layout:(QYCLA_SwitchBaseLayout *)layout isOn:(BOOL)isOn {
    
    NSString *user_enter_room_show_flg;
    if (isOn == YES) {
        user_enter_room_show_flg = @"Y";




    } else {
        user_enter_room_show_flg = @"N";




    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("user_enter_room_info_show_flg")] = user_enter_room_show_flg;

    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        model.isOn = isOn;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    } otherHandler:^{
        model.isOn = YES;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    }];
}

- (void)qyFunc_openOrCloseSeeHomePageWithModel:(QYCLA_SwitchBaseModel *)model layout:(QYCLA_SwitchBaseLayout *)layout isOn:(BOOL)isOn {
    
    NSString *user_enter_room_show_flg;
    if (isOn == YES) {
        user_enter_room_show_flg = @"Y";
    } else {
        user_enter_room_show_flg = @"N";
    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("user_scan_profile_notice_flg")] = user_enter_room_show_flg;
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        model.isOn = isOn;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    } otherHandler:^{
        model.isOn = YES;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    }];
}

- (void)qyFunc_openOrClosePersonShowWithModel:(QYCLA_SwitchBaseModel *)model layout:(QYCLA_SwitchBaseLayout *)layout isOn:(BOOL)isOn {
    
    NSString *user_get_stranger_msg_flg;
    if (isOn == YES) {
        user_get_stranger_msg_flg = @"Y";
    } else {
        user_get_stranger_msg_flg = @"N";
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("user_get_stranger_msg_flg")] = user_get_stranger_msg_flg;
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        model.isOn = isOn;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    } otherHandler:^{
        model.isOn = YES;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    }];
}

- (void)qyFunc_logout {
    kWeakObj(self);
    QYCLA_UserModel *model = [QYCLA_UserDefaults qyFunc_getUserModel];
 
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"记得回来看我哦~" leftTitle:@"取消" rightRititle:@"退出" rightAction:^{
        kStrongObj(self);
        [self qyFunc_sureToLogout];
    }];

    
    
}


- (void)qyFunc_sureToLogout {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_kLogoutAccount pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        
        [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_logoutWithTips:@""];




        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
}



- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
         CGFloat radius = 10.f;
         cell.backgroundColor = UIColor.clearColor;
         CAShapeLayer *normalLayer = [[CAShapeLayer alloc] init];
         CAShapeLayer *selectLayer = [[CAShapeLayer alloc] init];
         CGRect bounds = CGRectInset(cell.bounds, 0, 0);
         NSInteger rowNum = [tableView numberOfRowsInSection:indexPath.section];
         UIBezierPath *bezierPath = nil;
      if (rowNum == 1) {
          bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                             byRoundingCorners:UIRectCornerAllCorners
                                                   cornerRadii:CGSizeMake(radius, radius)];
      } else {
          if (indexPath.row == 0) {
              bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                                 byRoundingCorners:(UIRectCornerTopLeft|UIRectCornerTopRight)
                                                       cornerRadii:CGSizeMake(radius, radius)];
              
          } else if (indexPath.row == rowNum - 1) {
              bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                                 byRoundingCorners:(UIRectCornerBottomLeft|UIRectCornerBottomRight)
                                                       cornerRadii:CGSizeMake(radius, radius)];
          } else {
              bezierPath = [UIBezierPath bezierPathWithRect:bounds];
          }
      }
      normalLayer.path = bezierPath.CGPath;
      selectLayer.path = bezierPath.CGPath;
      
      
      UIView *nomarBgView = [[UIView alloc] initWithFrame:bounds];
      normalLayer.fillColor = [UIColor whiteColor].CGColor;
      [nomarBgView.layer insertSublayer:normalLayer atIndex:0];
    nomarBgView.backgroundColor = kBackgroundColor;
      cell.backgroundView = nomarBgView;
      
}
@end
