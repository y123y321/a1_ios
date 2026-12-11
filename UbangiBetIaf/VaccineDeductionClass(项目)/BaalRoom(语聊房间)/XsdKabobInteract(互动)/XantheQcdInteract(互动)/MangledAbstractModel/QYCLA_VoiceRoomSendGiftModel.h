



#import <Foundation/Foundation.h>
#import "QYCLA_VoiceRoomBaseUserModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomSendGiftModel : NSObject
@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel *fuser;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel *tuser;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *gift_id;
@property (nonatomic, copy) NSString *gift_name;
@property (nonatomic, copy) NSString *gift_logo;
@property (nonatomic, copy) NSString *gift_coin;
@property (nonatomic, copy) NSString *gift_number;
@property (nonatomic, copy) NSString *gift_source;
@property (nonatomic, copy) NSString *room_total_rich;
@property (nonatomic, copy) NSString *single_duration;

@property (nonatomic, copy) NSString *treasure_icon;
@property (nonatomic, copy) NSString *treasure_number;
@property (nonatomic, copy) NSString *treasure_name;
@property (nonatomic, copy) NSString *treasure_category;

@property (nonatomic, copy) NSString *send_gift_text;


@end

NS_ASSUME_NONNULL_END
