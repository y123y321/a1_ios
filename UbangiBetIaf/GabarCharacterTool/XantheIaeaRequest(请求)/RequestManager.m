
#import "RequestManager.h"
#import <AFNetworking.h>
#import "QYCLA_Loading.h"
#import "AppDelegate.h"
#import "NSString+AES.h"
#import "A1APIRequestTransport.h"
#import "QYCLA_CommonRequestManager.h"

#import "AppDelegate+Logout.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_CloseTeanagerModeController.h"
#import "QYCLA_TeenagerVerifyView.h"
#import "QYCLA_VoiceCardPublishController.h"
#import "QYCLA_BindPhoneController.h"
#import "QYCLA_UserCertificationController.h"

#import "QYCLA_WLogUpTool.h"
#import "HWPanModal.h"

#import <zlib.h>

#import <AliyunIdentityManager/AliyunIdentityPublicApi.h>

#import <GZIP/GZIP.h>

#import "QYCLA_TeanagerTipsView.h"

@interface YZEHTTPSessionManager : AFHTTPSessionManager

+ (instancetype)shareInstance;

@end

@implementation YZEHTTPSessionManager

+ (instancetype)shareInstance {
    static YZEHTTPSessionManager *_manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _manager = [[YZEHTTPSessionManager alloc] init];
        
        _manager.responseSerializer = [AFHTTPResponseSerializer serializer];
        _manager.securityPolicy = [AFSecurityPolicy policyWithPinningMode:AFSSLPinningModeNone];

        _manager.responseSerializer.acceptableContentTypes = [NSSet setWithObjects:@"application/json", @"text/json", @"text/plain", @"text/html", @"multipart/form-data", @"image/webp", @"*/*", @"application/xml", @"application/xhtml+xml", nil];
    });
    
    return _manager;
}

@end


@interface RequestManager ()




@property (nonatomic, strong) YZEHTTPSessionManager *manager;
@property (nonatomic, strong) NSMutableArray *qyParm_tasksArrays;

@property(nonatomic, assign) BOOL isDev;

@end

@implementation RequestManager


+ (instancetype)shareInstance {
    static RequestManager *_requestManager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _requestManager = [[RequestManager alloc] init];
        _requestManager.isDev = [YZEJPushEnvironment isEqualToString:@"dev"] ? YES : NO;
    });
    return _requestManager;
}

- (NSMutableArray *)qyParm_tasksArrays {
    if (!_qyParm_tasksArrays) {
        _qyParm_tasksArrays = [NSMutableArray array];
    }
    return _qyParm_tasksArrays;
}

- (YZEHTTPSessionManager *)manager {
    if (!_manager) {
        _manager = [YZEHTTPSessionManager shareInstance];
    }
    return _manager;
}

- (void)qyFunc_requestWithPath:(NSString *)path pamameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler  qyFiaHandler:(void (^)(NSError *error))qyFiaHandler {
    
    [self qyFunc_requestWithPath:path pamameters:parameters qySucHandler:qySucHandler otherCodeHandler:nil qyFiaHandler:qyFiaHandler qyParm_endRefresh:nil showLoading:NO];
}


- (void)qyFunc_requestWithPath:(NSString *)path pamameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler  qyFiaHandler:(void (^)(NSError *error))qyFiaHandler showLoading:(BOOL)showLoading {
    
    [self qyFunc_requestWithPath:path pamameters:parameters qySucHandler:qySucHandler otherCodeHandler:nil qyFiaHandler:qyFiaHandler qyParm_endRefresh:nil showLoading:showLoading];
}


- (void)qyFunc_requestWithPath:(NSString *)path pamameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler  qyFiaHandler:(void (^)(NSError *error))qyFiaHandler qyParm_endRefresh:(void(^)(void))qyParm_endRefresh showLoading:(BOOL)showLoading {
    
    [self qyFunc_requestWithPath:path pamameters:parameters qySucHandler:qySucHandler otherCodeHandler:nil qyFiaHandler:qyFiaHandler qyParm_endRefresh:qyParm_endRefresh showLoading:showLoading];
}


