
typedef NS_ENUM(NSInteger, YZEMyWithdrawType) {
    YZEMyWithdrawGift,
    YZEMyWithdrawShare
};

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyWithdrawController : UIViewController

@property (nonatomic, assign) YZEMyWithdrawType type;
@property (nonatomic, copy) void (^ttvoice_sweet_newtt_withdrawSuccessHandler)(void);

@end

NS_ASSUME_NONNULL_END
