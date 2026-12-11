//
//  TFWebBaseView.m
//  QYPUCT
//
//  Created by panda on 1/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//
#import "TFWebBaseView.h"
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
#import "QYCLA_YZEUIKit.h"
#import "TFUrlSchemeHandler.h"


@interface TFWebBaseView ()<WKScriptMessageHandler,WKUIDelegate,WKNavigationDelegate>

@property (nonatomic,copy) NSString *roomId;

@end

static CGFloat const qyParm_PROGRESS_HEIGHT = 3.0;

@implementation TFWebBaseView

- (instancetype)initWithFrame:(CGRect)frame roomId:(NSString *)roomId{
    if (self = [super initWithFrame:frame]) {
        self.roomId = roomId;
        [self qyFunc_setUpView];
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(teaGame:) name:@"qyParm_room_forest_start_notify" object:nil];
    }
    return self;
}

-(void)teaGame:(NSNotification *)notification{
    NSDictionary *dic = notification.object;
    [self pushString:dic.yy_modelToJSONString];
}

- (void)qyFunc_setUpView {
    
    
    WeakScriptMessageDelegate *weakScriptMessageDelegate = [[WeakScriptMessageDelegate alloc] initWithDelegate:self];

    WKWebViewConfiguration *confirg = [[WKWebViewConfiguration alloc] init];
//    TFUrlSchemeHandler *schemeHandle = [[TFUrlSchemeHandler alloc] init];
    confirg.allowsInlineMediaPlayback = YES;
    confirg.websiteDataStore = [WKWebsiteDataStore defaultDataStore];
//    [confirg setURLSchemeHandler:schemeHandle forURLScheme:@"http"];
//    [confirg setURLSchemeHandler:schemeHandle forURLScheme:@"https"];
    
    [confirg.userContentController addScriptMessageHandler:weakScriptMessageDelegate name:@"jsCallOCWithGetAppAndVer"];
    [confirg.userContentController addScriptMessageHandler:weakScriptMessageDelegate name:@"jsCallOCWithGetToken"];
    [confirg.userContentController addScriptMessageHandler:weakScriptMessageDelegate name:@"jsCallOCWithRoomId"];
    [confirg.userContentController addScriptMessageHandler:weakScriptMessageDelegate name:@"jsCallNativeWithGame"];
    
    
    WKWebView *webView = [[WKWebView alloc] initWithFrame:CGRectZero configuration:confirg];
    webView.backgroundColor = kColor(0xffffff);
    webView.UIDelegate = self;
    webView.navigationDelegate = self;
    [webView.scrollView qyFunc_contentInsetAdjustmentBehavior];
    [self addSubview:webView];
    self.webView = webView;
    [self.webView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    
    NSString *returnStr = [NSString stringWithFormat:@"return '%@';",[QYCLA_UserDefaults qyFunc_getUserModel].access_token];
    
    NSString *roomId = [NSString stringWithFormat:@"return '%@';",self.roomId];
    
    NSString * javascript = [NSString stringWithFormat:@"window.prompt = function(s1) {if (s1 == \"getOCTokenValue\""") {%@} else if (s1 == \"getOCRoomIdValue\""") {%@} }",returnStr,roomId];
    
    kLog(@">>>更新iOS cocoa中的token js = %@",javascript);
    [webView evaluateJavaScript:javascript completionHandler:^(id _Nullable result, NSError * _Nullable error) {
        
        NSLog(@">>>更新iOS cocoa中的result == %@",result);
    }];
    
    
   
}





- (void)setUrl:(NSString *)url {
    _url = url;
    if (self.url.length <= 0) {
        return;
    }
    
    NSString *token = [QYCLA_UserDefaults qyFunc_getUserModel].access_token;
    NSString *user_id = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    
    _url = [NSString stringWithFormat:@"%@?token=%@&room_id=%@&user_id=%@&from=iOS&entrance=1&version=%@&price_unita=金币&price_unitb=钻石&appName=派对&company_host=&packag=com.onevoice.social&api_package=haiwaiyuyin",url,token,self.roomId,user_id,APP_Version];
    _url = [_url stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];
    kLog(@"%@",_url);
    
    [[QYCLA_Loading shareInstance] qyFunc_showLoading2];
    NSMutableURLRequest *qyParm_res = [[NSMutableURLRequest alloc] initWithURL:[[NSURL alloc] initWithString:self.url]];
    [self.webView loadRequest:qyParm_res];
}

- (void)webView:(WKWebView *)webView decidePolicyForNavigationAction:(WKNavigationAction *)navigationAction decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler {
    
    NSString *qyParm_str = navigationAction.request.URL.absoluteString;
    kLog(@"webview---%@", qyParm_str);
    decisionHandler(WKNavigationActionPolicyAllow);
    
}


#pragma mark - WKNavigationDelegate

// 页面加载完成之后调用
- (void)webView:(WKWebView *)webView didFinishNavigation:(null_unspecified WKNavigation *)navigation {
    kLog(@"URL === %@",webView.URL);
    [[QYCLA_Loading shareInstance]qyFunc_hideLoading];

    [[QYCLA_YZEUIKit sharedInstance]qyParm_loginGroupByGroupID:[QYCLA_UserDefaults qyFunc_getUserModel].forest_game_group WithSucc:^{
        NSLog(@"加入群主成功");
    } fail:^(int code, NSString *msg) {
        NSLog(@"加入群主失败");

    }];
}


- (void)webView:(WKWebView *)webView didFailNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    [[QYCLA_Loading shareInstance]qyFunc_hideLoading];

    [Toast showTipsViewWithString:@"加载失败,请重试"];
    kLog(@"webview---%@", error);
    [self finishClick];
}

