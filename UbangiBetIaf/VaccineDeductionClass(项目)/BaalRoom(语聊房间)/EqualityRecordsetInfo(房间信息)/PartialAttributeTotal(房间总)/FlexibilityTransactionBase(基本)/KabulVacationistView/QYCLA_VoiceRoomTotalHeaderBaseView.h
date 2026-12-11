
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomTotalHeaderBaseView : UIView

- (void)qyFunc_updateDetailWithTotal:(NSString *)qyParm_total;

- (void)qyFunc_updateDetailWithHour:(NSString *)qyParm_hour people:(NSString *)people;


- (void)qyFunc_updateShow:(BOOL)isHour;

@end

NS_ASSUME_NONNULL_END
