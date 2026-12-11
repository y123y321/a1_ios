//
//Created by ESJsonFormatForMac on 25/05/11.
//

#import <Foundation/Foundation.h>

@class YZEPayWayModel,YZEPayWayListModel,YZEPayWayGoodListModel,YZEMyCoinComboModel;
@interface QYCLA_MyCoinModel : NSObject

@property (nonatomic, strong) QYCLA_UserModel *user;

@property (nonatomic, strong) NSArray *pay_way_list;

@end

@interface YZEPayWayListModel : NSObject

@property (nonatomic, copy) NSString *way_name;

@property (nonatomic, copy) NSString *way_id;

@property (nonatomic, copy) NSString *icon;

@property (nonatomic, copy) NSString *currency_symbol;

@property (nonatomic, copy) NSString *rate;

@property (nonatomic, strong) NSArray *goods_list;

@property (nonatomic, assign) BOOL isDefault;

@end

@interface YZEPayWayGoodListModel : NSObject

@property (nonatomic, assign) NSInteger ID;

@property (nonatomic, copy) NSString *diamond;

@property (nonatomic, copy) NSString *currency_symbol;

@property (nonatomic, copy) NSString *fee;

@property (nonatomic, assign) BOOL isSelect;

@end



@interface YZEMyCoinComboModel : NSObject

@property (nonatomic, copy) NSString *user_recharge_is_first;

@property (nonatomic, copy) NSString *user_recharge_tao_pay_url;

@property (nonatomic, copy) NSString *recharge_combo_fee;

@property (nonatomic, copy) NSString *apple_id;

@property (nonatomic, copy) NSString *recharge_combo_id;

@property (nonatomic, copy) NSString *first_reward_vip_day;

@property (nonatomic, copy) NSString *user_recharge_combo_lottery_num;

@property (nonatomic, copy) NSString *vip_reward_coin;

@property (nonatomic, copy) NSString *recharge_combo_coin;

@property (nonatomic, assign) BOOL isSelect;

@end

