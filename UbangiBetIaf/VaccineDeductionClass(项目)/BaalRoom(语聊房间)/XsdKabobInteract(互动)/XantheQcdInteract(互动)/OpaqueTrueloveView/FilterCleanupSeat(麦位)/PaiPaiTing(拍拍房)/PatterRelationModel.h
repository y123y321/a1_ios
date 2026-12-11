//
//Created by ESJsonFormatForMac on 24/08/19.
//

#import <Foundation/Foundation.h>

@class PatterIntimateList,PatterCategory,PatterUsers;
@interface PatterRelationModel : NSObject

@property (nonatomic, strong) NSArray *users;

@property (nonatomic, strong) PatterIntimateList *intimate_list;

@end
@interface PatterIntimateList : NSObject

@property (nonatomic, copy) NSString *days;

@property (nonatomic, strong) NSArray *category;

@end

@interface PatterCategory : NSObject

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

@property (nonatomic, assign) BOOL selete;

@end

@interface PatterUsers : NSObject

@property (nonatomic, copy) NSString *user_id;

@property (nonatomic, copy) NSString *avatar;

@property (nonatomic, copy) NSString *nickname;

@end

