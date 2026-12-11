
#import "QYCLA_TabBarController.h"
#import "QYCLA_TabMessageVC.h"
#import "QYCLA_NavigationController.h"

#import "QYCLA_WQWHomeVC.h"
#import "QYCLA_WQWLiveMainVC2.h"
#import "QYCLA_WQWPartyRoomMainVC.h"
#import "QYCLA_CYHomeVC.h"

#import "QYCLA_YZEUIKit.h"
#import "QYCLA_DownloadGiftTool.h"
#import "PPBadgeView.h"
#import "QYCLA_OpenPushNotificationView.h"
#import "QYCLA_UpdateView.h"
#import "QYCLA_GifFaceTool.h"
#import "AppDelegate+Jpush.h"
#import "QYCLA_VoiceCardController.h"
#import "QYCLA_TeanagerTipsView.h"
#import "QYCLA_SignInPopView.h"
#import "AppDelegate.h"
#import "QYCLA_RedPacketModel.h"
#import "QYCLA_RedPacketEnterView.h"
#import "QYCLA_XZMineVC.h"
#import "QYCLA_VoiceRoomTool.h"
#import <AudioToolbox/AudioToolbox.h>

#import "QYCLA_RecommendRoomView.h"
#import "LEEAlert.h"
#import <ZegoExpressEngine/ZegoExpressEngine.h>

#import <UIControl+CYLTabBarControllerExtention.h>
#import <Lottie/Lottie.h>
#import "WHC_AutoLayout.h"
#import "QYCLA_LoginController.h"
#import "QYCLA_UserLsjView.h"
#import "QYCLA_SVGPas.h"
#import "HWPanModal.h"
#import "QYCLA_SkillOnePeOrderView.h"
#import "AppDelegate+IMSDK.h"

@interface QYCLA_TabBarController ()<UITabBarControllerDelegate,SVGAPlayerDelegate>

@property (nonatomic, weak) QYCLA_TabMessageVC *messageVc;
@property (nonatomic, assign) NSInteger messageIndex;
@property (nonatomic, weak) QYCLA_RedPacketEnterView *qyParm_redPacketView;


@property (nonatomic, copy) NSString *qyParm_target_room_id;
@property (nonatomic, assign) BOOL qyParm_imSuccess;
@property (nonatomic, assign) BOOL qyParm_zegoSuccess;
@property (nonatomic, assign) BOOL needPush;

@property(nonatomic, strong) SVGAPlayer *player;

@end


@implementation QYCLA_TabBarController


- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player{
    [self.player removeFromSuperview];
}


- (SVGAPlayer *)player{
    if (!_player) {
        SVGAPlayer *plae1 = [SVGAPlayer new];
        plae1.delegate = self;
        plae1.loops = 1;
        _player = plae1;
    }
    return _player;
}


- (void)viewDidLoad {
    [super viewDidLoad];
    
    if (@available(iOS 15.0, *)) {[UITableView appearance].sectionHeaderTopPadding=0;}

    self.messageIndex = 2;
    
    [self qyFunc_getSelfInfo];
    
    [self qyFunc_addObserVser];
    
    [self qyFunc_setJPush];

    
    [self qyFunc_customizeInterface];

    [self qyFunc_getVipInfo];

    [self checkMusic];
    
    //版本更新
    [self qyFunc_checkUpdate];
    //红包雨
    [self qyFunc_checkRedPacket];
    //签到
    [self qyFunc_checkPushRoom];
    
    [self getFilesApiUrl];
}


- (void)checkMusic {
    
    NSArray <QYCLA_AddMusicModel *>*totalListArray = [NSMutableArray arrayWithArray:[QYCLA_UserDefaults qyFunc_getMusicList]];
    if (totalListArray && totalListArray.count > 0) {
        NSFileManager *manager = [NSFileManager defaultManager];
        NSString *path = [NSString stringWithFormat:@"%@/upload/", [NSString qyFunc_getDocumentPath]];
        NSString *uploadDirPath = [NSString qyFunc_getUploadMusicDocumentPath];
        NSString *dicePath = [uploadDirPath substringWithRange:NSMakeRange(0, uploadDirPath.length-1)];
        if (![manager fileExistsAtPath:dicePath]) {
            [manager createDirectoryAtPath:dicePath withIntermediateDirectories:YES attributes:nil error:nil];

            for (QYCLA_AddMusicModel *model in totalListArray) {
                if (model.musicPath.isNotBlank) {
                    NSString *filePath = [path stringByAppendingPathComponent:model.musicPath];
                    NSString *filePath2 = [uploadDirPath stringByAppendingPathComponent:model.musicPath];
                    if ([manager fileExistsAtPath:filePath]) {
                        dispatch_async(dispatch_get_global_queue(0, 0), ^{
                            [manager moveItemAtPath:filePath toPath:filePath2 error:nil];
                        });
                    }
                }
            }
        }
    }
}


