
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    HXSocketStatusConnecting,      
    HXSocketStatusConnected,       
    HXSocketStatusFailed,          
    HXSocketStatusClosedByServer,  
    HXSocketStatusClosedByUser,    
    HXSocketStatusReceived,        
} HXSocketStatus;

#define KwsMgr [KSocketManager sharedInstance]

@interface KSocketManager : NSObject




@property(nonatomic, assign) NSTimeInterval overtime;
 



@property(nonatomic, assign) NSUInteger reconnectCount;
 



@property(nonatomic, assign) HXSocketStatus status;
 
+ (instancetype)sharedInstance;
 
@property(nonatomic, strong) NSString *urlString;




- (void)connect;
 



- (void)close;
 




- (void)sendMessage:(NSString *)message;
 

@property(nonatomic, copy) void (^backMsg)(NSDictionary *data);



- (void)sendMessage2:(NSString *)message;


@end

NS_ASSUME_NONNULL_END
