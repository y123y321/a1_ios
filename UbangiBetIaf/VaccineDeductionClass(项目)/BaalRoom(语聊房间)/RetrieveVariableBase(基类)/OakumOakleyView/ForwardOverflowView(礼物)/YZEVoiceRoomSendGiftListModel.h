//
//  YZEVoiceRoomSendGiftListModel.h
//  QYPUCT
//
//  Created by panda on 3/4/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "QYCLA_VoiceRoomSendGiftListView.h"
NS_ASSUME_NONNULL_BEGIN

@interface YZEVoiceRoomSendGiftListModel : NSObject
@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, copy) NSString *seat_number;
@property (nonatomic, assign) YZEVoiceRoomSendUserType qyParm_userType;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_id;
@end

NS_ASSUME_NONNULL_END
