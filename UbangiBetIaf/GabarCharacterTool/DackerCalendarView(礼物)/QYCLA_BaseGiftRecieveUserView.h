
#define RECIEVE_USER_VIEW_HEIGHT kScaleWidth(58)

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BaseGiftRecieveUserView : UIView

@property (nonatomic, weak) CALayer *qyParm_lineLayer;

- (void)qyFunc_recieveUserWithUser_avatar:(NSString *)user_avatar user_nickname:(NSString *)user_nickname;


@end

NS_ASSUME_NONNULL_END
