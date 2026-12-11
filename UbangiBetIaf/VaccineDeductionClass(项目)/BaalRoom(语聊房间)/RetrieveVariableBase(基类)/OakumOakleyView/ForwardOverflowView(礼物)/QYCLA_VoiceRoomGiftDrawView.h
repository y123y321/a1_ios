
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@protocol YZEVoiceRoomGiftDrawViewDelegate <NSObject>

- (void)qyFunc_giftDrawViewDrawCount:(NSInteger)qyParm_giftCount;


@end

@interface QYCLA_VoiceRoomGiftDrawView : UIView


- (void)qyFunc_showView;







@property (nonatomic, copy) void (^qyParm_hideViewHandler)(void);

@property (nonatomic, copy) NSString *qyParm_select_gift_id;
@property (nonatomic, copy) NSString *qyParm_select_user_id;
- (void)qyFunc_updateSelectUserID:(NSString *)user_id;


@property (nonatomic, copy) NSString *user_id;
- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel user_id:(NSString *)user_id;
- (void)qyFunc_recieveUserWithUser_avatar:(NSString *)user_avatar user_nickname:(NSString *)user_nickname;
@end

NS_ASSUME_NONNULL_END
