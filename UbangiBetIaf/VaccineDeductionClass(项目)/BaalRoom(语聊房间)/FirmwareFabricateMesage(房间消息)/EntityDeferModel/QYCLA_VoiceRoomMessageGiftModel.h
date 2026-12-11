
#import "QYCLA_VoiceRoomMessageCommonModel.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomMessageGiftModel : QYCLA_VoiceRoomMessageCommonModel
@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel *fUser;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *gift_id;
@property (nonatomic, copy) NSString *gift_logo;
@property (nonatomic, copy) NSString *gift_coin;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *room_total_rich;

@property (nonatomic, copy) NSString *send_gift_text;
@property (nonatomic, copy) NSString *intimacy_relation;
@property (nonatomic, copy) NSString *reward_type;

@property (nonatomic, copy) NSString *combo_num;
@property (nonatomic, copy) NSString *treasure_category;

@property (nonatomic, copy) NSString *cattle_odds;
@property (nonatomic, copy) NSString *cattle_name;

@property (nonatomic, strong) NSArray <QYCLA_VoiceRoomMessageGiftModel *>*giftList;

@property (nonatomic, copy) NSString *msg;

@end

NS_ASSUME_NONNULL_END


