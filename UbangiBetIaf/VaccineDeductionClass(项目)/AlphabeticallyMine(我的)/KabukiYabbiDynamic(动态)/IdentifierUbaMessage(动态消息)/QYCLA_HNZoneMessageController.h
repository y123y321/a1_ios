
#import "QYCLA_DefaultPageController.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneMessageController : QYCLA_DefaultPageController

@property (nonatomic, copy) void (^qyParm_updateUnreadHandler)(NSInteger readCount);

@end

NS_ASSUME_NONNULL_END