- (NSString *)unicode2ISO88591:(NSString *)string {
    
    NSStringEncoding enc =      CFStringConvertEncodingToNSStringEncoding(kCFStringEncodingISOLatin1);
    
    NSString *retStr = [[NSString alloc]initWithData:[string dataValue] encoding:enc];
    NSData*resultData = [retStr dataUsingEncoding:enc];
    
    NSArray *resultArr = [NSJSONSerialization JSONObjectWithData:resultData options:NSJSONReadingAllowFragments error:nil];
    
    return [NSString stringWithCString:[string UTF8String] encoding:enc];
    
}

-(NSString *)URLDecodedString:(NSString *)str
{
    NSString *decodedString=(__bridge_transfer NSString *)CFURLCreateStringByReplacingPercentEscapesUsingEncoding(NULL, (__bridge CFStringRef)str, CFSTR(""), CFStringConvertNSStringEncodingToEncoding(NSUTF8StringEncoding));
    
    return decodedString;
}


- (NSDictionary *)yy_dictionaryWithJSON:(id)json {
    if (!json || json == (id)kCFNull) return nil;
    NSDictionary *dic = nil;
    NSData *jsonData = nil;
    if ([json isKindOfClass:[NSDictionary class]]) {
        dic = json;
    } else if ([json isKindOfClass:[NSString class]]) {
        jsonData = [(NSString *)json dataUsingEncoding : NSUTF8StringEncoding];
    } else if ([json isKindOfClass:[NSData class]]) {
        jsonData = json;
    }
    if (jsonData) {
        dic = [NSJSONSerialization JSONObjectWithData:jsonData options:kNilOptions error:NULL];
        if (![dic isKindOfClass:[NSDictionary class]]) dic = nil;
    }
    return dic;
}


