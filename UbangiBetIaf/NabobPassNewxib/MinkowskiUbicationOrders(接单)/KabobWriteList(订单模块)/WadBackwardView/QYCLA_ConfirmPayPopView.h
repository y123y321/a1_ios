
#import <UIKit/UIKit.h>
#import "HWPanModal.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_ConfirmPayPopView : QYCLA_HWPanModalContentView

- (instancetype)initChangeCoin:(BOOL)isChange;

@property (strong, nonatomic) void(^sumBitAciton)();


@property (copy, nonatomic) NSString *coinName;

@end

NS_ASSUME_NONNULL_END