- (void)qyFunc_getVipInfo {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/monthSuperUserConfig") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        QYCLA_VipConfigModel *qyParm_configModel = [QYCLA_VipConfigModel qyFunc_modelWithJson:[responseObject objectForKey:@"d"]];
        [KLocalUserDefault qyFunc_storeVipConfigModel:qyParm_configModel];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}




- (UIImage *)imageWithColor:(UIColor *)color {
  CGRect rect = CGRectMake(0.0f, 0.0f, 1.0f, 1.0f);
  UIGraphicsBeginImageContext(rect.size);
  CGContextRef context = UIGraphicsGetCurrentContext();
  CGContextSetFillColorWithColor(context, [color CGColor]);
  CGContextFillRect(context, rect);
  UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
  UIGraphicsEndImageContext();
  return image;
}

- (void)qyFunc_checkSignin {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/task/signinDetail") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *d = [responseObject valueForKey:@"d"];

        NSString *today_is_signin = [d valueForKey:kHMD("today_is_signin")];
        if ([today_is_signin isEqualToString:@"N"]) {

            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                NSUserDefaults *userDefault = [NSUserDefaults standardUserDefaults];
                NSDate *now = [NSDate date];
                NSDate *agoDate = [userDefault objectForKey:kHMD("nowDate")];
                NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
                [dateFormatter setDateFormat:@"yyyy-MM-dd"];
                NSString *ageDateString = [dateFormatter stringFromDate:agoDate];
                NSString *nowDateString = [dateFormatter stringFromDate:now];
                if (![ageDateString isEqualToString:nowDateString]) {
                    [QYCLA_SignInPopView qyFunc_signinPopViewWithDic:[responseObject valueForKey:@"d"]];

                    NSDate *nowDate = [NSDate date];
                    NSUserDefaults *dataUser = [NSUserDefaults standardUserDefaults];
                    [dataUser setObject:nowDate forKey:kHMD("nowDate")];
                    [dataUser synchronize];
                }
           });
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (void)qyFunc_checkBackGift {

    [[RequestManager shareInstance]qyFunc_requestWithPath:@"index/recallReward"  pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *d = [responseObject objectForKey:@"d"];

//        if ([d objectForKey:@"number"]) {
            NSString *name = [d objectForKey:@"name"];
            NSString *icon = [d objectForKey:@"icon"];
            NSString *number = [NSString stringWithFormat:@"%@",[d objectForKey:@"number"]];
            

            UIView *popView = [UIView new];
            popView.frame = CGRectMake(0, 0, kScaleWidth(320), kScaleWidth(400));
            
            
            UIImageView *bg = [UIImageView qyFunc_markImageByName:@"bigr_back_bg"];
            [popView addSubview:bg];
            bg.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_Height(kScaleWidth(378));
            
            
            UIImageView *img1 = [UIImageView new];
            [img1 qyFunc_setImageWithUrl:icon];
            [popView addSubview:img1];
            img1.whc_SizeWH(kScaleWidth(170)).whc_CenterX(0).whc_TopSpace(kScaleWidth(18));

            
            UILabel *lab = [UILabel newLabByColor:kColor(0xE7B60E) font:kGlobelRegularFont(15)];
            lab.text = [NSString stringWithFormat:@"%@*%@",name,number];
            [popView addSubview:lab];
            lab.whc_CenterX(0).whc_TopSpace(kScaleWidth(170));
            
            
            UIImageView *bgt = [UIImageView qyFunc_markImageByName:@"bigr_back_title"];
            [popView addSubview:bgt];
            
            bgt.whc_CenterX(0).whc_TopSpace(225).whc_Size(kScaleWidth(260), kScaleWidth(46));

            UILabel *lab2 = [UILabel newLabByColor:kRGBColor(0xFFFFFF, 0.6) font:kGlobelRegularFont(15)];
            lab2.text = [NSString stringWithFormat:@"%@",@"回归专属礼盒已放入背包快来开启吧!"];
            [popView addSubview:lab2];
            lab2.whc_CenterX(0).whc_TopSpace(kScaleWidth(275));

            

            UIButton *but = [UIButton new];
//            [but setImage:kIMAGEMake(kHMD("recharge_close")) forState:UIControlStateNormal];
            [popView addSubview:but];
            but.whc_CenterX(0).whc_BottomSpace(kScaleWidth(40)).whc_Size(kScaleWidth(240), kScaleWidth(50));
            [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
                [LEEAlert closeWithCompletionBlock:^{
                    [self qyFunc_showTeanagerTips];
                }];
            }];
            [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:popView isClickClose:false];
//        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    
}



