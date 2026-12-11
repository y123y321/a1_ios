
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseModel;

@interface QYCLA_LiveFansMainView : UIView

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *baseModel;
- (void)qyFunc_setIconandId:(NSString *)avatar userid:(NSString *)userid;

- (void)qyFunc_setUpView;
- (void)qyFunc_showView;

@property(nonatomic, copy) void (^hideBlock)(void);

@end

NS_ASSUME_NONNULL_END
