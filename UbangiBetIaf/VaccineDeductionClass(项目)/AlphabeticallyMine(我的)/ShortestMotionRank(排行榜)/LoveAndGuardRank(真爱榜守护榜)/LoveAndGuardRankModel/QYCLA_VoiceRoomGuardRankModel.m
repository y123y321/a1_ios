//
//  QYCLA_VoiceRoomGuardRankModel.m
//  QYPUCT
//
//  Created by mac on 2023/9/22.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_VoiceRoomGuardRankModel.h"

@implementation QYCLA_VoiceRoomGuardRankModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("get_user") : [QYCLA_VoiceRoomGuardRankUserModel class] , kHMD("user") : [QYCLA_VoiceRoomGuardRankUserModel class]};

}

@end

@implementation QYCLA_VoiceRoomGuardRankUserModel

@end
