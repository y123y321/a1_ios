

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN






@interface YZETitleOfNobilityIconModel: NSObject
@property (nonatomic ,copy)NSString * nobility_rule_subtitle;
@property (nonatomic ,copy)NSString * show_flg;
@property (nonatomic ,copy)NSString * show_img;
@property (nonatomic ,copy)NSString * nobility_rule_id;
@property (nonatomic ,copy)NSString * nobility_rule_name;
@property (nonatomic ,copy)NSString *nobility_rule_show_img;
@end


@interface YZETitleOfNobilityDetailModel: NSObject
@property (nonatomic ,copy)NSString * invalid_word;
@property (nonatomic ,copy)NSString * nobility_name;
@property (nonatomic ,copy)NSString * top_subtitle;
@property (nonatomic ,copy)NSString * title_prefix;
@property (nonatomic ,assign)NSInteger  activity_rule_number;
@property (nonatomic ,copy)NSString * top_word;
@property (nonatomic ,copy)NSString * level_exp;
@property (nonatomic ,copy)NSString * title_rich_exp;
@property (nonatomic ,copy)NSString * nobility_level;
@property (nonatomic ,assign)NSInteger  all_rule_number;
@property (nonatomic ,copy)NSArray<YZETitleOfNobilityIconModel *> * rule;
@property (nonatomic ,copy)NSString * nobility_show_img;
@property (nonatomic ,copy)NSString * title_show_status;
@property (nonatomic ,copy)NSString * nobility_svga;

@property (nonatomic ,copy)NSString * progress_left_nobility_name;
@property (nonatomic ,copy)NSString * progress_right_level_exp;
@property (nonatomic ,copy)NSString * progress_right_nobility_name;
@property (nonatomic ,copy)NSString * progress_left_level_exp;
@end


@interface YZETitleOfNobilityMainModel: NSObject
@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * user_rich_exp;
@property (nonatomic ,copy)NSString * rule_href;
@property (nonatomic ,copy)NSString * current_level_exp;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * current_nobility_name;
@property (nonatomic ,copy)NSArray<YZETitleOfNobilityDetailModel *> * list;
@property (nonatomic ,copy)NSString * current_nobility_level;
@end

@interface QYCLA_TitleOfNobilityBaseModel : NSObject

@end

@interface XZPushNobiltyModel : NSObject

@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * nobility_level_up_notify_source;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * nobility_name;
@property (nonatomic ,copy)NSString * nobility_show_img;

@end

NS_ASSUME_NONNULL_END
