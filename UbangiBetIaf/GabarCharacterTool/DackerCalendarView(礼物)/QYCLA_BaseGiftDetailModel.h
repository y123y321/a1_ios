



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_BaseGiftDetailModel;
@interface GiftCoordinateModel : NSObject

@property (assign, nonatomic) BOOL isShow;  
@property(nonatomic,strong) NSMutableArray<GiftCoordinateModel *> *pointArr;

@property (assign, nonatomic) CGPoint point;
@property (nonatomic, strong) QYCLA_BaseGiftDetailModel *giftDetailModel;

@property(nonatomic,strong) NSMutableArray<CALayer *> *imgLayerArr;

@property (assign, nonatomic) CGFloat x;
@property (assign, nonatomic) CGFloat y;
@property (assign, nonatomic) CGFloat w;
@property (assign, nonatomic) CGFloat h;

@property (nonatomic, strong) QYCLA_BaseGiftDetailModel *model;
@end

@interface QYCLA_BaseGiftDetailModel : NSObject
@property (nonatomic, copy) NSString *user_nickname;

@property (nonatomic, copy) NSString *knapsack_item_id;
@property (nonatomic, assign) NSInteger single_duration;
@property (nonatomic, copy) NSString *gift_name;;
@property (nonatomic, copy) NSString *gift_coin;;
@property (nonatomic, copy) NSString *gift_detail;;
@property (nonatomic, copy) NSString *gift_source;;

@property (nonatomic, copy) NSString *gift_mp4_source;;
@property (nonatomic, assign) BOOL isMoney;


@property (nonatomic, copy) NSString *gift_id;;
@property (nonatomic, copy) NSString *gift_logo;;
@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, copy) NSString *gift_number;
@property (nonatomic, copy) NSString *charm_exp;
@property (nonatomic, copy) NSString *rich_exp;
@property (nonatomic, copy) NSString *gift_buy_category;
@property (nonatomic, copy) NSString *gift_score;

@property (nonatomic, copy) NSString *nobility_name;
@property (nonatomic, copy) NSString *nobility_show_flg;
@property (nonatomic, copy) NSString *nobility_flg;

//宝箱折扣
///剩余折扣数量
@property (nonatomic, copy) NSString *remaining_discount_count;
///折扣比例
@property (nonatomic, copy) NSString *discount_ratio_num;
///折扣开始时间
@property (nonatomic, copy) NSString *cycle_start_time;
/// 折扣结束时间
@property (nonatomic, copy) NSString *cycle_end_time;


@property (nonatomic, copy) NSString *from_user_name;
@property (nonatomic, copy) NSString *from_user_avatar;
@property (nonatomic, copy) NSString *to_user_avatar;
@property (nonatomic, copy) NSString *to_user_name;

@property (nonatomic, copy) NSString *gift_fans_group_level;
@property (nonatomic, copy) NSString *fans_group_user_level;

@property (nonatomic, copy) NSString *gift_love_wall_flg;
@property (nonatomic, copy) NSString *gift_love_wall_show_hour;

@property (nonatomic, copy) NSString *gift_draw_flg;
@property (nonatomic, copy) NSString *week_gift_flg;
@property (nonatomic, copy) NSString *gift_all_room_scroll_flg;
@property (nonatomic, copy) NSString *gift_activity_flg;
@property (nonatomic, copy) NSString *user_title_flg;
@property (nonatomic, copy) NSString *gift_magical_decr_heart_value_flg;

@property (nonatomic, copy) NSString *gift_return_site_flg;


@property (nonatomic, copy) NSString *gift_magical_source;

@property (nonatomic, strong) NSDictionary *data;

@property (nonatomic, copy) NSString *goods_category;
@property (nonatomic, copy) NSString *title_show;
@property (nonatomic, copy) NSString *title_rule_url;
@property (nonatomic, copy) NSString *title_gift_logo;



@property(nonatomic,strong) NSMutableArray<GiftCoordinateModel *> *pointArr;


@property (nonatomic, copy) NSString *nameplate_level;
@property (nonatomic, copy) NSString *current_level;
@property (nonatomic, copy) NSString *fans_num;
@property (nonatomic, assign) BOOL isJoinsvga;
@property (nonatomic, assign) BOOL isUpgrade;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_id;

@property (nonatomic, copy) NSString *knapsack_category;


@end

NS_ASSUME_NONNULL_END
