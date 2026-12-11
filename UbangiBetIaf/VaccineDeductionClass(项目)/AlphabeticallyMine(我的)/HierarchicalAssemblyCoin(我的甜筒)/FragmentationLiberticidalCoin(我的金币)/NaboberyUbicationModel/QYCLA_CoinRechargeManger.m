
#import "QYCLA_CoinRechargeManger.h"
#import <StoreKit/StoreKit.h>
#import "QYCLA_Loading.h"
#import "QYCLA_YZEKeyChain.h"

#define ARRAY_SIZE(a) sizeof(a)/sizeof(a[0])


@interface BLJailbreakDetectTool323 : NSObject




+ (BOOL)detectCurrentDeviceIsJailbroken;

@end
@implementation BLJailbreakDetectTool323

+ (BOOL)detectCurrentDeviceIsJailbroken {
    BOOL result =  NO;
    
    result = [self detectJailBreakByJailBreakFileExisted];
    
    if (!result) {
        result = [self detectJailBreakByCydiaPathExisted];
    }
    
    if (!result) {
        result = [self detectJailBreakByAppPathExisted];
    }
    
    if (!result) {
        result = [self detectJailBreakByEnvironmentExisted];
    }
    
    return result;
}




const char* jailbreak_tool_pathes323[] = {
    "/Applications/Cydia.app",
    "/Library/MobileSubstrate/MobileSubstrate.dylib",
    "/bin/bash",
    "/usr/sbin/sshd",
    "/etc/apt"
};

+ (BOOL)detectJailBreakByJailBreakFileExisted {
    for (int i = 0; i<ARRAY_SIZE(jailbreak_tool_pathes323); i++) {
        if ([[NSFileManager defaultManager] fileExistsAtPath:[NSString stringWithUTF8String:jailbreak_tool_pathes323[i]]]) {
            NSLog(@"The device is jail broken!");
            return YES;
        }
    }
    NSLog(@"The device is NOT jail broken!");
    return NO;
}




+ (BOOL)detectJailBreakByCydiaPathExisted {
    if ([[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"cydia://"]]) {


        NSLog(@"The device is jail broken!");
        return YES;
    }
    NSLog(@"The device is NOT jail broken!");
    return NO;
}




#define USER_APP_PATH                 @"/User/Applications/"
+ (BOOL)detectJailBreakByAppPathExisted {
    if ([[NSFileManager defaultManager] fileExistsAtPath:USER_APP_PATH]) {
        NSLog(@"The device is jail broken!");
        NSArray *applist = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:USER_APP_PATH error:nil];
        NSLog(@"applist = %@", applist);
        return YES;
    }
    NSLog(@"The device is NOT jail broken!");
    return NO;
}




char* printEnv323(void) {
    char *env = getenv("DYLD_INSERT_LIBRARIES");
    return env;
}

+ (BOOL)detectJailBreakByEnvironmentExisted {
    if (printEnv323()) {
        NSLog(@"The device is jail broken!");
        return YES;
    }
    NSLog(@"The device is NOT jail broken!");
    return NO;
}

@end

@interface QYCLA_CoinRechargeManger ()<SKPaymentTransactionObserver,SKProductsRequestDelegate>{
    NSString           *_purchID;
    NSString           *_orderId;
    IAPCompletionHandle _handle;
}
@end


@implementation QYCLA_CoinRechargeManger

+ (instancetype)shareSIAPManager{
    
    static QYCLA_CoinRechargeManger *IAPManager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken,^{
        IAPManager = [[QYCLA_CoinRechargeManger alloc] init];
    });
    return IAPManager;
}

- (instancetype)init{
    self = [super init];
    if (self) {
        [[SKPaymentQueue defaultQueue] addTransactionObserver:self];
    }
    return self;
}

- (void)dealloc{
    [[SKPaymentQueue defaultQueue] removeTransactionObserver:self];
}

+ (void)GetTopUpListSuccessHandler:(void (^)(id model))successHandler {
    
    
}

- (void)refreshUserOrderId:(NSString *)orderID {
    [QYCLA_YZEKeyChain qyParm_storeWithIdentifier:@"order_number" data:orderID];
}