- (void)qyFunc_showTeanagerTips {
    kWeakObj(self);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        kStrongObj(self);
        //青少年弹框
        QYCLA_TeanagerTipsView *view = [QYCLA_TeanagerTipsView qyParm_tipsView];
        if (view == nil) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [self qyFunc_checkRecommnd];
                [self qyFunc_checkSignin];
            });
        }else{
            view.qyParm_hideCallBack = ^{
                [self qyFunc_checkSignin];
            };
        }
    });
}

- (void)qyFunc_checkRecommnd {
    
    NSUserDefaults *userDefault = [NSUserDefaults standardUserDefaults];
    
    NSString *key1 = kHMD("today_opened_ids");
    NSString *key2 = kHMD("history_opened_ids");
    if (![userDefault objectForKey:key1]) {
        [userDefault setObject:@"" forKey:key1];

    }
    if (![userDefault objectForKey:key2]) {
        [userDefault setObject:@"" forKey:key2];

    }

    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("app/basic/activityPopup") pamameters:@{key2:[userDefault objectForKey:key2],key1:[userDefault objectForKey:key1]} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject objectForKey:@"d"];

        if ([d objectForKey:kHMD("popup")]) {

            NSDictionary *pop = [d objectForKey:kHMD("popup")];

            if ([pop objectForKey:kHMD("activity_popup_id")]) {

                UIView *popView = [UIView new];
                popView.frame = CGRectMake(0, 0, kScaleWidth(280), kScaleWidth(400));
                
                
                
                
                UIImageView *img1 = [UIImageView new];
                [img1 qyFunc_setImageWithUrl:[pop objectForKey:kHMD("activity_popup_img")]];

                [popView addSubview:img1];
                img1.layer.masksToBounds = true;
                img1.layer.cornerRadius = kScaleWidth(12);
                img1.whc_Size(kScaleWidth(277), kScaleWidth(353)).whc_CenterX(0).whc_TopSpace(0);
                img1.userInteractionEnabled = true;
                [img1 addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
                    [LEEAlert closeWithCompletionBlock:^{
                        
                        if ([pop objectForKey:kHMD("activity_popup_type")]) {

                            NSString *strtype = [NSString stringWithFormat:@"%@",[pop objectForKey:@"activity_popup_type"]];
                            NSString *strtypeprm = [NSString stringWithFormat:@"%@",[pop objectForKey:@"activity_popup_url"]];
                            
                            if ([strtype isEqualToString:kHMD("room")]) {

                                [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:strtypeprm room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel * _Nonnull qyParm_baseModel) {

                                }];
                            }else if ([strtype isEqualToString:kHMD("user")]){

                                [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:strtypeprm];
                            }else{
                                [QYCLA_YZEGlobalTool qyFunc_pushWebVC:strtypeprm];
                            }
                        }
                    }];
                }]];
                UIButton *but = [UIButton new];
                [but setImage:kIMAGEMake(kHMD("recharge_close")) forState:UIControlStateNormal];

                [popView addSubview:but];
                but.whc_CenterX(0).whc_BottomSpace(0).whc_Size(kScaleWidth(24), kScaleWidth(24));
                [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
                    [LEEAlert closeWithCompletionBlock:^{
                    }];
                }];
                [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:popView isClickClose:true];

                
                NSString *strtypeprm23 = [NSString stringWithFormat:@"%@",[pop objectForKey:@"activity_popup_id"]];

                NSDate *now = [NSDate date];
                if ([userDefault objectForKey:kHMD("nowDateRecommnd")]) {
                    NSDate *agoDate = [userDefault objectForKey:kHMD("nowDateRecommnd")];
                    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
                    [dateFormatter setDateFormat:@"yyyy-MM-dd"];
                    NSString *ageDateString = [dateFormatter stringFromDate:agoDate];
                    NSString *nowDateString = [dateFormatter stringFromDate:now];
                    if (![ageDateString isEqualToString:nowDateString]) {
                        [userDefault setObject:now forKey:kHMD("nowDateRecommnd")];
                        [userDefault setObject:@"" forKey:key1];

                    }
                }else{
                    [userDefault setObject:now forKey:kHMD("nowDateRecommnd")];
                    [userDefault setObject:@"" forKey:key1];

                }
                
                NSString *toat = [userDefault objectForKey:key1];
                toat = [NSString stringWithFormat:@"%@,%@",toat,strtypeprm23];
                [userDefault setObject:toat forKey:key1];
                
                NSString *toat2 = [userDefault objectForKey:key2];
                NSArray *arr123 = [toat2 componentsSeparatedByString:@","];

                BOOL needUpd = true;
                for (NSString *str in arr123) {
                    if ([str isEqualToString:strtypeprm23]) {
                        needUpd = false;
                        break;
                    }
                }
                if (needUpd) {
                    toat2 = [NSString stringWithFormat:@"%@,%@",toat2,strtypeprm23];
                    [userDefault setObject:toat2 forKey:key2];
                }
                [userDefault synchronize];
            }
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    
    

    
}


