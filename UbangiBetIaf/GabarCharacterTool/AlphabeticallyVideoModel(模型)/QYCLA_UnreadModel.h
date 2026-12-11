



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UnreadModel : NSObject





@property (nonatomic, assign) NSInteger system_message_unread;
@property (nonatomic, assign) NSInteger system_notify_unread;
@property (nonatomic, assign) NSInteger dynamic_message_unread;
@property (nonatomic, assign) NSInteger follow_unread;
@property (nonatomic, assign) NSInteger posts_unread;
@property (nonatomic, assign) NSInteger service_unread;
@property (nonatomic, assign) NSInteger stranger_msg_unread_num;



@property (nonatomic, assign) NSInteger order_demand_unread;

@property (nonatomic, copy) NSString *order_demand_last_time;
@property (nonatomic, copy) NSString *order_demand_last_content;

@property (nonatomic, copy) NSString *dynamic_message_last_content;
@property (nonatomic, copy) NSString *dynamic_message_last_time;

@property (nonatomic, copy) NSString *system_message_last_content;
@property (nonatomic, copy) NSString *system_message_last_time;

@property (nonatomic, copy) NSString *system_notify_last_content;
@property (nonatomic, copy) NSString *system_notify_last_time;


@end

NS_ASSUME_NONNULL_END
