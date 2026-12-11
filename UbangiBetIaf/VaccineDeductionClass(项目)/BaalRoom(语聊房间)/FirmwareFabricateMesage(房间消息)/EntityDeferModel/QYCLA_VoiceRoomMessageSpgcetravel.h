//
//  QYCLA_VoiceRoomMessageSpgcetravel.h
//  QYPUCT
//
//  Created by panda on 13/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_VoiceRoomMessageCommonModel.h"

NS_ASSUME_NONNULL_BEGIN
@class SpgcetravelModel;
@interface QYCLA_VoiceRoomMessageSpgcetravel : QYCLA_VoiceRoomMessageCommonModel
@property (nonatomic, copy) NSString *game_name;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, strong) NSArray *gift_info;

@end

@interface SpgcetravelModel : NSObject
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *num;
@property (nonatomic, copy) NSString *price;

@end
NS_ASSUME_NONNULL_END