- (void)startPurchWithID:(NSString *)purchID order:(nonnull NSString *)order completeHandle:(IAPCompletionHandle)handle{
    if (purchID) {
        if ([SKPaymentQueue canMakePayments]) {
            if ([BLJailbreakDetectTool323 detectCurrentDeviceIsJailbroken]) {
                [Toast showTipsViewWithString:@"请使用非越狱的手机"];
                return;
            }
            _purchID = purchID;
            _handle = handle;
            _orderId = order;
            if (order.isNotBlank) {
                [self refreshUserOrderId:order];
            }
            NSSet *nsset = [NSSet setWithArray:@[purchID]];
            SKProductsRequest *request = [[SKProductsRequest alloc] initWithProductIdentifiers:nsset];
            request.delegate = self;
            [request start];
        }else{
            [self handleActionWithType:SIAPPurchNotArrow data:nil];
        }
    }
}
- (void)handleActionWithType:(SIAPPurchType)type data:(NSData *)data{
#if DEBUG
    
    [[NSOperationQueue mainQueue] addOperationWithBlock:^{
        
        switch (type) {
            case SIAPPurchSuccess:
                NSLog(@"购买成功");
                [Toast showTipsViewWithString:@"购买成功"];
                break;
            case SIAPPurchFailed:
                NSLog(@"购买失败");
                [Toast showTipsViewWithString:@"购买失败"];
                break;
            case SIAPPurchCancle:
                NSLog(@"用户取消购买");
                [Toast showTipsViewWithString:@"取消购买"];
                break;
            case SIAPPurchVerFailed:
                NSLog(@"订单校验失败");
                break;
            case SIAPPurchVerSuccess:
                NSLog(@"订单校验成功");
                break;
            case SIAPPurchNotArrow:
                NSLog(@"不允许程序内付费");
                break;
            default:
                break;
        }
        
    }];
    
    
#endif
    if(_handle){
        _handle(type,data);
    }
}
- (void)completeTransaction:(SKPaymentTransaction *)transaction{
    NSString * productIdentifier = transaction.payment.productIdentifier;
    NSURL *receiptUrl=[[NSBundle mainBundle] appStoreReceiptURL];
    NSData *receiptData=[NSData dataWithContentsOfURL:receiptUrl];
    NSString *receiptDataString = [receiptData base64EncodedStringWithOptions:NSDataBase64EncodingEndLineWithLineFeed];
    if(!receiptData){
        [self handleActionWithType:SIAPPurchVerFailed data:nil];
        return;
    }
    
    if ([productIdentifier length] > 0) {
        
    }
    [[SKPaymentQueue defaultQueue] finishTransaction:transaction];
    [self ml_saveOrderWithReceiptDataString:receiptDataString transactionIdentifier:transaction.transactionIdentifier];
    [self verifyPurchaseWithReceiptDataString:receiptDataString isTestServer:false];
    [Toast showTipsViewWithString:@"付款成功，正在充值中"];
}

- (void)failedTransaction:(SKPaymentTransaction *)transaction{
    if (transaction.error.code != SKErrorPaymentCancelled) {
        [self handleActionWithType:SIAPPurchFailed data:nil];
    }else{
        [self handleActionWithType:SIAPPurchCancle data:nil];
    }
    
    [[SKPaymentQueue defaultQueue] finishTransaction:transaction];
}