- (void)qyFunc_requestWithPath:(NSString *)path pamameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler otherCodeHandler:(void (^)(id responseObject))otherCodeHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler qyParm_endRefresh:(void(^)(void))qyParm_endRefresh showLoading:(BOOL)showLoading {
    
    
    
    if (!NSThread.isMainThread) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self qyFunc_requestWithPath:path pamameters:parameters qySucHandler:qySucHandler
                       otherCodeHandler:otherCodeHandler qyFiaHandler:qyFiaHandler
                       qyParm_endRefresh:qyParm_endRefresh showLoading:showLoading];
        });
        return;
    }
    
    NSMutableDictionary *wholeParameter = [NSMutableDictionary dictionaryWithDictionary:parameters ?: @{}];
    [wholeParameter addEntriesFromDictionary:[QYCLA_YZEGlobalTool qyFunc_getPublicParameters]];
    if ([path hasPrefix:@"/"]) path = [path substringFromIndex:1];
    if (showLoading) [[QYCLA_Loading shareInstance] qyFunc_showLoading];

    NSURL *requestURL = [NSURL URLWithString:path];
    BOOL external = requestURL.scheme.length && requestURL.host.length;
    if (!external) {
        self.qyParm_requestUrl = [NSString stringWithFormat:@"%@%@", YZEApiUrl, path];
        [[A1APIRequestTransport sharedInstance] sendPath:path parameters:wholeParameter
                                              completion:^(NSDictionary *response, NSError *error) {
            if (showLoading) [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
            if (qyParm_endRefresh) qyParm_endRefresh();
            if (error) {
                if (qyFiaHandler) qyFiaHandler(error);
                if (![error.domain isEqualToString:NSURLErrorDomain] || error.code != NSURLErrorCancelled) {
                    [Toast showTipsViewWithString:error.localizedDescription ?: @"网络请求失败"];
                }
                return;
            }
            [self qyFunc_handleA1Response:response path:path successHandler:qySucHandler
                        otherCodeHandler:otherCodeHandler];
        }];
        return;
    }

    NSString *url = requestURL.absoluteString;
    self.manager.requestSerializer.timeoutInterval = 15;
    [self.manager.requestSerializer setValue:@"gz2" forHTTPHeaderField:@"ENCODE"];

    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    NSMutableDictionary *access_token = [NSMutableDictionary dictionary];
    if (qyParm_userModel != nil && qyParm_userModel.access_token.isNotBlank) {
        [access_token setValue:qyParm_userModel.access_token forKey:@"access_token"];
    }
    
   
    self.qyParm_requestUrl = url;

    NSURLSessionDataTask * task = [self.manager POST:url parameters:wholeParameter headers:access_token progress:^(NSProgress * _Nonnull uploadProgress) {
        
    } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        if ([responseObject isKindOfClass:[NSData class]]) {
            responseObject = [[NSString alloc] initWithData:responseObject encoding:NSUTF8StringEncoding];
        }
        [self.qyParm_tasksArrays removeObject:task];
        
        if (qyParm_endRefresh) {
            qyParm_endRefresh();
        }
        
        if (showLoading) {
            [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        }
        
        NSHTTPURLResponse *response = (NSHTTPURLResponse *)task.response;
        NSInteger statusCode = response.statusCode;
        
        NSDictionary *responseDictionary;
        
//        if (!self.isDev) {
            NSString *decryptString =  [responseObject qyFunc_decryptWithAES];
            if (decryptString.isNotBlank) {
                responseObject = decryptString;
            }
//        }
        
        
        if ([responseObject isKindOfClass:[NSString class]]) {
            NSData *xmlData = [[NSData alloc] initWithBase64EncodedString:responseObject options:NSDataBase64DecodingIgnoreUnknownCharacters];
            NSData* undtadsd = [xmlData gunzippedData];
            if (undtadsd != nil && undtadsd != xmlData) {
                responseObject = [[NSString alloc] initWithData:undtadsd encoding:NSUTF8StringEncoding];
            }
        }
        
        
        responseDictionary = [self yy_dictionaryWithJSON:responseObject];
        kLog(@"JSON字符串:\n%@\n---httpcode=%ld---原始",[QYCLA_YZEGlobalTool qyFunc_convertObjectIntoStringWithObject:responseDictionary],(long)statusCode);
        kLog(@"%@",responseDictionary.yy_modelDescription);
        self.qyParm_responseDic = responseObject;
        
        
        [LogTool insertLogData:kstrForMat(kHMD("request--"), path)  withDic:@{kHMD("url"):url?url:@"",kHMD("parm"):parameters?parameters:@"",kHMD("response"):responseObject?responseObject:@""}];
        
        
        
        
        
        if (responseDictionary == nil) {
            if (otherCodeHandler) {
                otherCodeHandler(@{});
            }
            
#ifdef DEBUG
            [Toast showTipsViewWithString:@"空数据"];
#else
            [Toast showTipsViewWithString:qyParm_MCOAESDecryptFailure];
#endif
            
            
            return ;
        }
        
        
        NSInteger code = [[responseDictionary valueForKey:@"c"] integerValue];
        
        if (code == 0) {
            if (qySucHandler) {
                qySucHandler(responseDictionary);
            }
        } else {
            
            if (otherCodeHandler) {
                otherCodeHandler(responseDictionary);
            }
            NSString *message = [NSString stringWithFormat:@"%@", [responseDictionary valueForKey:@"m"]];
            if (code == 10001){
                [Toast showTipsViewWithString:message];
                [self mp_tokenHaveBeenExpiredWithMessage:message];
            } else if (code == 10010) {
                [QYCLA_YZEGlobalTool qyFunc_checkBindPhoneWithMessage:message];
            } else if (code == 10031) {
                
                [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOUserNotInRoomNotification object:nil];
                if ([[responseDictionary valueForKey:@"d"] objectForKey:kHMD("extra_msg")]) {
                    
                    NSString *str1 = [[responseDictionary valueForKey:@"d"] objectForKey:kHMD("extra_msg")];
                    
                    [QYCLA_YZEGlobalTool qyFunc_showAlertTipsView:str1];
                }
            } else if (code == 10027) {
                [self qyFunc_gotoRechargeWithMessage:message];
                
            } else if (code == 10044) {
                
                [QYCLA_YZEGlobalTool qyFunc_checkBindPhoneWithMessage:message];
            } else if (code == 10057 || code == 10058 || code == 10094) {
                
                [self qyFunc_teenagerAllWithMessage:code];
                
            }else if (code == 10059) {
                
                [self qyFunc_cardAlertWithMessage:message];
                
            } else if (code == 10064) {
                
                [QYCLA_YZEGlobalTool qyFunc_gotoTaskWithTitle:message message:@"" qyParm_rechargeSuccessHandler:^{
                    
                    
                }];
            }else if (code == 10054){
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:message leftTitle:@"取消"  rightRititle:@"实名" rightAction:^{
                    QYCLA_UserCertificationController * vc2 = [[QYCLA_UserCertificationController alloc] init];
                    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
                    [vc.navigationController pushViewController:vc2 animated:YES];
                }];
            } else if (code == 10091){
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:message leftTitle:@"取消" rightRititle:@"联系客服" rightAction:^{
                    [QYCLA_CommonRequestManager qyFunc_openCustomerSupport];
                }];
            } else if (code == 10090){
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:message leftTitle:@"取消" rightRititle:@"开始识别" rightAction:^{
                    [self FastCer];
                }];
            } else {
                [Toast showTipsViewWithString:message];
            }
        }
    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        if (showLoading) {
            [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        }
        NSHTTPURLResponse *response = (NSHTTPURLResponse *)task.response;
        NSInteger statusCode = response.statusCode;
        
        kLog(@"网络请求失败%@---httpcode=%ld",error,(long)statusCode);
        
        if (statusCode == 401) { //鉴权时间戳
            NSHTTPURLResponse *response = (NSHTTPURLResponse *)task.response;
            [NSString signTimeForTask:response];
        }
        if (qyFiaHandler) {
            qyFiaHandler(error);
        }
        if (qyParm_endRefresh) {
            qyParm_endRefresh();
        }
        [Toast showTipsViewWithString:@"网络请求失败"];
        [self.qyParm_tasksArrays removeObject:task];
    }];
    [self.qyParm_tasksArrays addObject:task];
}

