
#import <UIKit/UIKit.h>
#import "HWPanModal.h"

typedef enum : NSUInteger {
    XZOrderPopViewTypeBoss,
    XZOrderPopViewTypeTrial,
    XZOrderPopViewTypeTrialCancel,
    XZOrderPopViewTypeBossCancel
} XZOrderPopViewType;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZOrderPopView : QYCLA_HWPanModalContentView

@property (copy, nonatomic) void(^qyParm_callBackTrial)(XZOrderPopViewType viewType);
@property (assign, nonatomic) XZOrderPopViewType viewType;

@end

NS_ASSUME_NONNULL_END
