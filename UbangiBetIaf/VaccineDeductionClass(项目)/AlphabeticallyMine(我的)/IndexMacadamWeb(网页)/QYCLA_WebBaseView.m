
#import "QYCLA_WebBaseView.h"
#import "QYCLA_MyCoinController.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_TaskMainVC.h"
#import "QYCLA_HNPublishZoneController.h"
#import "QYCLA_HS_MyDecorateController.h"
#import "QYCLA_UserCertificationController.h"

#import "QYCLA_ShareView.h"
#import "QYCLA_ShareBaseModel.h"

#import "QYCLA_FeedbackController.h"
#import "QYCLA_WebBaseController.h"
#import "QYCLA_GuildDetailVC.h"

#import "QYCLA_Loading.h"
#import "WeakScriptMessageDelegate.h"



@interface QYCLA_WebBaseView ()<WKScriptMessageHandler>
@property (nonatomic, weak) QYCLA_ShareView *qyParm_shareView;

@property (nonatomic, weak) UIView *progress;
@property (nonatomic, weak) CALayer *qyParm_progresslayer;
@property (nonatomic, assign) NSInteger roomId; //星空环游

@property (nonatomic, strong) GameModel *gameModel;

@end

@implementation QYCLA_WebBaseView

- (instancetype)init {
    if (self = [super init]) {
        [self qyFunc_setUpView];
        [self qyFunc_setProgress];
        [self qyFunc_removeWebCache];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame roomId:(NSString *)roomId gameModel:(GameModel *)gameModel{
    if (self = [super initWithFrame:frame]){
        self.roomId = roomId.integerValue;
        self.gameModel = gameModel;
        [self qyFunc_setUpView];
    }
    return self;
}
- (void)qyFunc_setUpView {
    
    [self addNotificationCenter];
    
    WeakScriptMessageDelegate *weakScriptMessageDelegate = [[WeakScriptMessageDelegate alloc] initWithDelegate:self];
    // 创建配置对象
    WKWebViewConfiguration *configuration = [[WKWebViewConfiguration alloc] init];
    WKPreferences *preferences = [[WKPreferences alloc] init];
    preferences.javaScriptEnabled = YES;
    configuration.preferences = preferences;
    configuration.allowsInlineMediaPlayback = YES;
    
    WKUserContentController *qyParm_userContentController = [[WKUserContentController alloc] init];
    [qyParm_userContentController addScriptMessageHandler:weakScriptMessageDelegate name:kHMD("defaultAction")];
    [qyParm_userContentController addScriptMessageHandler:weakScriptMessageDelegate name:@"appJumpRechargeFun"];
    [qyParm_userContentController addScriptMessageHandler:weakScriptMessageDelegate name:@"appHiddenFun"];
    [qyParm_userContentController addScriptMessageHandler:weakScriptMessageDelegate name:@"appShowAuthenticationFun"];

    configuration.userContentController = qyParm_userContentController;
    
    WKWebView *webView = [[WKWebView alloc] initWithFrame:CGRectZero configuration:configuration];
    webView.backgroundColor = kColor(0xffffff);
    webView.UIDelegate = self;
    webView.navigationDelegate = self;
    [webView.scrollView qyFunc_contentInsetAdjustmentBehavior];
    self.webView = webView;
    [self addSubview:self.webView];
    
    [self.webView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    if (self.gameModel) {
        if ([self.gameModel.gameType isEqualToString:@"2"]) {
            return;
        }
        
        [self initH5];

        AsyncRunAfter(^{
            UIButton *button = [[UIButton alloc] init];
            [button setImage:[UIImage imageNamed:@"web_close_white"] forState:UIControlStateNormal];
            [button addTarget: self action:@selector(hiddenView) forControlEvents:UIControlEventTouchUpInside];
            [self addSubview:button];
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.offset(kStatusBarHeight );
                make.right.offset(-kScaleWidth(10));
                make.width.height.offset(kScaleWidth(44));
            }];
        }, 1);
    }
}

-(void)initH5{
    
    kWeakSelf
    [self.webView evaluateJavaScript:@"navigator.userAgent"
                   completionHandler:^(id result, NSError *error) {
        __strong typeof(weakSelf) strongSelf = weakSelf;
        NSString *userAgent = result;
        NSString *newUserAgent = [userAgent stringByAppendingString:@"Browser_Type/Android_APP"];
        NSDictionary *dictionary = [NSDictionary dictionaryWithObjectsAndKeys:newUserAgent, @"UserAgent", nil];
        [[NSUserDefaults standardUserDefaults] registerDefaults:dictionary];
        [[NSUserDefaults standardUserDefaults] synchronize];
        [strongSelf.webView setCustomUserAgent:newUserAgent];
    }];

    [self.webView.configuration.preferences setValue:@"TRUE" forKey:@"allowFileAccessFromFileURLs"];
}
- (void)hiddenView{
    if (_qyParm_backUrl) {
        _qyParm_backUrl();
    }
}

- (void)qyFunc_setProgress {
    
    UIView *progress = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 3)];
    progress.backgroundColor = [UIColor clearColor];
    [self addSubview:progress];
    progress.tag = 9999;
    CALayer *qyParm_progresslayer = [CALayer layer];
    qyParm_progresslayer.frame = CGRectMake(0, 0, 0, 3);
    qyParm_progresslayer.backgroundColor = kThemeColor.CGColor;
    [progress.layer addSublayer:qyParm_progresslayer];
    self.qyParm_progresslayer = qyParm_progresslayer;
    

    MJWeakSelf
    [self.webView addObserverBlockForKeyPath:kHMD("estimatedProgress") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {


        
        kLog(@"setProgress---%@---%@", oldVal, newVal);
        
        weakSelf.qyParm_progresslayer.opacity = 1;
        
        if (weakSelf.qyParm_isGoingBack == YES) {
            weakSelf.qyParm_progresslayer.opacity = 0;
        }
        if ([newVal floatValue] > 0.7) {
            [[QYCLA_Loading shareInstance]qyFunc_hideLoading];
        }
        if ([newVal floatValue] < [oldVal floatValue]) {
            return;
        }
        weakSelf.qyParm_progresslayer.frame = CGRectMake(0, 0, weakSelf.bounds.size.width * [newVal floatValue], 3);
        if ([newVal floatValue] == 1) {
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(.4 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                weakSelf.qyParm_progresslayer.opacity = 0;
            });
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                weakSelf.qyParm_progresslayer.frame = CGRectMake(0, 0, 0, 3);
            });
            
            weakSelf.qyParm_isGoingBack = NO;
        }
    }];
    
}

