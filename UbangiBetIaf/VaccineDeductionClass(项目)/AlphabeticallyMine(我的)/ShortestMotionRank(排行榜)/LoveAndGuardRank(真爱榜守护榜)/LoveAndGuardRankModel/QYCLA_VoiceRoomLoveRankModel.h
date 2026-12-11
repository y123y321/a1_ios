//
//  QYCLA_VoiceRoomLoveRankModel.h
//  QYPUCT
//
//  Created by mac on 2023/9/22.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "QYCLA_VoiceRoomGuardRankModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomLoveRankModel : NSObject

@property (nonatomic, copy) NSString *gift_log_gift_name;
@property (nonatomic, copy) NSString *gift_log_gift_logo;

@property (nonatomic, copy) NSString *gift_log_user_id;
@property (nonatomic, copy) NSString *gift_log_create_time_text;

@property (nonatomic, strong) QYCLA_VoiceRoomGuardRankUserModel *get_user;
@property (nonatomic, copy) NSString *gift_log_get_user_id;
@property (nonatomic, copy) NSString *gift_log_gift_total_coin;
@property (nonatomic, copy) NSString *gift_log_create_time;
@property (nonatomic, strong) QYCLA_VoiceRoomGuardRankUserModel *user;

@end

NS_ASSUME_NONNULL_END
