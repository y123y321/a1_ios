//
//  QYCLA_VoiceRoomGuardRankModel.h
//  QYPUCT
//
//  Created by mac on 2023/9/22.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>
@class QYCLA_VoiceRoomGuardRankUserModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomGuardRankModel : NSObject

@property (nonatomic, copy) NSString *gift_log_gift_name;
@property (nonatomic, copy) NSString *gift_log_gift_logo;

@property (nonatomic, copy) NSString *gift_log_user_id;
@property (nonatomic, copy) NSString *rank_score;
@property (nonatomic, strong) QYCLA_VoiceRoomGuardRankUserModel *get_user;
@property (nonatomic, copy) NSString *gift_log_get_user_id;
@property (nonatomic, strong) QYCLA_VoiceRoomGuardRankUserModel *user;

@property (nonatomic, assign)NSInteger rankIndex;
@end


@interface QYCLA_VoiceRoomGuardRankUserModel : NSObject

@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_avatar_frame;
@property (nonatomic, copy) NSString *user_nobility_flg;
@property (nonatomic, copy) NSString *user_charm_level;

@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, copy) NSString *user_rank_show_flg;

@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_written_off_flg;
@property (nonatomic, copy) NSString *user_nobility_level;

@property (nonatomic, copy) NSString *user_gender;



@end

NS_ASSUME_NONNULL_END