- (void)setUrl:(NSString *)url {
    _url = url;
    if (self.url.length <= 0) {
        return;
    }
    [[QYCLA_Loading shareInstance] qyFunc_showLoading];
    if([url hasSuffix:@"index/lianghao"]){
        NSString *userId = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
        _url = [NSString stringWithFormat:@"%@?userId=%@",url,userId];
    }
    [self ml_setRequest];
}

- (void)ml_setRequest {
    NSMutableURLRequest *qyParm_res = [[NSMutableURLRequest alloc] initWithURL:[[NSURL alloc] initWithString:self.url] ];
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    if (![qyParm_res.URL.path isEqualToString:@"/support-ui/index.html"] && qyParm_userModel.access_token.isNotBlank) {
        [qyParm_res setValue:qyParm_userModel.access_token forHTTPHeaderField:kHMD("access-token")];
        [qyParm_res setValue:qyParm_userModel.access_token forHTTPHeaderField:kHMD("Authorization")];
    }
    
    [self.webView loadRequest:qyParm_res ];
}


- (void)webView:(WKWebView *)webView decidePolicyForNavigationAction:(WKNavigationAction *)navigationAction decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler {
    
    NSString *qyParm_str = navigationAction.request.URL.absoluteString;
    NSURLComponents *safeURL = [NSURLComponents componentsWithURL:navigationAction.request.URL resolvingAgainstBaseURL:NO];
    safeURL.fragment = nil;
    kLog(@"webview---%@", safeURL.string);
    
    if ([qyParm_str containsString:kHMD("?goto_browser=1")]) {
        
        [[UIApplication sharedApplication] openURL:[NSURL URLWithString:qyParm_str] options:@{} completionHandler:^(BOOL success) {
        }];
        decisionHandler(WKNavigationActionPolicyCancel);
        return;
        
    }else if([qyParm_str containsString:kHMD("haveTitle=noTitle")] || [qyParm_str containsString:kHMD("haveTitle=haveStatue")]){

        if ([qyParm_str isEqualToString:self.url]) {
            decisionHandler(WKNavigationActionPolicyAllow);
        }else{
            QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
            qyParm_web.url = qyParm_str;
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_web animated:YES];
            decisionHandler(WKNavigationActionPolicyCancel);
            return;
        }
    }
        
    decisionHandler(WKNavigationActionPolicyAllow);
    
}

- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
  
    [[QYCLA_Loading shareInstance]qyFunc_hideLoading];
    
    if (self.qyParm_didFinishNavigation) {
        self.qyParm_didFinishNavigation(webView, navigation);
    }

    kLog(@"webview---已经加载完毕");
    
}

- (void)webView:(WKWebView *)webView didFailNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    [[QYCLA_Loading shareInstance]qyFunc_hideLoading];

    kLog(@"webview---%@", error);
    
    if (self.qyParm_backUrl) {
        if ([self.gameModel.gameType isEqualToString:@"2"]) {
            self.qyParm_backUrl();
        }
    }
    
}

- (void)webView:(WKWebView *)webView didFailProvisionalNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    kLog(@"webview---%@", error);
    [[QYCLA_Loading shareInstance]qyFunc_hideLoading];
    if (self.qyParm_backUrl) {
        if ([self.gameModel.gameType isEqualToString:@"2"]) {
            self.qyParm_backUrl();
        }
    }
}




- (void)qyFunc_removeWebCache{
        
        NSSet *websiteDataTypes= [NSSet setWithArray:@[
            WKWebsiteDataTypeDiskCache,
            WKWebsiteDataTypeMemoryCache,
            WKWebsiteDataTypeCookies,
        ]];
        NSDate *dateFrom = [NSDate dateWithTimeIntervalSince1970:0];
        [[WKWebsiteDataStore defaultDataStore] removeDataOfTypes:websiteDataTypes modifiedSince:dateFrom completionHandler:^{
        }];
        [[NSURLCache sharedURLCache] removeAllCachedResponses];
        
 
}

- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message{
    NSString *name = message.name;
    NSLog(@"%@", message.body);

    
    if ([name isEqualToString:kHMD("defaultAction")]) {
        NSDictionary *qyParm_dict = [message.body yy_modelToJSONObject];
        kLog(@"%@--%@",qyParm_dict[@"category"],qyParm_dict[@"extra"]);
        if ([qyParm_dict[@"category"] isEqualToString:kHMD("room")]) {

            NSString *roomId = [NSString stringWithFormat:@"%@",qyParm_dict[kHMD("extra")]];
            if (roomId.isNotBlank) {
                [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:[QYCLA_UserDefaults qyFunc_getUserModel].user_id room_id:roomId room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {
                }];
            }
        } else if ([qyParm_dict[@"category"] isEqualToString:kHMD("recharge")]) {

            QYCLA_MyCoinController *vc = [[QYCLA_MyCoinController alloc] init];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
        } else if ([qyParm_dict[@"category"] isEqualToString:kHMD("todaySignIn")]) {

            QYCLA_TaskMainVC *vc = [[QYCLA_TaskMainVC alloc] init];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
        } else if ([qyParm_dict[@"category"] isEqualToString:kHMD("download")]) {

            NSString *qyParm_appId = qyParm_dict[kHMD("extra")];
            NSURL *url = [NSURL URLWithString:kstrForMat(@"itms-apps://itunes.apple.com/app/id", qyParm_appId)];

            if (@available(iOS 10.0, *)){
                [[UIApplication sharedApplication]openURL:url options:@{UIApplicationOpenURLOptionsSourceApplicationKey:@YES} completionHandler:^(BOOL success) {
                    if (success) {
                        kLog(@"10以后可以跳转url");
                    }else{
                        kLog(@"10以后不可以跳转url");
                    }
                }];
            }
        } else if ([qyParm_dict[@"category"] isEqualToString:kHMD("profile")]) {

            NSString *userId = kstrForMat(qyParm_dict[kHMD("extra")], @"");
            if (userId.isNotBlank) {
                [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: userId];
            }
        }else if ([qyParm_dict[@"category"] isEqualToString:kHMD("send_posts")]){

            [self qyFunc_didTouchToPublishNormalwithText:qyParm_dict[kHMD("posts_text")]];

        } else if ([qyParm_dict[@"category"] isEqualToString:kHMD("user_dress")]) {

            QYCLA_HS_MyDecorateController *vc = [[QYCLA_HS_MyDecorateController alloc] init];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
        } else if ([qyParm_dict[@"category"] isEqualToString:kHMD("web_back")] || [qyParm_dict[@"category"] isEqualToString:kHMD("web_back_with_show_title")]) {

            if (_qyParm_backUrl) {
                _qyParm_backUrl();
            }
        }else if([qyParm_dict[@"category"] isEqualToString:@"certification"]){

            QYCLA_UserCertificationController *homePage = [[QYCLA_UserCertificationController alloc] init];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:homePage animated:YES];
        } else if ([qyParm_dict[@"category"] isEqualToString:kHMD("invite_dialog")]) {

            [self showShareView];
        }else if ([qyParm_dict[@"category"] isEqualToString:kHMD("getUserId")]) {
            NSString * jsStr = [NSString stringWithFormat:@"getUserId('%@')",[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
          
            [self.webView evaluateJavaScript:jsStr completionHandler:^(id _Nullable result, NSError * _Nullable error) {
                NSLog(@"result=%@  error=%@",result, error);
            }];
          
        }
        
        else if ([qyParm_dict[@"category"] isEqualToString:kHMD("getIosRoomId")]) {
            if (self.roomId){
                NSString * jsStr = [NSString stringWithFormat:@"getIosRoomId('%ld')",self.roomId];
                //roomId 默认为0;
                [self.webView evaluateJavaScript:jsStr completionHandler:^(id _Nullable result, NSError * _Nullable error) {
                    NSLog(@"self.roomId == result=%@  error=%@",result, error);
                }];
              
            }
        }
        else if ([qyParm_dict[@"category"] isEqualToString:kHMD("getIosToken")]){
            NSString * jsStr = [NSString stringWithFormat:@"getIosToken('%@')",[QYCLA_UserDefaults qyFunc_getUserModel].access_token];

            [self.webView evaluateJavaScript:jsStr completionHandler:^(id _Nullable result, NSError * _Nullable error) {
                NSLog(@"self.getIosToken == result=%@  error=%@",result, error);
            }];
         
        }
        
        else if([qyParm_dict[@"category"] isEqualToString:kHMD("feed_back")]){
            QYCLA_FeedbackController *feedback = [[QYCLA_FeedbackController alloc] init];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:feedback animated:YES];
        } else if([qyParm_dict[@"category"] isEqualToString:kHMD("is_Sub")]) {

            if (_qyParm_backUrl) {
                _qyParm_backUrl();
            }
            [QYCLA_BuriedPointTool insertData:kHMD("apply_answer_questions")];
        } else if ([qyParm_dict[@"category"] isEqualToString:kHMD("to_SelectSkill")]) {

            if (_qyParm_backUrl) {
                _qyParm_backUrl();
            }
            
        } else if ([qyParm_dict[@"category"] isEqualToString:@"guild"]) {

            NSString *qyParm_appId = qyParm_dict[kHMD("extra")];

            QYCLA_GuildDetailVC *vc = [QYCLA_GuildDetailVC new];
            vc.orgID = qyParm_appId;
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
            
        }

    } else if ([name isEqualToString:@"appJumpRechargeFun"]) {
        
        NSDictionary *qyParm_dict = [NSString dictionaryToString:message.body];
        MJWeakSelf
        if (qyParm_dict.allKeys.count == 0) {
            // 跳转充值页面
            [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler: ^{
                [weakSelf callUpdateAmountFun];
            }];
        }else{
            
            NSString *content = [NSString stringWithFormat:@"%@",qyParm_dict[@"content"]];
            NSString *leftText = [NSString stringWithFormat:@"%@",qyParm_dict[@"leftText"]];
            NSString *rightText = [NSString stringWithFormat:@"%@",qyParm_dict[@"rightText"]];
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:content leftTitle:leftText rightRititle:rightText rightAction:^{
                [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler: ^{
                    [weakSelf callUpdateAmountFun];
                }];
            }];
        }
       
    } else if ([name isEqualToString:@"appHiddenFun"]){
        if (_qyParm_backUrl) {
            _qyParm_backUrl();
        }
    } else if ([name isEqualToString:@"appShowAuthenticationFun"]){
        [self showAuthenticationAlert:message.body];
    }
}


