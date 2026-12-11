
#import "QYCLA_ImagePickerController.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNPublishZoneController : QYCLA_ImagePickerController

@property (nonatomic, copy) NSString *qyParm_tags;
@property (nonatomic, copy) void (^qyParm_publishSuccessHandler)(void);
@end

NS_ASSUME_NONNULL_END