- (void)webView:(WKWebView *)webView didFailProvisionalNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    kLog(@"webview---%@", error);
    [Toast showTipsViewWithString:@"加载失败,请重试"];

    [[QYCLA_Loading shareInstance]qyFunc_hideLoading];
    [self finishClick];

}


- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message{
    NSString *name = message.name;
    
    if ([name isEqualToString:@"jsCallOCWithGetAppAndVer"]){
        kLog(@">>>收到WebViewJsName.jsCallOCWithGetAppAndVer  %@",message.body);
        NSDictionary *packageInfo = @{
             @"version": APP_Version,
             @"price_unita": @"金币",
             @"price_unitb": @"钻石",
             @"appName": @"派对",
             @"company_host": @"",
             @"packag": @"com.onevoice.social",
             @"api_package": @"haiwaiyuyin"
           };
        [self pushString:packageInfo.yy_modelToJSONString];
    }else if ([name isEqualToString:@"setBack"]){
        //退出页面
        [self finishClick];
    }else if ([name isEqualToString:@"jsCallOCWithGetToken"]){
        
        kLog(@">>>收到获取token jsCallOCWithGetToken %@",message.body);
        NSString *jsonString = [NSString stringWithFormat:@"getOCTokenValue('%@');",[QYCLA_UserDefaults qyFunc_getUserModel].access_token];
        [self.webView evaluateJavaScript:jsonString completionHandler:^(id _Nullable result, NSError * _Nullable error) {
        }];
        
    }else if ([name isEqualToString:@"jsCallOCWithRoomId"]){
        
        kLog(@">>>收到获取roomId jsCallOCWithRoomId %@",message.body);
        NSString *jsonString = [NSString stringWithFormat:@"getOCRoomIdValue('%@');",self.roomId];
        [self.webView evaluateJavaScript:jsonString completionHandler:^(id _Nullable result, NSError * _Nullable error) {
        }];
        
    }else if ([name isEqualToString:@"jsCallNativeWithGame"]) {
        
        kLog(@">>>收到了JS WebViewJsName.jsCallNativeWithGame  %@",message.body);
        NSDictionary *dic = [NSString dictionaryToString:message.body];
        NSString *action = [NSString stringWithFormat:@"%@",dic[@"action"]];
        
        if ([action isEqualToString:@"jsCallOCWithNavBack"] || [action isEqualToString:@"backToNative"]){
            //iOS 返回
            kLog(@">>>JS backToNative返回");
            [self finishClick];
            
        }else if ([action isEqualToString:@"popMessage"]){
            NSString *msg = [NSString stringWithFormat:@"%@",dic[@"data"][@"string"]];
            if (![NSString isBlankString:msg]){
                [Toast showTipsViewWithString:msg];
            }
            
        }else if ([action isEqualToString:@"getRoomId"]){
            NSDictionary *dic = @{@"action":@"getRoomId",@"data":@{@"roomId":self.roomId}};
            [self pushString:dic.yy_modelToJSONString];

        }else if ([action isEqualToString:@"getRoomType"]){
            NSDictionary *dic = @{@"action":@"getRoomType",@"data":@{@"type":@"1"}};
            [self pushString:dic.yy_modelToJSONString];

        }else if ([action isEqualToString:@"apiRequest"]){
            
            
            NSString *url = [NSString stringWithFormat:@"%@",dic[@"url"]];
            NSString *newUrl = url;
            
            if ([url hasPrefix:@"v2/"]){
                url = [url substringFromIndex:3];
            }
            if ([url hasSuffix:@".json"] && url.length > 5){
                url = [url substringToIndex:url.length - 5];
            }
            kLog(@">>>apiRequest  url = %@",url);
            NSDictionary *aDic = [NSDictionary dictionaryWithDictionary:dic[@"data"]];
            
            [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:aDic qySucHandler:^(id  _Nonnull responseObject) {
                
                NSDictionary *dic = [NSDictionary dictionaryWithDictionary:responseObject];
                NSString *code = [NSString stringWithFormat:@"%@",dic[@"code"]];
                NSString *message = [NSString stringWithFormat:@"%@",dic[@"msg"]];

                if (![code isEqualToString:@"1"]){
                    NSDictionary *dic = @{
                        @"code":code,
                        @"message":message,
                        @"action":@"apiRequest",
                        @"url":newUrl,
                    };
                    [self pushString:dic.yy_modelToJSONString];
                    return;
                }
                
                NSDictionary *adic = @{
                    @"code":@"1",
                    @"action":@"apiRequest",
                    @"url":newUrl,
                    @"data":dic[@"data"],
                };
                [self pushString:adic.yy_modelToJSONString];
            } qyFiaHandler:^(NSError * _Nonnull error) {
                
            }];
        }else if ([action isEqualToString:@"showGift"]){
            kLog(@">>>JS 拉起礼物盒 (不需要回调cocos)");

        }else if ([action isEqualToString:@"showPay"]){
            
        }else if ([action isEqualToString:@"getRoomInfo"]){
           
        }
    }
}