- (void)showShareView{
    if (self.qyParm_shareView.qyParm_baseModel) {
        [self.qyParm_shareView qyFunc_showView];
        return;
    }
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/shareInfo") pamameters:@{@"category":kHMD("invite_dialog"),kHMD("info_id"):@"0"} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *model = [responseObject valueForKey:@"d"];

        QYCLA_ShareBaseModel *sharemodel = [QYCLA_ShareBaseModel new];
        sharemodel.title = [model objectForKey:kHMD("share_title")];

        sharemodel.image = [model objectForKey:kHMD("share_icon")];

        sharemodel.content = [model objectForKey:kHMD("share_detail")];

        sharemodel.url = [model objectForKey:kHMD("share_url")];

        self.qyParm_shareView.qyParm_baseModel = sharemodel;
        [self.qyParm_shareView qyFunc_showView];


    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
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


- (QYCLA_ShareView *)qyParm_shareView {
    
    if (!_qyParm_shareView) {
        QYCLA_ShareView *qyParm_shareView = [[QYCLA_ShareView alloc] init];
        qyParm_shareView.frame = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].view.bounds;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].view addSubview:qyParm_shareView];
        _qyParm_shareView = qyParm_shareView;
    }
    return _qyParm_shareView;
}

- (void)dealloc {
    
    if (self.gameModel) {
        kLog(@"%@ WebView销毁",self.gameModel.gameName);
    }else{
        kLog(@" WebView销毁");
    }
    [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
    // 移除观察者
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    WKUserContentController *userCC = self.webView.configuration.userContentController;
    [userCC removeScriptMessageHandlerForName:@"defaultAction"]; // 不移除，怕是会造成webview无法释放
    [userCC removeScriptMessageHandlerForName:@"appJumpRechargeFun"];
    [userCC removeScriptMessageHandlerForName:@"appHiddenFun"];
    [userCC removeScriptMessageHandlerForName:@"appShowAuthenticationFun"];
    [userCC removeAllUserScripts];
    
    [self.webView removeObserverBlocks];
}

#pragma mark --- WKNavigationDelegate ---
/// 通知方法
- (void)addNotificationCenter {
    
       // 监听应用将要进入后台
       [[NSNotificationCenter defaultCenter] addObserver:self
                                                selector:@selector(appWillResignActive)
                                                    name:UIApplicationWillResignActiveNotification
                                                  object:nil];
       
       // 监听应用将要进入前台
       [[NSNotificationCenter defaultCenter] addObserver:self
                                                selector:@selector(appDidBecomeActive)
                                                    name:UIApplicationDidBecomeActiveNotification
                                                  object:nil];
}

#pragma mark --- oc 调用 html ----
// 调用 Vue模版 方法
- (void)callVueMethod {
    NSDictionary *data = @{@"key": @"value"};
    NSError *error;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:data options:0 error:&error];
    NSString *jsonString = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
    
    NSString *js = [NSString stringWithFormat:@"myVueMethod(%@);", jsonString];
    
    [self.webView evaluateJavaScript:js completionHandler:^(id _Nullable result, NSError * _Nullable error) {
    }];
}
/// 刷新金额
- (void)callUpdateAmountFun {
    
    [self.webView evaluateJavaScript:@"htmlUpdateAmountFun();" completionHandler:^(id _Nullable result, NSError * _Nullable error) {
    }];
}
/// 应用将要进入后台时的处理逻辑
- (void)appWillResignActive {
    
    [self.webView evaluateJavaScript:@"appEnterForegroundFun();" completionHandler:^(id _Nullable result, NSError * _Nullable error) {
    }];
}
/// 应用将要进入前台时的处理逻辑
- (void)appDidBecomeActive {
    
    [self.webView evaluateJavaScript:@"appEnterBackgroundFun();" completionHandler:^(id _Nullable result, NSError * _Nullable error) {
    }];
}
/// 显示实名认证弹窗
- (void)showAuthenticationAlert:(nullable NSString *)msg {
    
    NSString *tip = msg ? msg : @"为保障您的资金安全，请完成实名认证";
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:tip leftTitle:@"稍后再去"  rightRititle:@"实名" rightAction:^{
        QYCLA_UserCertificationController * vc2 = [[QYCLA_UserCertificationController alloc] init];
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:vc2 animated:YES];
    }];
}

@end


