



#import <UIKit/UIKit.h>

#import "QYCLA_VoiceRoomBaseUserModel.h"
#import "QYCLA_BaseGiftDetailModel.h"
NS_ASSUME_NONNULL_BEGIN

@class LassonCattleModel;

@interface QYCLA_VoiceRoomHitEggGetGiftModel : NSObject

@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel *fuser;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, strong) QYCLA_BaseGiftDetailModel *gift;
@property (nonatomic, assign) BOOL is_special;
@property (nonatomic, assign) BOOL isLucky;
@property (nonatomic, copy) NSString *msg;

@property (nonatomic, strong) LassonCattleModel *cattle_info;

@end

NS_ASSUME_NONNULL_END
