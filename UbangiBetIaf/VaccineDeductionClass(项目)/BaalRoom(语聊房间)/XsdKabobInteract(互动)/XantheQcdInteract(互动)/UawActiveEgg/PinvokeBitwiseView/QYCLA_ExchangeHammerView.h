
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_ExchangeHammerView : UIView

@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) void (^qyParm_exchangeSuccessHandler)(NSString *hammer_number);


- (void)qyFunc_singleHammerCoin:(NSString *)coin;

@end

NS_ASSUME_NONNULL_END