- (void)qyFunc_handleA1Response:(NSDictionary *)response
                           path:(NSString *)path
                 successHandler:(void (^)(id responseObject))successHandler
              otherCodeHandler:(void (^)(id responseObject))otherCodeHandler {
    NSInteger code = [response[@"c"] integerValue];
    if (code == 0) {
        if (successHandler) successHandler(response);
        return;
    }

    if (otherCodeHandler) otherCodeHandler(response);
    NSString *message = [NSString stringWithFormat:@"%@", response[@"m"] ?: @""];
    if (code == 10001) {
        [Toast showTipsViewWithString:message];
        if (![path hasPrefix:@"account/login/"] && ![path isEqualToString:@"account/register/index"] &&
            [QYCLA_UserDefaults qyFunc_getUserModel].key_id.length) {
            [self mp_tokenHaveBeenExpiredWithMessage:message];
        }
    } else if (code == 10010 || code == 10044) {
        [QYCLA_YZEGlobalTool qyFunc_checkBindPhoneWithMessage:message];
    } else if (code == 10031) {
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOUserNotInRoomNotification object:nil];
        NSDictionary *data = [response[@"d"] isKindOfClass:[NSDictionary class]] ? response[@"d"] : @{};
        if ([data[@"extra_msg"] isKindOfClass:[NSString class]]) {
            [QYCLA_YZEGlobalTool qyFunc_showAlertTipsView:data[@"extra_msg"]];
        }
    } else if (code == 10027) {
        [self qyFunc_gotoRechargeWithMessage:message];
    } else if (code == 10057 || code == 10058 || code == 10094) {
        [self qyFunc_teenagerAllWithMessage:code];
    } else if (code == 10059) {
        [self qyFunc_cardAlertWithMessage:message];
    } else if (code == 10064) {
        [QYCLA_YZEGlobalTool qyFunc_gotoTaskWithTitle:message message:@"" qyParm_rechargeSuccessHandler:^{}];
    } else if (code == 10054) {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:message leftTitle:@"取消"
                                  rightRititle:@"实名" rightAction:^{
            QYCLA_UserCertificationController *controller = [[QYCLA_UserCertificationController alloc] init];
            UIViewController *viewController = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            [viewController.navigationController pushViewController:controller animated:YES];
        }];
    } else if (code == 10091) {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:message leftTitle:@"取消" rightRititle:@"联系客服"
                                 rightAction:^{ [QYCLA_CommonRequestManager qyFunc_openCustomerSupport]; }];
    } else if (code == 10090) {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:message leftTitle:@"取消" rightRititle:@"开始识别"
                                 rightAction:^{ [self FastCer]; }];
    } else {
        [Toast showTipsViewWithString:message];
    }
}


- (void)qyFunc_needBindPhoneWithMessage:(NSString *)message {
    
    AppDelegate *delagete = (AppDelegate *)[UIApplication sharedApplication].delegate;
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:message leftTitle:@"我知道了"  rightRititle:@"去绑定" rightAction:^{
        UIViewController *showVC = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        dispatch_async(dispatch_get_main_queue(), ^{
            QYCLA_BindPhoneController *vc = [[QYCLA_BindPhoneController alloc] init];
            vc.isQuick = true;
            [showVC presentPanModal:vc];
        });
    }];
}

