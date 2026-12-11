
#import "QYCLA_InputMaskView.h"
#import "QYCLA_VoiceRoomBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomInputMaskView : QYCLA_InputMaskView


- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)qyFunc_atUserWithUser_id:(NSString *)user_id user_nickname:(NSString *)user_nickname;

@end

NS_ASSUME_NONNULL_END
