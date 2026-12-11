
#import "QYCLA_WQWRotaryShowBView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWRotaryExcGiftView : QYCLA_WQWRotaryShowBView

- (instancetype)initExc:(BOOL)isGift;

- (void)setExcBlock:(void (^)(void)) yue:(NSString *)coin;

@end

NS_ASSUME_NONNULL_END
