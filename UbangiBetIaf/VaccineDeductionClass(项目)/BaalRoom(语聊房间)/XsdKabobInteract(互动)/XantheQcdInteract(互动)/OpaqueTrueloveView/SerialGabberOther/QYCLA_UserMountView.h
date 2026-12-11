
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseUserModel;
@interface QYCLA_UserMountView : UIView

- (void)qyFunc_addNewEnterWithUserInfo:(QYCLA_VoiceRoomBaseUserModel *)userInfo;

- (void)qyFunc_startAnimation ;

@end

NS_ASSUME_NONNULL_END
