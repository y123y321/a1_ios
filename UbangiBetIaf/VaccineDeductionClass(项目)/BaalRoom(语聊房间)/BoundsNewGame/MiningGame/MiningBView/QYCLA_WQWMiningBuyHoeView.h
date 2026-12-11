
#import "QYCLA_WQWMiningShowBView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWMiningBuyHoeView : QYCLA_WQWMiningShowBView
@property(nonatomic, assign) BOOL isLeft;

- (instancetype)initWithPram:(BOOL)isDream :(BOOL)isLeft;


- (instancetype)initRecg:(BOOL)isDream;


@property (nonatomic, copy) void (^qyParm_exchangeSuccessHandler)(NSString *hoe_count);

@end

NS_ASSUME_NONNULL_END
