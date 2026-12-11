
#import "QYCLA_ImagePickerController.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UserCertificationController : QYCLA_ImagePickerController

@property (nonatomic, copy) void (^qyParm_updateHandler)(void);

@property (nonatomic, assign) BOOL qyParm_isPlay;

@property (nonatomic, assign) BOOL isHidden;

@end

NS_ASSUME_NONNULL_END