- (void)qyFunc_checkUpdate {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [QYCLA_UpdateView qyFunc_updateView];
    });
}



- (void)qyFunc_setJPush {
    
    
}
- (void)qyFunc_checkPushRoom {
    MJWeakSelf
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].register_flg isEqualToString:@"Y"]) {

        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.register_flg = @"N";

        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        [QYCLA_CommonRequestManager qyFunc_phonographInfoWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
            
            NSString *user = [NSString stringWithFormat:@"%@",[responseObject objectForKey:@"user_id"]];
            if (!user.isNotBlank||[user isEqualToString:@"0"]) {

                [weakSelf pushRoom222];
                return;
            }

            
            QYCLA_UserLsjView *view = [[QYCLA_UserLsjView alloc] initWithSex:[[responseObject objectForKey:kHMD("user_gender")]isEqualToString:kMale]];;

            NSString *st1 = [NSString stringWithFormat:@"%@",[responseObject objectForKey:@"user_number"]];
            NSString *st2 = [NSString stringWithFormat:@"%@",[responseObject objectForKey:@"user_nickname"]];
            NSString *st3 = [NSString stringWithFormat:@"%@",[responseObject objectForKey:@"user_avatar"]];
            NSString *st4 = [NSString stringWithFormat:@"%@",[responseObject objectForKey:@"phonograph_text"]];
            
            NSString *st5 = [NSString stringWithFormat:@"%@",[responseObject objectForKey:@"phonograph_voice_url"]];
            
            view.content = st4;
            [view setUserInfo:st2 :kstrForMat(@"ID：", st1)];

            [view ksetImgUrl:st3];
            [view ksetVoiceUrl:st5];
            [view setClickEnterRoom:^{
                [weakSelf pushRoom222];
            }];
            [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view isClickClose:false];
        }];
    }else{
//        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//            [weakSelf qyFunc_checkBackGift];
//        });
        
        AsyncRunAfter(^{
            UIViewController * vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            if ([vc isKindOfClass:[QYCLA_LoginController class]] ){
                return;
            }
            if ([QYCLA_UserDefaults qyFunc_needHomeGuidance]) {
                [self qyFunc_showTeanagerTips];
            }else{
                
                [self qyFunc_checkRecommnd];

                [self qyFunc_checkSignin];
            }
        }, 2);
    }
}

