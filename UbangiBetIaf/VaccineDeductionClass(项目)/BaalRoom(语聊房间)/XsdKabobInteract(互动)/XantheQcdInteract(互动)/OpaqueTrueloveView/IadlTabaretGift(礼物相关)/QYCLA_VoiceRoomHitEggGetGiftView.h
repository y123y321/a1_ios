
#import "QYCLA_BigEventView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomHitEggGetGiftView : QYCLA_BigEventView
@property(nonatomic, copy) NSString *room_id;
//超级礼物1
- (void)qyFunc_showSuperGiftViewWithData:(NSDictionary *)data;
- (void)qyFunc_showAnimateWithData:(NSDictionary *)data;

@end

NS_ASSUME_NONNULL_END

