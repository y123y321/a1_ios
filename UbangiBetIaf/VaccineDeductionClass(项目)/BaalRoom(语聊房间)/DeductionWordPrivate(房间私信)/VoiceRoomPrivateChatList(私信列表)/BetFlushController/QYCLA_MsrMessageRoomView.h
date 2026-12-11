
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MsrMessageRoomView : UIView

@property(nonatomic, copy) void (^clickCell)(NSString *unread);
@property(nonatomic, copy) void (^cleanUnread)(void);

@end

NS_ASSUME_NONNULL_END
