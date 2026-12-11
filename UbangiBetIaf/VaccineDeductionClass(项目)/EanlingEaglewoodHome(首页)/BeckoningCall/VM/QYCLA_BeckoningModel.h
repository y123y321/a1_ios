//
//  QYCLA_BeckoningModel.h
//  QYPUCT
//
//  Created by wqw on 2022/3/30.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XdlmCardPirceModel : NSObject

//@property (nonatomic , assign) NSInteger              price;
//@property (nonatomic , assign) NSInteger              discounts_price;
@property (nonatomic , copy) NSString              * discounts_date;
@property (nonatomic , copy) NSString              * price;
@property (nonatomic , copy) NSString              * discounts_price;
@end

@interface QYCLA_XdlmCardConfigModel : NSObject

@property (nonatomic , copy) NSString              * group_prefix;
@property (nonatomic , assign) NSInteger              match_countdown1;
@property (nonatomic , assign) NSInteger              auto_end_countdown2;
@property (nonatomic , assign) NSInteger              auto_end_countdown1;
@property (nonatomic , copy) NSArray<QYCLA_XdlmCardPirceModel *>              * price;
@property (nonatomic , copy) NSString              * rule_url;
@property (nonatomic , assign) NSInteger              end_remind_countdown;
@property (nonatomic , assign) NSInteger              match_countdown2;
@property (nonatomic , assign) NSInteger              call_countdown;


@property(nonatomic, strong) NSString *order_type;
@end

@interface QYCLA_XdlmCardOrderModel : NSObject

@property (nonatomic , assign) NSInteger              status;
@property (nonatomic , copy) NSString              * user_number;
@property (nonatomic , copy) NSString              * order_type;
@property (nonatomic , copy) NSString              * accompany_type;
@property (nonatomic , assign) NSInteger              countdown;
@property (nonatomic , copy) NSString              * skill_name;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * skill_unit;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * order_center_id;
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * accept_status;
@property (nonatomic , copy) NSString              * release_order_id;
@property (nonatomic , copy) NSString              * user_gender;
@property (nonatomic , copy) NSString              * order_coin;

@end

@interface QYCLA_XdlmCardModel : NSObject

@property (nonatomic , copy) NSString              * heartbeat_card_sound_tag;
@property (nonatomic , copy) NSString              * heartbeat_card_img;
@property (nonatomic , copy) NSString              * heartbeat_card_duration;
@property (nonatomic , copy) NSString              * heartbeat_card_word;
@property (nonatomic , copy) NSString              * heartbeat_card_sound_img;
@property (nonatomic , copy) NSString              * heartbeat_card_audio;
@property (nonatomic , copy) NSString              * heartbeat_card_id;

@property(nonatomic, assign) BOOL isSelect;

@end

@interface QYCLA_BeckoningModel : NSObject

@end

NS_ASSUME_NONNULL_END
