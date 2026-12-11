
#import "QYCLA_HotChatController.h"
#import "QYCLA_HotChatInputController.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZRoomHotChatVC : QYCLA_HotChatController

- (void)qyFunc_hideView;

@property (copy, nonatomic) void(^qyParm_changeH)(CGFloat hegiht,QYCLA_HotChatInputController *inputView);

@end

NS_ASSUME_NONNULL_END
