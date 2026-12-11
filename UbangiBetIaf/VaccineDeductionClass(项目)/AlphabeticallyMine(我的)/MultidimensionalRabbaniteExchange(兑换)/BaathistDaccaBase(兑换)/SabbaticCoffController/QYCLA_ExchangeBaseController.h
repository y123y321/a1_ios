
typedef NS_ENUM(NSInteger, YZEExchangeType) {
    
    YZEExchangeGift,  
    
    YZEExchangeShare, 
    
    YZEExchangeTechnician,
    YZEExchangeCoinToTechnician,
    YZEExchangeDotToTechnician
};

#import "QYCLA_DefaultPageController.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_ExchangeBaseController : QYCLA_DefaultPageController

@property (nonatomic, copy) void (^qyParm_updateHandler)(void);
@property (nonatomic, assign) YZEExchangeType qyParm_exchangeType;
@end

NS_ASSUME_NONNULL_END