- (void)pushRoom222 {
    [QYCLA_YZEGlobalTool qyFunc_closeLee];
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/indexTarget") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *d = [responseObject valueForKey:@"d"];

        if ([[d objectForKey:kHMD("target_type")] isEqualToString:kHMD("room")]) {

            NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
            userInfo[@"type"] = kHMD("target");
            userInfo[@"room_id"] = [[d objectForKey:kHMD("target_info")]objectForKey:@"room_id"];

            [QYCLA_MGJRouter openURL:qyParm_MCOTabbarPushRecommndRoom withUserInfo:[userInfo copy] completion:^(id result) {
            }];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

- (void)qyFunc_pushRoom {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:self.qyParm_target_room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel * _Nonnull qyParm_baseModel) {

        }];
        [QYCLA_UserDefaults qyFunc_storeHomeGuidance:false];
    });
}
- (void)qyFunc_addObserVser {
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOTabbarPushRecommndRoom toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *type = [userInfo valueForKey:@"type"];
        if ([type isEqualToString:kHMD("target")]) {
            self.qyParm_target_room_id = [userInfo valueForKey:@"room_id"];

            self.needPush = true;
        }else if ([type isEqualToString:kHMD("zego")]) {
            self.qyParm_zegoSuccess = [[userInfo valueForKey:kHMD("zego")] isEqualToString:@"Y"];

        }else if ([type isEqualToString:kHMD("txim")]){
            self.qyParm_imSuccess = [[userInfo valueForKey:kHMD("txim")] isEqualToString:@"Y"];

        }
        if (self.needPush) {
            if (self.qyParm_zegoSuccess && self.qyParm_imSuccess) {
                [self qyFunc_pushRoom];
                self.needPush = false;
            }
        }
    }];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_unread) name:qyParm_MCOSystemMessageNotification object:nil];
     [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_unread) name:qyParm_MCOSystemAnnounceNotification object:nil];
     [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_unread) name:qyParm_MCOInteractMessageNotification object:nil];
     [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_unread) name:qyParm_MCODynamicMessageNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didReceiveNormalMessage) name:qyParm_MCOPrivateChatSendByOtherSuccessNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redPacketStart:) name:qyParm_MCORedPacketWillStartNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redPacketStart:) name:qyParm_MCORedPacketStartNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redPacketEnd) name:qyParm_MCORedPacketEndNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_navigationPush) name:qyParm_MCONavigationPushNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_navigationPop) name:qyParm_MCONavigationPopNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_chaohaosx:) name:kHMD("qyParm_MCOChaohaoshangx") object:nil];

}

- (void)qyFunc_chaohaosx:(NSNotification *)noti {
    
    NSDictionary *d = noti.object;
    
    [KKPSVG parseUrl:KLocalUserDefault.vipModel.online_svga completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        [[UIApplication sharedApplication].keyWindow addSubview:self.player];
        self.player.frame = CGRectMake(0, kNavigationBarHeight, kWidth, kScaleWidth(100));
        self.player.videoItem = videoItem;
        [self.player startAnimation];
        NSMutableAttributedString *str1 = [[NSMutableAttributedString alloc]initWithString:[d objectForKey:@"text"]];

        str1.yy_color = kColor(0xfff4be) ;
        str1.yy_font = kGlobelMediumFont(24);
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.player setAttributedText:str1 forKey:kHMD("psd_45")];
            [self.player setImageWithURL:[NSURL URLWithString:[d objectForKey:@"user_avatar"]] forKey:kHMD("psd_37")];

        });
    }];
}




- (void)qyParm_loginIm {
    [[QYCLA_YZEUIKit sharedInstance] qyParm_loginIm:^{
    }];
}

- (void)qyFunc_getSelfInfo {
    [self qyFunc_initZego];
    [QYCLA_CommonRequestManager qyFunc_getSelfUserInfoWithSuccessHandler:^{
        
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        QYCLA_UnreadModel *unreadModel = qyParm_userModel.unread;
        
        [self qyParm_loginIm];
        
        [self qyFunc_initZego];
    }];
}

- (void)qyFunc_initZego {
    
    
    QYCLA_UserModel *userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    int zego_app_id = userModel.zego_app_id;
    NSString *zego_app_sign = userModel.zego_new_app_sign;
    NSString *zego_domain = userModel.zego_domain;
    BOOL zego_product = ![userModel.zego_product isEqualToString:@"Y"];
    
    NSString *idddd = @(zego_app_id).stringValue;
    
    if([NSNumber numberWithString:sdkAppid].intValue != zego_app_id){
        [[NSUserDefaults standardUserDefaults] setObject:@(zego_app_id).stringValue forKey:@"sdkAppid"];

        [[NSUserDefaults standardUserDefaults] setObject:zego_app_sign forKey:@"AgoraKey"];
        [[NSUserDefaults standardUserDefaults]synchronize];
        
        [ZegoExpressEngine destroyEngine:^{
            [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_initZego];
        }];
    }

    self.qyParm_zegoSuccess = true;
}





