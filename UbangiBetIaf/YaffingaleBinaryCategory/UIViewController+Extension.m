
#import "UIViewController+Extension.h"
#import "QYCLA_WithdrawRecordController.h"
#import "QYCLA_MyCoinController.h"
#import "QYCLA_MyShareBaseController.h"
#import "QYCLA_EditAlbumController.h"
#import "QYCLA_AvatarDecorationDetailController.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_XZConfessionDetailVC.h"
#import "QYCLA_XZSeletedSingerVC.h"
#import "QYCLA_CreateLiveRoomVC.h"
#import "QYCLA_HNPublishZoneController.h"
#import "QYCLA_TaskMainVC.h"
#import "QYCLA_HS_MyDecorateController.h"
#import "QYCLA_XZZoneBaseVC.h"
#import "QYCLA_ShareView.h"
#import "QYCLA_ShareBaseModel.h"
#import "QYCLA_EditSayHiController.h"
#import "QYCLA_GuildMemberAddMainVC.h"




@implementation UIViewController (Extension)


- (void)qyFunc_removeViewControllerFromNavigationController:(NSArray <UIViewController *> *)removeViewControllers {
    
    NSArray *totalViewControllers = self.navigationController.viewControllers;
    
    NSMutableArray *temple = [NSMutableArray arrayWithArray:totalViewControllers];
    
    for (UIViewController *vc in totalViewControllers) {
        
        for (UIViewController *removeVc in removeViewControllers) {
            if ([vc isKindOfClass:[removeVc class]]) {
                [temple removeObject:vc];
                
            }
        }
    }
    
    [self.navigationController setViewControllers:temple animated:NO];
    
}