- (void)verifyPurchaseWithReceiptDataString:(NSString *)receiptDataString isTestServer:(BOOL)flag{

    
    NSError *error;
    NSDictionary *requestContents = @{
        @"receipt-data": receiptDataString
    };
    NSData *requestData = [NSJSONSerialization dataWithJSONObject:requestContents
                                                          options:0
                                                            error:&error];
    if (!requestData) {
        [self handleActionWithType:SIAPPurchVerFailed data:nil];
        return;
    }
    
    //In the test environment, use https://sandbox.itunes.apple.com/verifyReceipt
    //In the real environment, use https://buy.itunes.apple.com/verifyReceipt
    
    NSString *serverString = @"https://buy.itunes.apple.com/verifyReceipt";


    if (flag) {
        serverString = @"https://sandbox.itunes.apple.com/verifyReceipt";


    }
    NSURL *storeURL = [NSURL URLWithString:serverString];
    NSMutableURLRequest *storeRequest = [NSMutableURLRequest requestWithURL:storeURL];
    [storeRequest setHTTPMethod:kHMD("POST")];

    [storeRequest setHTTPBody:requestData];
    
    NSOperationQueue *queue = [[NSOperationQueue alloc] init];
    [NSURLConnection sendAsynchronousRequest:storeRequest queue:queue
                           completionHandler:^(NSURLResponse *response, NSData *data, NSError *connectionError) {
        if (connectionError) {
            [self handleActionWithType:SIAPPurchVerFailed data:nil];
        } else {
            NSError *error;
            NSDictionary *jsonResponse = [NSJSONSerialization JSONObjectWithData:data options:0 error:&error];
            if (!jsonResponse) {
                [self handleActionWithType:SIAPPurchVerFailed data:nil];
            }
            
            NSArray *in_app = [[jsonResponse valueForKey:kHMD("receipt")] valueForKey:kHMD("in_app")];

            
            if (in_app > 0) {
                [self verificationCertificateData:receiptDataString info:in_app.firstObject];
            }
            NSString *status = [NSString stringWithFormat:@"%@",jsonResponse[@"status"]];
            if (status && [status isEqualToString:kHMD("21007")]) {

                [self verifyPurchaseWithReceiptDataString:receiptDataString isTestServer:YES];
            }else if(status && [status isEqualToString:@"0"]){

                [self handleActionWithType:SIAPPurchVerSuccess data:nil];
            }
#if DEBUG
            NSLog(@"----验证结果 %@",jsonResponse);
#endif
        }
    }];
    
    
}

- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response{
    NSArray *product = response.products;
    if([product count] <= 0){
#if DEBUG
        [[QYCLA_Loading shareInstance]qyFunc_hideLoading];
        NSLog(@"--------------没有商品------------------");
#endif
        [self handleActionWithType:SIAPPurchNotArrow data:nil];
        return;
    }
    
    SKProduct *p = nil;
    for(SKProduct *pro in product){
        if([pro.productIdentifier isEqualToString:_purchID]){
            p = pro;
            break;
        }
    }
    
#if DEBUG
    NSLog(@"productID:%@", response.invalidProductIdentifiers);
    NSLog(@"产品付费数量:%lu",(unsigned long)[product count]);
    NSLog(@"%@",[p description]);
    NSLog(@"%@",[p localizedTitle]);
    NSLog(@"%@",[p localizedDescription]);
    NSLog(@"%@",[p price]);
    NSLog(@"%@",[p productIdentifier]);
    NSLog(@"发送购买请求");
#endif
    
    SKPayment *payment = [SKPayment paymentWithProduct:p];
    [[SKPaymentQueue defaultQueue] addPayment:payment];
}

- (void)request:(SKRequest *)request didFailWithError:(NSError *)error{
#if DEBUG
    NSLog(@"------------------错误-----------------:%@", error);
#endif
}

- (void)requestDidFinish:(SKRequest *)request{
#if DEBUG
    NSLog(@"------------反馈信息结束-----------------");
#endif
}

- (void)paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray<SKPaymentTransaction *> *)transactions{
    for (SKPaymentTransaction *tran in transactions) {
        switch (tran.transactionState) {
            case SKPaymentTransactionStatePurchased:
                [self completeTransaction:tran];
                break;
            case SKPaymentTransactionStatePurchasing:
#if DEBUG
                NSLog(@"商品添加进列表");
#endif
                break;
            case SKPaymentTransactionStateRestored:
#if DEBUG
                NSLog(@"已经购买过商品");
#endif
                [[SKPaymentQueue defaultQueue] finishTransaction:tran];
                break;
            case SKPaymentTransactionStateFailed:
                [self failedTransaction:tran];
                break;
            default:
                break;
        }
    }
}

- (void)verificationCertificateData:(NSString *)receiptDataString info:(NSDictionary *)dict {
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        
        parameters[@"data"] = receiptDataString;


        parameters[@"order_number"] = self->_orderId;
//        parameters[@"order_number"] = @"20220408122636000745798111061539";//self->_orderId;

        parameters[kHMD("transaction_id")] = [dict valueForKey:kHMD("transaction_id")];

        parameters[kHMD("pay_type")] = kHMD("recharge");

//        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
//            [Toast showTipsViewWithString:@"充值成功~"];
//        }];
//        [self yze_deleteVerifiedOrderWithReceiptDataString:receiptDataString];
//        [self sweet_verifyKeychainOrder];
//
//        return;
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("notify/notify/applePay") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            
            [[NSOperationQueue mainQueue] addOperationWithBlock:^{
                [Toast showTipsViewWithString:@"充值成功~"];
            }];
            [self yze_deleteVerifiedOrderWithReceiptDataString:receiptDataString];
            [self sweet_verifyKeychainOrder];
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
    });
    
}