-(void)pushString:(NSString *)str{
    
    NSString *jsonString = [NSString stringWithFormat:@"nativeCallJsWithGame('%@');",str];
    kLog(@">>>发送了JS %@",jsonString);
    [self.webView evaluateJavaScript:jsonString completionHandler:^(id _Nullable result, NSError * _Nullable error) {
        NSLog(@"结果:%@",result);
    }];
}


-(void)finishClick{
    [self removeFromSuperview];
    if (self.closeClick){
        self.closeClick();
    }
}




- (void)dealloc {
    
    kLog(@"释放TeaHui");
    WKUserContentController *userCC = self.webView.configuration.userContentController;
    [userCC removeScriptMessageHandlerForName:@"jsCallOCWithGetAppAndVer"]; // 不移除，怕是会造成webview无法释放
    [userCC removeScriptMessageHandlerForName:@"jsCallOCWithGetToken"]; // 不移除，怕是会造成webview无法释放
    [userCC removeScriptMessageHandlerForName:@"jsCallOCWithRoomId"]; // 不移除，怕是会造成webview无法释放
    [userCC removeScriptMessageHandlerForName:@"jsCallNativeWithGame"]; // 不移除，怕是会造成webview无法释放

    [self.webView removeObserverBlocks];
    [[NSNotificationCenter defaultCenter] removeObserver:self name:@"qyParm_room_forest_start_notify" object:nil];
}
@end