- (void)qyFunc_addViewControllerFromNavigationController:(NSArray <UIViewController *>*)addViewControllers{
    
    NSMutableArray * viewControllers = [self.navigationController.viewControllers mutableCopy];
    [viewControllers addObjectsFromArray:addViewControllers];
    
    [self.navigationController setViewControllers:viewControllers animated:YES];
}
- (void)qyFunc_gotoTargetWithTargetType:(YZEAppTargetType)qyParm_targetType targetUrl:(NSString *)targetUrl targetID:(NSString *)targetID shareFlg:(NSString *)shareFlg webCategory:(YZEWebTargetCategory)webCategory{
    
    if (qyParm_targetType == YZEAppTargetRoom || qyParm_targetType == YZEAppTargetRoomNumber) {
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:targetUrl room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

        }];
    }else if (qyParm_targetType == YZEAppTargetWeb || qyParm_targetType == YZEAppTargetStartAd) {
        if (targetUrl.isNotBlank) {
            QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
            qyParm_web.url = targetUrl;
            qyParm_web.qyParm_infoId = targetID;
            qyParm_web.category = webCategory;
            qyParm_web.qyParm_share_flg = shareFlg;
            [self.navigationController pushViewController:qyParm_web animated:YES];
        }
    } else if (qyParm_targetType == YZEAppTargetRecharge) {
        QYCLA_MyCoinController *coin = [[QYCLA_MyCoinController alloc] init];
        [self.navigationController pushViewController:coin animated:YES];
    } else if (qyParm_targetType == YZEAppTargetWithdrawRecord) {
        QYCLA_WithdrawRecordController *record = [[QYCLA_WithdrawRecordController alloc] init];
        [self.navigationController pushViewController:record animated:YES];
    } else if (qyParm_targetType == YZEAppTargetShare) {
        QYCLA_MyShareBaseController *record = [[QYCLA_MyShareBaseController alloc] init];
        [self.navigationController pushViewController:record animated:YES];
    } else if (qyParm_targetType == YZEAppTargetDownload) {
        
        [[UIApplication sharedApplication] openURL:[NSURL URLWithString:targetUrl]];
        
    } else if (qyParm_targetType == YZEAppTargetReport) {
        
        
    } else if (qyParm_targetType == YZEAppTargetImageCheck) {
        
        QYCLA_EditAlbumController *album = [[QYCLA_EditAlbumController alloc] init];
        [self.navigationController pushViewController:album animated:YES];
        
    } else if (qyParm_targetType == YZEAppTargetAvatarCheck) {
        QYCLA_AvatarDecorationDetailController *avatar = [[QYCLA_AvatarDecorationDetailController alloc] init];
        [self.navigationController pushViewController:avatar animated:YES];
        
    } else if (qyParm_targetType == YZEAppTargetOrganizationInvite) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:targetID];
        
    } else if (qyParm_targetType == YZEAppTargetLove_wall) {
        QYCLA_XZConfessionDetailVC *vc = [[QYCLA_XZConfessionDetailVC alloc] init];
        vc.qyParm_love_wall_id = targetUrl;
        [self.navigationController pushViewController:vc animated:YES];
    } else if (qyParm_targetType == YZEAppTargetMusic_Game) {
         
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/music/leaderDetail") pamameters:@{kHMD("music_question_id"): targetUrl} qySucHandler:^(id  _Nonnull responseObject) {
            NSDictionary *qyParm_dict = [responseObject objectForKey:@"d"];
            QYCLA_XZSeletedSingerVC *vc = [[QYCLA_XZSeletedSingerVC alloc] init];
            vc.qyParm_leadModel = [QYCLA_LeadModel yy_modelWithDictionary:qyParm_dict];
            [self.navigationController pushViewController:vc animated:YES];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        } showLoading:true];
        
    } else if (qyParm_targetType == YZEAppTargetCertification) {
        if ([targetUrl isEqualToString:@"Y"]) {



            QYCLA_CreateLiveRoomVC *vc = [QYCLA_CreateLiveRoomVC new];
            [self.navigationController pushViewController:vc animated:true];
        }else{
            QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
            qyParm_web.url = [[qyParm_YZLiveCerPtotocol qyFunc_returnWebUrl] stringByAppendingString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
            [self.navigationController pushViewController:qyParm_web animated:YES];
        }
    }else if (qyParm_targetType == YZEAppTargetSendPosts){
        [self qyFunc_didTouchToPublishNormalwithText:targetUrl];
    }else if (qyParm_targetType == YZEAppTargetInviteFriend){
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/shareInfo") pamameters:@{@"category":kHMD("invite_dialog"),kHMD("info_id"):@"0"} qySucHandler:^(id  _Nonnull responseObject) {



            NSDictionary *model = [responseObject valueForKey:@"d"];



            QYCLA_ShareBaseModel *sharemodel = [QYCLA_ShareBaseModel new];
            sharemodel.title = [model objectForKey:kHMD("share_title")];

            sharemodel.image = [model objectForKey:kHMD("share_icon")];

            sharemodel.content = [model objectForKey:kHMD("share_detail")];

            sharemodel.url = [model objectForKey:kHMD("share_url")];

            QYCLA_ShareView *qyParm_shareView = [[QYCLA_ShareView alloc] init];
            qyParm_shareView.frame = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].view.bounds;
            [self.view addSubview:qyParm_shareView];
            qyParm_shareView.qyParm_baseModel = sharemodel;
            [qyParm_shareView qyFunc_showView];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        } showLoading:true];
    }else if (qyParm_targetType == YZEAppTargetTodaySignIn){
        QYCLA_TaskMainVC *vc = [[QYCLA_TaskMainVC alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
    }else if (qyParm_targetType == YZEAppTargetUserDress){
        QYCLA_HS_MyDecorateController *my = [[QYCLA_HS_MyDecorateController alloc] init];
        [self.navigationController pushViewController:my animated:YES];
    }else if (qyParm_targetType == YZEAppTargetDynamicSquare){
        QYCLA_XZZoneBaseVC *coin = [[QYCLA_XZZoneBaseVC alloc] init];
        [self.navigationController pushViewController:coin animated:YES];
    }else if (qyParm_targetType == YZEAppTargetTechnicianSayHi){
        QYCLA_EditSayHiController *vc = [QYCLA_EditSayHiController new];
        [self.navigationController pushViewController:vc animated:true];
    }else if (qyParm_targetType == YZEAppTargetGuildMgr){
        QYCLA_GuildMemberAddMainVC *vc = [QYCLA_GuildMemberAddMainVC new];
        [self.navigationController pushViewController:vc animated:true];
    }
}
- (void)qyFunc_didTouchToPublishNormalwithText:(NSString *)text {
    
    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneReleaseNews]) {
        return;
    }
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/checkRule") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        QYCLA_HNPublishZoneController *publish = [[QYCLA_HNPublishZoneController alloc] init];
        publish.qyParm_tags = text;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:publish animated:YES];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
    
    
}



@end