- (void)qyFunc_addTransactionObserver {
    
    
    if ([QYCLA_UserDefaults qyFunc_getUserModel].user_id.isNotBlank) {
        [[SKPaymentQueue defaultQueue] addTransactionObserver:self];
        [self ml_checkLocalOrder];
    }
}

- (void)ml_checkLocalOrder {
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self sweet_verifyKeychainOrder];
    });
    
}

- (void)sweet_verifyKeychainOrder {
    
    NSString *receiptDataString = [self yze_getNewestOrder];
    if (receiptDataString.isNotBlank) {
        
        [self verifyPurchaseWithReceiptDataString:receiptDataString isTestServer:NO];
    }
}

- (void)ml_saveOrderWithReceiptDataString:(NSString *)receiptDataString transactionIdentifier:(NSString *)transactionIdentifier {
    
    NSString *uid = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    dic[kHMD("receiptDataString")] = receiptDataString;

    dic[kHMD("transactionIdentifier")] = transactionIdentifier;

    if (_orderId.isNotBlank) {
        dic[@"order_number"] = _orderId;
    }else{
        dic[@"order_number"] = [QYCLA_YZEKeyChain qyParm_loadWithIdentifier:@"order_number"];
        _orderId = dic[@"order_number"];
    }

    
    NSMutableArray *mutableArray = [NSMutableArray array];
    
    NSArray *array = [QYCLA_YZEKeyChain qyParm_loadWithIdentifier:uid];
    
    [mutableArray addObjectsFromArray:array];
    
    [mutableArray addObject:dic];
    
    [QYCLA_YZEKeyChain qyParm_storeWithIdentifier:uid data:[mutableArray copy]];
    
    kLog(@"保存订单时存储的订单的数量----%ld", mutableArray.count);
    
}

- (NSString *)yze_getNewestOrder {
    
    NSString *uid = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    
    if (!uid.isNotBlank) {
        return nil;
    }
    
    NSMutableArray *mutableArray = [NSMutableArray array];
    
    NSArray *array = [QYCLA_YZEKeyChain qyParm_loadWithIdentifier:uid];
    
    if (!array) {
        return nil;
    }
    
    [mutableArray addObjectsFromArray:array];
    
    kLog(@"取出最新的订单时存储的订单的数量----%ld", mutableArray.count);
    
    if (mutableArray.count > 0) {

        NSDictionary *dic = [mutableArray lastObject];
        NSString *receiptDataString = [dic valueForKey:kHMD("receiptDataString")];

        NSString *transactionIdentifier = [dic valueForKey:kHMD("transactionIdentifier")];
        
        if ([dic valueForKey:@"order_number"]) {
            _orderId = [dic valueForKey:@"order_number"];
        }
//        NSString *orderNo = kstrForMat([dic valueForKey:@"order_number"], @"");
//        if (orderNo.isNotBlank) {
//            _orderId = orderNo;
//        }
        return receiptDataString;
    }
    
    return nil;
}

- (void)yze_deleteVerifiedOrderWithReceiptDataString:(NSString *)receiptDataString {
    
    NSString *uid = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    
    NSMutableArray *originMutableArray = [NSMutableArray array];
    
    NSArray *array = [QYCLA_YZEKeyChain qyParm_loadWithIdentifier:uid];
    
    if (array.count <= 0) {
        return;
    }
    
    [originMutableArray addObjectsFromArray:array];
    
    NSMutableArray *newMutableArray = [NSMutableArray array];
    
    [newMutableArray addObjectsFromArray:array];
    
    for (NSDictionary *dic in originMutableArray) {
        
        kLog(@"tran---%@", dic);
        
        NSString *newReceiptDataString = [dic valueForKey:kHMD("receiptDataString")];

        
        if ([newReceiptDataString isEqualToString:receiptDataString]) {
            
            [newMutableArray removeObject:dic];
            
        }
    }
    
    kLog(@"删除已经验证的订单时存储的订单的数量----%ld", newMutableArray.count);
    
    [QYCLA_YZEKeyChain qyParm_storeWithIdentifier:uid data:newMutableArray];
    
    [self refreshUserOrderId:@"0"];
}


@end
