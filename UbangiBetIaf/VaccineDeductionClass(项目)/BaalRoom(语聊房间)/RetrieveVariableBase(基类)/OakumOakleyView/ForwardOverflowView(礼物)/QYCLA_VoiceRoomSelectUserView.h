
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomSelectUserView : UIView

@property(nonatomic, strong) NSArray *seatArr;

@property(nonatomic, copy) void (^clickUser)(NSInteger index);

@end

NS_ASSUME_NONNULL_END
