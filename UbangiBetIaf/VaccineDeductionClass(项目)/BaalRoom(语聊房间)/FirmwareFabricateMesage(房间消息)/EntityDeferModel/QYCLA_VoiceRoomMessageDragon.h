//
//  QYCLA_VoiceRoomMessageSpgcetravel.h
//  QYPUCT
//
//  Created by panda on 13/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_VoiceRoomMessageCommonModel.h"

NS_ASSUME_NONNULL_BEGIN
@class DragonModel,DragonGiftModel;

@interface QYCLA_VoiceRoomMessageDragon : QYCLA_VoiceRoomMessageCommonModel
@property (nonatomic, copy) NSString *game_name;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, strong) DragonGiftModel *gift_info;

@end


@interface DragonGiftModel : NSObject
@property (nonatomic, copy) NSString *bouns;

@property (nonatomic, strong) NSArray *gifts;

@end

@interface DragonModel : NSObject
@property (nonatomic, copy) NSString *gift_name;
@property (nonatomic, copy) NSString *gift_num;
@property (nonatomic, copy) NSString *gift_logo;
@property (nonatomic, copy) NSString *gift_id;
@property (nonatomic, copy) NSString *gift_coin;

@end
NS_ASSUME_NONNULL_END
