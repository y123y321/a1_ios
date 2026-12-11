

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class XZOrderSkillPriceModel;

typedef NS_ENUM(NSUInteger, XZOrderStatus) {
    OrderStatusWaitPay = 0,
    OrderStatusWaitUp = 1, 
    OrderStatusWaitService,
    OrderStatusGet,
    OrderStatusUserWaitUp,
    OrderStatusWaitEvaluation,
    OrderStatusCarry,
    OrderStatusCancel,
    OrderStatusRefuse,
    OrderStatusRefunding,
    OrderStatusPlayCancel,
    OrderStatusAppeal,
    OrderStatusTurndown,
    OrderStatusStartEarly,
    OrderStatusRefundCompleted,
};

@interface QYCLA_OrderModel : NSObject






@property (copy, nonatomic) NSString *duration_desc;

@property (assign, nonatomic) NSInteger order_status;

@property (copy, nonatomic) NSString *order_start_time;

@property (copy, nonatomic) NSString *order_id;

@property (copy, nonatomic) NSString *order_statusText;

@property (copy, nonatomic) NSString *order_count_down_duration;

@property (copy, nonatomic) NSString *user_nickname;

@property (copy, nonatomic) NSString *user_number;
@property (copy, nonatomic) NSString *technician_skill_tags;
@property (copy, nonatomic) NSString *technician_id;

@property (copy, nonatomic) NSString *skill_name;

@property (copy, nonatomic) NSString *skill_id;

@property (copy, nonatomic) NSString *skill_icon;

@property (copy, nonatomic) NSString *skill_single_unit;
@property (copy, nonatomic) NSString *order_skill_unit;
@property (copy, nonatomic) NSString *order_accompany_type;

@property (copy, nonatomic) NSString *order_coin;

@property (copy, nonatomic) NSString *order_dot;
@property (copy, nonatomic) NSString *order_get_dot;

@property (copy, nonatomic) NSString *order_count;

@property (copy, nonatomic) NSString *finish_count;

@property (copy, nonatomic) NSString *order_single_coin;

@property (copy, nonatomic) NSString *order_appointment_time;

@property (copy, nonatomic) NSString *order_number;
@property (copy, nonatomic) NSString *order_update_time;
@property (copy, nonatomic) NSString *order_create_time;
@property (copy, nonatomic) NSString *refund_update_time;
@property (copy, nonatomic) NSString *order_finish_time;

@property (copy, nonatomic) NSString *refund_status;
@property (copy, nonatomic) NSString *refund_remark;
@property (copy, nonatomic) NSString *refund_category;
@property (copy, nonatomic) NSString *refund_reason;
@property (copy, nonatomic) NSString *refund_coin;
@property (copy, nonatomic) NSString *refund_refuse_reason;

@property (copy, nonatomic) NSString *refund_refuse_remark;

@property (copy, nonatomic) NSString *user_rich_level;
@property (copy, nonatomic) NSString *user_charm_level;
@property (copy, nonatomic) NSString *user_nobility_source;
@property (copy, nonatomic) NSString *user_gender;

@property (copy, nonatomic) NSString *technician_open_flg;
@property (copy, nonatomic) NSString *technician_check_status;
@property (copy, nonatomic) NSString *technician_user_top_flg;

@property (copy, nonatomic) NSString *technician_coin;

@property (copy, nonatomic) NSString *order_phone;
@property (copy, nonatomic) NSString *order_remark;


@property (copy, nonatomic) NSString *technician_receive_flg;






@property (copy, nonatomic) NSString *user_id;
@property (copy, nonatomic) NSString *user_avatar;
@property (copy, nonatomic) NSString *rigthTitle;
@property (copy, nonatomic) NSString *item_total_coin;
@property (copy, nonatomic) NSString *item_total_dot;

@property (copy, nonatomic) NSString *finish_order_number;

@property (assign, nonatomic) BOOL isSettingSkill;

@property (assign, nonatomic) BOOL isSeleted;




@property (nonatomic, copy) NSString *order_cancel_desc;





@property (nonatomic, copy) NSString *order_finish_coin;




@property (nonatomic, copy) NSString *order_count_down_flg;






- (NSString *)getStatusText:(NSInteger)order_status isPay:(BOOL)ispay;
- (NSString *)getTkStatus:(NSInteger)status ispay:(BOOL)isPay;
- (NSArray <NSString *>*)getBottomTitleWithType:(NSInteger)type;
- (NSArray<NSDictionary *> *)getListTitleWithType:(NSInteger)type;
- (NSInteger)getType;
- (BOOL)isShowDetail;
- (BOOL)isShowHeader;
- (BOOL)isTk;
- (NSString *)getTimeTip;
@property (assign, nonatomic) BOOL isPay;
- (NSArray *)getCardInfo;
- (NSInteger)getCardHegith;
- (NSInteger)getrefund_InfoHegith;
- (NSString *)getInfo;



@property (nonatomic, strong) NSArray <XZOrderSkillPriceModel *> *skill_price;
@property (nonatomic, strong) NSArray <NSDictionary *> *skill_unit;
@property (nonatomic, strong) NSArray <NSDictionary *> *accompany_type;

@end


@interface XZOrderSkillPriceModel : NSObject




@property (nonatomic, copy) NSString *skill_price_id;



@property (nonatomic, copy) NSString *skill_unit_id;



@property (nonatomic, copy) NSString *skill_price;



@property (nonatomic, copy) NSString *accompany_type;

@property (nonatomic, copy) NSString *accompany_type_en;

@property (nonatomic, copy) NSString *min_price;

@property (nonatomic, copy) NSString *skill_id;

@property (nonatomic, strong) NSArray <XZOrderSkillPriceModel *> *accompany_duration;

@property (nonatomic, copy) NSString *selected;

@property (nonatomic, copy) NSString *skill_unit_name;
@property (assign, nonatomic) BOOL isSeleted;
@end



NS_ASSUME_NONNULL_END