- (void)qyFunc_didReceiveNormalMessage {
    
    
    if (self.selectedIndex != self.messageIndex) {
        [self showRed];
        AudioServicesPlaySystemSound(1007);
        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate);
    
        UIImpactFeedbackGenerator *feedBackGenertor = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium];
        [feedBackGenertor impactOccurred];

    }
    
}

- (void)qyFunc_unread {

    
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    QYCLA_UnreadModel *model = qyParm_userModel.unread;
    
            
    if (model.system_message_unread + model.system_notify_unread + model.dynamic_message_unread) {

        
        if (self.selectedIndex != self.messageIndex) {
            [self showRed];
        }
    }
}


- (void)qyFunc_checkRedPacket {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/randreward/index") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];
        [self qyFunc_redPacketInfoWithData:d];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    [RedPacketFloatManager start:self.view fire:NO];
}

- (void)qyFunc_redPacketStart:(NSNotification *)noti {
    
    NSDictionary *d = noti.object;
    
    [self qyFunc_redPacketInfoWithData:d];
}

- (void)qyFunc_redPacketInfoWithData:(NSDictionary *)data {
    
    QYCLA_RedPacketModel *model = [QYCLA_RedPacketModel qyFunc_modelWithJson:data];
    
    if ([self.qyParm_redPacketView.model.rand_reward_id isEqualToString:model.rand_reward_id]) {
        [self.qyParm_redPacketView qyFunc_setViewDataWithModel:model];
        return;
    }
    
    if (self.qyParm_redPacketView) {
        [self qyFunc_redPacketEnd];
    }
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    
    
    if (model.rand_reward_id.isNotBlank && ![model.rand_reward_id isEqualToString:@"0"]) {




        CGFloat viewW = kScaleWidth(347);
        CGFloat viewH = kScaleWidth(150);
        CGFloat viewX = (self.view.width - viewW) * 0.5;
        CGFloat viewY = self.view.height - viewH - kScaleWidth(12) - kTabbarHeight;
        CGRect viewF = CGRectMake(viewX, viewY, viewW, viewH);
        QYCLA_RedPacketEnterView *qyParm_redPacketView = [[QYCLA_RedPacketEnterView alloc] init];
        qyParm_redPacketView.frame = viewF;
        [self.view insertSubview:qyParm_redPacketView belowSubview:self.tabBar];
        self.qyParm_redPacketView = qyParm_redPacketView;
        
        if ([vc isKindOfClass:[QYCLA_VoiceCardController class]] || [vc isKindOfClass:[QYCLA_TabMessageVC class]] || [vc isKindOfClass:[QYCLA_WQWHomeVC class]]|| [vc isKindOfClass:[QYCLA_WQWLiveMainVC2 class]] || [vc isKindOfClass:[QYCLA_XZMineVC class]]) {
            
            self.qyParm_redPacketView.hidden = NO;
        } else {
            self.qyParm_redPacketView.hidden = YES;
        }
        
        
        [qyParm_redPacketView qyFunc_setViewDataWithModel:model];
        
        qyParm_redPacketView.top = self.view.height;
        [UIView animateWithDuration:0.3 animations:^{
            qyParm_redPacketView.bottom = self.view.height - kScaleWidth(12) - kTabbarHeight;
        }];
        
        
    }
}


- (void)qyFunc_redPacketEnd {
    
    
    if (self.qyParm_redPacketView) {
        [self.qyParm_redPacketView qyFunc_hideView];
        self.qyParm_redPacketView = nil;
    }

}


- (void)qyFunc_navigationPush {
    if ([self.selectedViewController isKindOfClass:[QYCLA_NavigationController class]]) {
        
        
            if (self.qyParm_redPacketView) {
                self.qyParm_redPacketView.hidden = YES;
            }
    }
}

