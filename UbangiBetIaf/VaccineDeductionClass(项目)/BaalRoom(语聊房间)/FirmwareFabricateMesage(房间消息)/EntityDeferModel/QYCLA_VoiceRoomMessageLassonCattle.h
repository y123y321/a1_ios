//
//  QYCLA_VoiceRoomMessageSpgcetravel.h
//  QYPUCT
//
//  Created by panda on 13/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_VoiceRoomMessageCommonModel.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
#import "QYCLA_BaseGiftDetailModel.h"

NS_ASSUME_NONNULL_BEGIN
@class LassonCattleModel;

@interface QYCLA_VoiceRoomMessageLassonCattle : QYCLA_VoiceRoomMessageCommonModel
@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel *fuser;
@property (nonatomic, copy) NSString *msg;
@property (nonatomic, strong) NSArray *gift_list;
@property (nonatomic, copy) NSString *game_id;
@property (nonatomic, strong) LassonCattleModel *cattle_info;

@end

@interface LassonCattleModel : NSObject
@property (nonatomic, copy) NSString *cattle_odds;
@property (nonatomic, copy) NSString *cattle_name;

@end
NS_ASSUME_NONNULL_END
