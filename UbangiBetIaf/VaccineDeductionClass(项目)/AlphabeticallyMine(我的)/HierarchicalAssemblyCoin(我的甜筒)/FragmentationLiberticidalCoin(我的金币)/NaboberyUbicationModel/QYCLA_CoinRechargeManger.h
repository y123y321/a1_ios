
#import <Foundation/Foundation.h>

typedef enum {
    SIAPPurchSuccess = 0,       
    SIAPPurchFailed = 1,        
    SIAPPurchCancle = 2,        
    SIAPPurchVerFailed = 3,     
    SIAPPurchVerSuccess = 4,    
    SIAPPurchNotArrow = 5,      
}SIAPPurchType;

typedef void (^IAPCompletionHandle)(SIAPPurchType type,NSData *data);

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_CoinRechargeManger : NSObject

+ (instancetype)shareSIAPManager;

- (void)startPurchWithID:(NSString *)purchID order:(NSString *)order completeHandle:(IAPCompletionHandle)handle;
- (void)qyFunc_addTransactionObserver ;

@end

NS_ASSUME_NONNULL_END