- (void)qyFunc_navigationPop {
    
    if ([self.selectedViewController isKindOfClass:[QYCLA_NavigationController class]]) {
        
        QYCLA_NavigationController *navi = (QYCLA_NavigationController *)self.selectedViewController;
        
        if (navi.viewControllers.count == 1) {
            if (self.qyParm_redPacketView) {
                self.qyParm_redPacketView.hidden = NO;
            }
        }
        
    }
}

- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    [QYCLA_YZEGlobalTool qyFunc_removeWindowView];
    [RedPacketFloatManager stop];
}






- (void)showRed {
    self.messageVc =  (QYCLA_TabMessageVC *)self.viewControllers[self.messageIndex];
     self.messageVc.cyl_badgeCenterOffset = CGPointMake(-kScaleWidth(2), kScaleWidth(4));
     [self.messageVc cyl_showBadge];
}




- (instancetype)init{

    UIEdgeInsets imageInsets = UIEdgeInsetsZero;
    UIOffset titlePositionAdjustment = UIOffsetMake(0, -3.5);
    if (self = [super initWithViewControllers:[self viewControllersForTabBar]
                        tabBarItemsAttributes:[self tabBarItemsAttributesForTabBar]
                                  imageInsets:imageInsets
                      titlePositionAdjustment:titlePositionAdjustment
                                      context:nil
                ]) {
        
        NSMutableDictionary *normalAttrs = [NSMutableDictionary dictionary];
        normalAttrs[NSForegroundColorAttributeName] = kColor(0x9B9B9B);
        normalAttrs[NSFontAttributeName] = kGlobelRegularFont(10);

        NSMutableDictionary *seletedAttrs = [NSMutableDictionary dictionary];
        seletedAttrs[NSForegroundColorAttributeName] = kColor(0x0C0A07);
        seletedAttrs[NSFontAttributeName] = kGlobelSemiboldFont(10);
        
        if (@available(iOS 13, *)) {
            UITabBarItemAppearance *inlineLayoutAppearance = [[UITabBarItemAppearance  alloc] init];
            [inlineLayoutAppearance.normal setTitleTextAttributes:normalAttrs];
            [inlineLayoutAppearance.selected setTitleTextAttributes:seletedAttrs];
            
            UITabBarAppearance *appearance = [self.tabBar.standardAppearance copy];
            appearance.stackedLayoutAppearance = inlineLayoutAppearance;
            appearance.backgroundImage = [UIImage imageWithColor:[UIColor clearColor]];
            appearance.shadowImage = [UIImage imageWithColor:[UIColor clearColor]];
            [appearance configureWithTransparentBackground];
            self.tabBar.standardAppearance = appearance;
        } else {
            self.tabBar.backgroundImage = [UIImage new];
            self.tabBar.shadowImage = [UIImage new];
            UITabBarItem *tabBar = [UITabBarItem appearance];
            [tabBar setTitleTextAttributes:normalAttrs forState:UIControlStateNormal];
            [tabBar setTitleTextAttributes:seletedAttrs forState:UIControlStateSelected];
        }

        self.tabBar.clipsToBounds = NO;
        self.tabBar.layer.shadowColor = [UIColor colorWithRed:217/255.0 green:172/255.0 blue:255/255.0 alpha:0.1].CGColor;
        self.tabBar.layer.shadowOffset = CGSizeMake(0,-1);
        self.tabBar.layer.shadowOpacity = 1;
        self.tabBar.layer.shadowRadius = 3;
        self.delegate = self;
        self.tabBar.backgroundColor = kWhiteColor;
        
    }
    return self;
}

- (NSArray *)tabBarItemsAttributesForTabBar {
    
    NSArray *arr1 = @[@"首页",@"发现",@"消息", @"我的"];
    
    NSArray *arr2 = @[kHMD("tabbar_home"),kHMD("tabbar_live"),kHMD("tabbar_message"), kHMD("tabbar_mine")];

    NSArray *arr3 = @[kHMD("tabbar_home_select"), kHMD("tabbar_live_select"),kHMD("tabbar_message_select"), kHMD("tabbar_mine_select")];
    
    NSMutableArray *arrnow = [NSMutableArray array];
    
    for (int i = 0; i<4; i++) {
        NSDictionary *firstTabBarItemsAttributes = @{
            CYLTabBarItemTitle : arr1[i],
            CYLTabBarItemImage : arr2[i],
            CYLTabBarItemSelectedImage : arr3[i],
        };
        [arrnow addObject:firstTabBarItemsAttributes];
    }
    return arrnow;
}

