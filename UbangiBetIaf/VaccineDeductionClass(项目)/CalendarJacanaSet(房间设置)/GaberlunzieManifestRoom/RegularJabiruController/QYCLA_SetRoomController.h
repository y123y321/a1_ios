
#import "QYCLA_ImagePickerController.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseModel;
@interface QYCLA_SetRoomController : QYCLA_ImagePickerController
@property (nonatomic, assign) BOOL qyParm_donotPop;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
