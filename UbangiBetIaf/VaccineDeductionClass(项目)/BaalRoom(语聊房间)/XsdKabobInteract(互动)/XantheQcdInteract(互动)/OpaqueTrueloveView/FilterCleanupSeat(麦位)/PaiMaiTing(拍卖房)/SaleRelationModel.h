//
//Created by ESJsonFormatForMac on 24/11/02.
//

#import <Foundation/Foundation.h>

@class IntimacyDays,IntimacyCategorys;
@interface SaleRelationModel : NSObject

@property (nonatomic, copy) NSString *room_step;

@property (nonatomic, strong) NSArray *intimacy_categorys;


@property (nonatomic, copy) NSString *room_id;

@property (nonatomic, copy) NSString *msg;

@end
@interface IntimacyDays : NSObject

@property (nonatomic, copy) NSString *max_price;

@property (nonatomic, copy) NSString *min_price;

@property (nonatomic, copy) NSString *days;

@property (nonatomic, copy) NSString *intimacy_category_id;

@property (nonatomic, copy) NSString *status;

@property (nonatomic, copy) NSString *updatetime;

@property (nonatomic, copy) NSString *createtime;

@property (nonatomic, assign) BOOL seleted;

@end

@interface IntimacyCategorys : NSObject

@property (nonatomic, copy) NSString *intimacy_category_icon_3;

@property (nonatomic, copy) NSString *intimacy_category_name;

@property (nonatomic, copy) NSString *intimacy_category_space_bg;

@property (nonatomic, copy) NSString *intimacy_category_intimacy_sort;

@property (nonatomic, copy) NSString *intimacy_category_update_time;

@property (nonatomic, copy) NSString *intimacy_category_avatar;

@property (nonatomic, copy) NSString *intimacy_category_seat_url;

@property (nonatomic, copy) NSString *intimacy_category_icon_1;

@property (nonatomic, copy) NSString *intimacy_category_num;

@property (nonatomic, copy) NSString *intimacy_category_enter_room_url;

@property (nonatomic, copy) NSString *intimacy_category_text_color;

@property (nonatomic, copy) NSString *intimacy_category_split_coin;

@property (nonatomic, copy) NSString *intimacy_category_id;

@property (nonatomic, copy) NSString *intimacy_category_price;

@property (nonatomic, copy) NSString *intimacy_category_create_time;

@property (nonatomic, copy) NSString *intimacy_category_bg_color;

@property (nonatomic, copy) NSString *intimacy_category_gender;

@property (nonatomic, copy) NSString *intimacy_category_icon_2;

@property (nonatomic, copy) NSString *intimacy_category_declaration;

@property (nonatomic, copy) NSString *intimacy_category_status;

@property (nonatomic, strong)  NSArray *intimacy_days;

@property (nonatomic, assign) BOOL seleted;

@property (nonatomic, assign) BOOL disable;

@end

