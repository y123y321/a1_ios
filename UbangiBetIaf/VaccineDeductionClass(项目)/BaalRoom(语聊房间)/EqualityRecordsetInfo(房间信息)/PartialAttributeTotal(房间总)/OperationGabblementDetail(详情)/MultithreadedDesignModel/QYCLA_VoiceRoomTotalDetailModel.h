



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface YZEMontnListModel :NSObject
@property (nonatomic , copy) NSString              * dot;
@property (nonatomic , assign) NSInteger              date_timestamp;

@end

@interface YZEVoiceRoomLiveMonthIncomeModel :NSObject
@property (nonatomic , assign) CGFloat              total_live_dot;
@property (nonatomic , copy) NSArray<YZEMontnListModel *>              * month_list;
@property (nonatomic , assign) CGFloat              today_live_dot;
@property (nonatomic , assign) NSInteger              today_live_duration;
@property (nonatomic , assign) NSInteger              yesterday_live_duration;
@property (nonatomic , assign) CGFloat              yesterday_live_dot;

@property (nonatomic , assign) CGFloat              month_total_dot;

@property (nonatomic , copy) NSString              * year_month;

@property (nonatomic , copy) NSString              * accomplish_day_number;
@property (nonatomic , copy) NSString              * online_day_number;


@end

@interface QYCLA_VoiceRoomTotalDetailModel : NSObject

@property (nonatomic, copy) NSString *create_time;
@property (nonatomic, copy) NSString *gift_name;
@property (nonatomic, copy) NSString *total_coin;

@end


@interface QYCLA_VoiceRoomTotalDetailHourModel : NSObject

@property (nonatomic, copy) NSString *room_stat_time;
@property (nonatomic, copy) NSString *room_stat_consume_coin;
@property (nonatomic, copy) NSString *room_stat_enter_user_count;
@property (nonatomic, copy) NSString *room_stat_new_consume_coin;
@property (nonatomic, copy) NSString *room_stat_old_consume_coin;
@property (nonatomic, copy) NSString *room_stat_new_user_count;
@property (nonatomic, copy) NSString *room_stat_old_user_count;

@end


NS_ASSUME_NONNULL_END