- (void)qyFunc_cardAlertWithMessage:(NSString *)message {
    
}

- (void)qyFunc_teenagerFunctionWithMessage:(NSString *)message {
    
    AppDelegate *delagete = (AppDelegate *)[UIApplication sharedApplication].delegate;
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:message leftTitle:@"我知道了"  rightRititle:@"去解除" rightAction:^{
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        QYCLA_CloseTeanagerModeController *close = [[QYCLA_CloseTeanagerModeController alloc] init];
        [vc.navigationController pushViewController:close animated:YES];

    }];

    
}


- (void)qyFunc_teenagerAllWithMessage:(NSInteger)code {
    AppDelegate *delagete = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    for (UIView *view in delagete.window.subviews) {
        if ([view isKindOfClass:[QYCLA_TeenagerVerifyView class]]) {
            return;
        }
    }
    QYCLA_TeenagerVerifyView *view = [QYCLA_TeenagerVerifyView qyFunc_verifyView];

    if (code == 10057) {
        [view ksetType:1];
    }else if (code == 10058){
        [view ksetType:2];
    }else if (code == 10094){
        [view ksetType:3];
    }

}


- (void)qyFunc_gotoRechargeWithMessage:(NSString *)message {
    
    [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:message message:@"" qyParm_rechargeSuccessHandler:^{
    }];
}



- (void)mp_tokenHaveBeenExpiredWithMessage:(NSString *)message{
    
    [self mp_cancelRequests];
    
    [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_logoutWithTips:message];
    
    
}

- (void)mp_cancelRequests {
    
    [self.qyParm_tasksArrays enumerateObjectsUsingBlock:^(NSURLSessionDataTask *taskObj, NSUInteger idx, BOOL *stop) {
        [taskObj cancel];
    }];
    
    [self.qyParm_tasksArrays removeAllObjects];
    
    
    
}

- (void)mp_requestIsFrequentWithMessage:(NSString *)message {
    
#if defined(DEBUG) || defined(_DEBUG)
    
    kLog(@"---%@", message);
    
#endif
    
}

- (void)FastCer {
    
    NSDictionary *dic = [AliyunIdentityManager getMetaInfo];
    
    NSDictionary *qyParm_dict = @{kHMD("certification_category"):kHMD("ali_cloud"),kHMD("mate_info"):[dic yy_modelToJSONString]};

    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/financialRiskCertificationInit") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *dic = responseObject[@"d"];

            
        [[AliyunIdentityManager sharedInstance] verifyWith:[dic objectForKey:kHMD("certify_id")] extParams:@{kHMD("currentCtr"):[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor]} onCompletion:^(ZIMResponse *response) {

            [[QYCLA_Loading shareInstance]qyFunc_hideLoading];
            
            dispatch_async(dispatch_get_main_queue(), ^{
                 NSString *title = @"刷脸成功";
                 switch (response.code) {
                     case ZIMResponseSuccess: 
                         [Toast showTipsViewWithString:@"认证成功"];
                         [weakSelf qyParm_checkResult:[dic objectForKey:kHMD("order_id")] :[dic objectForKey:kHMD("certify_id")]];

                         return;
                         break;
                     case ZIMInterrupt:   
                         title = @"用户退出";
                         break;
                     case ZIMNetworkfail: 
                         title = @"网络错误";
                         break;
                     case ZIMTIMEError: 
                         title = @"设备时间设置不对";
                         break;
                     case ZIMResponseFail: 
                         title = @"刷脸失败";
                         break;
                     case ZIMInternalError:   
                         title = @"初始化失败";
                         break;
                     default:
                         break;
                 }
                [Toast showTipsViewWithString:title];
            });
        }];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [[QYCLA_Loading shareInstance]qyFunc_hideLoading];
    } showLoading:true];
    
}


- (void)qyParm_checkResult:(NSString *)orderid :(NSString *)cerid {

    NSDictionary *qyParm_dict = @{kHMD("order_id"):orderid,kHMD("certify_id"):cerid};

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/financialRiskCertificationResult") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        if (![[responseObject[@"d"] objectForKey:kHMD("check_flg")] isEqualToString:@"Y"]) {

            [Toast showTipsViewWithString:responseObject[@"m"]];

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}



@end
