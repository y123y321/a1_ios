//
//  LeveLModel.h
//  QYPUCT
//
//  Created by panda on 13/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class OrnamentsModel;

@interface LeveLModel : NSObject
@property (nonatomic, copy) NSString *effect_icon;
@property (nonatomic, copy) NSString *intimacy;
@property (nonatomic, copy) NSString *level;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *effect_resource;
@property (nonatomic, copy) NSString *icon;
@property (nonatomic, copy) NSString *intimacy_category_id;
@property (nonatomic, strong) NSArray *ornaments;

@end

@interface OrnamentsModel : NSObject
@property (nonatomic, copy) NSString *ornament_9patch;
@property (nonatomic, copy) NSString *ornament_effective_day;
@property (nonatomic, copy) NSString *ornament_sale_score;
@property (nonatomic, copy) NSString *ornament_get_desc;
@property (nonatomic, copy) NSString *ornament_examine_market_id;
@property (nonatomic, copy) NSString *ornament_mp4_source;
@property (nonatomic, copy) NSString *ornament_svga_source;
@property (nonatomic, copy) NSString *ornament_main_id;
@property (nonatomic, copy) NSString *ornament_sale_number;
@property (nonatomic, copy) NSString *ornament_config_id;
@property (nonatomic, copy) NSString *ornament_create_time;
@property (nonatomic, copy) NSString *ornament_sort;
@property (nonatomic, copy) NSString *ornament_sale_coin;
@property (nonatomic, copy) NSString *ornament_activity_img;
@property (nonatomic, copy) NSString *ornament_extra;
@property (nonatomic, copy) NSString *ornament_buy_category;
@property (nonatomic, copy) NSString *ornament_name;
@property (nonatomic, copy) NSString *ornament_static_img;

@property (nonatomic, copy) NSString *ornament_sale_flg;
@property (nonatomic, copy) NSString *ornament_category;
@property (nonatomic, copy) NSString *ornament_source;
@property (nonatomic, copy) NSString *ornament_id;
@property (nonatomic, copy) NSString *ornament_update_time;
@property (nonatomic, copy) NSString *level;

@end
NS_ASSUME_NONNULL_END
