
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomFunctionMoreView : UIView


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)set_voice_stop:(BOOL)status;
- (void)set_mic_stop:(BOOL)status;

@end

NS_ASSUME_NONNULL_END