- (NSArray *)viewControllersForTabBar {
    NSArray *VCArray =@[[[QYCLA_CYHomeVC alloc] init],[[QYCLA_WQWHomeVC alloc] init],[[QYCLA_TabMessageVC alloc] init],[[QYCLA_XZMineVC alloc] init]];
    self.messageVc = VCArray[2];

    NSMutableArray *tabBarVCs = @[].mutableCopy;
    for (UIViewController *vc in VCArray) {
        QYCLA_NavigationController *navigationController = [QYCLA_NavigationController rootVC:vc];
        [tabBarVCs addObject:navigationController];
    }
    return tabBarVCs;
}


- (void)qyFunc_customizeInterface {
    return;
    [self setViewDidLayoutSubViewsBlockInvokeOnce:YES block:^(CYLTabBarController *tabBarController) {
    }];
}



- (BOOL)tabBarController:(UITabBarController *)tabBarController shouldSelectViewController:(UIViewController *)viewController {
    BOOL should = YES;
    UIControl *selectedTabButton = [viewController.tabBarItem cyl_tabButton];
    if (selectedTabButton.selected) {
        should = false;
        @try {
            QYCLA_NavigationController *vc = self.viewControllers[tabBarController.selectedIndex];
            if ([self checkIsDoubleClick:vc]) {
                if ([vc.topViewController respondsToSelector:@selector(viewToTop)]) {
                    [vc.topViewController performSelector:@selector(viewToTop)];
                }
            }
        } @catch (NSException *exception) {
            NSLog(@"🔴类名与方法名：%@（在第%@行），描述：%@", @(__PRETTY_FUNCTION__), @(__LINE__), exception.reason);
        }
    }
    [self updateSelectionStatusIfNeededForTabBarController:tabBarController shouldSelectViewController:viewController shouldSelect:should];
    return should;
}


- (void)tabBarController:(UITabBarController *)tabBarController didSelectViewController:(UIViewController *)viewController {
    self.selectedIndex = tabBarController.selectedIndex;
    kLog(@"--%ld--%ld", self.tabBarController.selectedIndex, self.selectedIndex);
    
    if (self.selectedIndex == self.messageIndex) {
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOTabBarClickMessageVCNotification object:nil];
    }
}

- (void)tabBarController:(UITabBarController *)tabBarController didSelectControl:(UIControl *)control {
    if ([control cyl_isTabButton]) {
        if ([self.selectedViewController cyl_isShowBadge]) {
            [self.selectedViewController cyl_clearBadge];
        }
    }
    
}



- (BOOL)checkIsDoubleClick:(UIViewController *)viewController
{
    static UIViewController *lastViewController = nil;
    static NSTimeInterval lastClickTime = 0;
    if (lastViewController != viewController) {
        lastViewController = viewController;
        lastClickTime = [NSDate timeIntervalSinceReferenceDate];
        return NO;
    }
    NSTimeInterval clickTime = [NSDate timeIntervalSinceReferenceDate];
    if (clickTime - lastClickTime > 0.5 ) {
        lastClickTime = clickTime;
        return NO;
    }
    lastClickTime = clickTime;
    return YES;
}


-(void)leftGameRequest{
    
    NSString *gameId = [[NSUserDefaults standardUserDefaults] objectForKey:@"webViewGameId"];
    if ([NSString isBlankString:gameId]) {
        gameId = @"";
    }
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    [dic setValue:gameId forKey:@"gameId"];
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"games/common/leaveGame" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"webViewGameId"];
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } showLoading:false];
}



- (void)getFilesApiUrl{
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:KFUploadURL pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = responseObject[@"d"][kHMD("config")];
        if (data.count >0) {
            if (![NSString isBlankString:data[@"image_cdn"]]) {
                NSString *api = [NSString stringWithFormat:@"%@/",data[@"image_cdn"]];
                [[NSUserDefaults standardUserDefaults] setObject:api forKey:@"YZEFilesApiUrl"];
                [[NSUserDefaults standardUserDefaults] synchronize];
            }
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}

@end
