//
//  QYCLA_LiveJungleBagModel.h
//  QYPUCT
//
//  Created by wqw on 2022/4/21.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN


@interface QYCLA_JungleGiftDetailModel : NSObject

@property (nonatomic , copy) NSString              * gift_coin;
@property (nonatomic , copy) NSString              * gift_name;
@property (nonatomic , copy) NSString              * gift_number;
@property (nonatomic , copy) NSString              * gift_id;
@property (nonatomic , copy) NSString              * gift_logo;


@property (nonatomic , copy) NSString              * rate;
@property (nonatomic , assign) NSInteger              star_num;

@end

@interface QYCLA_JungleBagLogModel : NSObject

@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSArray<QYCLA_JungleGiftDetailModel *>              * user_jungle_star_log_detail;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_jungle_star_log_times;
@property (nonatomic , copy) NSString              * user_jungle_star_log_create_time;
@end


@interface QYCLA_JungleBagConfigModel :NSObject

@property (nonatomic , copy) NSString              * rule_url;
@property (nonatomic , assign) NSInteger              bag_price;
@property (nonatomic , assign) NSInteger              jungle_star_num;

/// 累计
@property (nonatomic , assign) NSInteger              total_star_num;


@property (nonatomic , copy) NSArray<QYCLA_JungleGiftDetailModel *>              * pool_conf;
@property (nonatomic , copy) NSArray<QYCLA_JungleGiftDetailModel *>              * exchange_conf;
@end

@interface QYCLA_LiveJungleBagModel : NSObject

@end

NS_ASSUME_NONNULL_END
