
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class WNewGameGiftModel;
@interface WMiningDigModel :NSObject

@property (nonatomic , strong) NSDictionary              * progress_push_data;
@property (nonatomic , strong) NSDictionary              * gift_push_data;
@property (nonatomic , copy) NSArray<WNewGameGiftModel *>              * gift;
@property (nonatomic , assign) NSInteger              shovel_number;

@end


@interface WMiningRecordModel :NSObject

@property (nonatomic , copy) NSString              * number;
@property (nonatomic , copy) NSString              * create_time;
@property (nonatomic , copy) NSString              * type;
@property (nonatomic , copy) NSArray<WNewGameGiftModel *>              * gift_list;

@end



@interface WMiningSubInfoModel :NSObject

@property (nonatomic , assign) NSInteger              shovel_num;
@property (nonatomic , assign) NSInteger              mining_value_config;
@property (nonatomic , assign) NSInteger              shovel_unit_price;
@property (nonatomic , assign) NSInteger              progress;
@end

@interface WMiningInfoModel :NSObject
@property (nonatomic , strong) WMiningSubInfoModel              * mining_lucky;
@property (nonatomic , strong) WMiningSubInfoModel              * mining_dream;
@property (nonatomic , copy) NSString              * notice_gift_flg;
@property (nonatomic , copy) NSString              * current_mining;
@property (nonatomic , copy) NSString              * mining_rule_url;
@property (nonatomic , assign) NSInteger              user_coin;
@property (nonatomic , copy) NSString              * notify_group_id;


@end

@interface WNewGameGiftModel :NSObject
@property (nonatomic , copy) NSString              * gift_source;
@property (nonatomic , copy) NSString              * gift_name;
@property (nonatomic , copy) NSString              * gift_logo;
@property (nonatomic , copy) NSString              * gift_id;
@property (nonatomic , copy) NSString              * gift_coin;
@property (nonatomic , copy) NSString              * gift_number;
@property (nonatomic , copy) NSString              * count;

@property (nonatomic , copy) NSString              * own_material;
@property (nonatomic , copy) NSString              * need_numbers;


@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_avatar;


@property (nonatomic , copy) NSString              * value;
@property (nonatomic , copy) NSString              * key;
@end

@interface WAlchemyItems :NSObject
@property (nonatomic , strong) WNewGameGiftModel              * alchemy_gift_setting_gift;
@property (nonatomic , copy) NSArray<WNewGameGiftModel *>              * alchemy_gift_setting_content;
@property (nonatomic , copy) NSString              * alchemy_gift_setting_id;
@property (nonatomic , assign) BOOL              have_qualification;
@property (nonatomic , copy) NSString              * alchemy_gift_setting_consumables_numbers;
@property (nonatomic , copy) NSString              * success_rate;



@property(nonatomic, assign) BOOL selected;
@property(nonatomic, assign) BOOL isNull;

@end

@interface WAlchemyRecordModel :NSObject

@property (nonatomic , copy) NSString              * alchemy_gift_synthesis_record_gift_id;
@property (nonatomic , copy) NSString              * alchemy_gift_synthesis_record_createtime;
@property (nonatomic , strong) WNewGameGiftModel              * gift_info;
@property (nonatomic , copy) NSString              * alchemy_alchemy_gift_synthesis_record_gift_number;
@property (nonatomic , copy) NSString              * alchemy_gift_synthesis_record_operate_type;
@property (nonatomic , copy) NSString              * alchemy_gift_synthesis_record_type;
@end


@interface QYCLA_WQWNewGameModel : NSObject

@end

NS_ASSUME_NONNULL_END
