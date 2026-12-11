
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_RadioBuyGuardView : UIView

- (void)qyFunc_setHostDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_hostModel room_id:(NSString *)room_id;

- (void)qyFunc_selectDeFaultGuardType:(YZEGuardType)qyParm_guardType;


@end

NS_ASSUME_NONNULL_END
