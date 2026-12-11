//
//Created by ESJsonFormatForMac on 24/11/23.
//

#import <Foundation/Foundation.h>

@class CapsuleToysStartResult;
@interface PlayEggRecode : NSObject

@property (nonatomic, copy) NSString *capsule_toys_start_time;

@property (nonatomic, strong) NSArray *capsule_toys_start_result;

@property (nonatomic, copy) NSString *capsule_toys_start_coupon;

@property (nonatomic, copy) NSString *capsule_toys_start_category;

@property (nonatomic, copy) NSString *category;

@property (nonatomic, copy) NSString *show_time;

@end
@interface CapsuleToysStartResult : NSObject

@property (nonatomic, copy) NSString *user_capsule_toys_category;

@property (nonatomic, assign) NSInteger index;

@property (nonatomic, copy) NSString *user_capsule_toys_id;

@property (nonatomic, copy) NSString *user_capsule_toys_extra_name;

@property (nonatomic, copy) NSString *user_capsule_toys_extra_icon;

@property (nonatomic, copy) NSString *user_capsule_toys_open_flg;

@property (nonatomic, copy) NSString *user_capsule_toys_log_id;

@property (nonatomic, copy) NSString *user_capsule_toys_extra_number;

@property (nonatomic, copy) NSString *user_capsule_toys_create_time;

@property (nonatomic, copy) NSString *user_capsule_toys_sort;

@property (nonatomic, copy) NSString *user_capsule_toys_extra_id;

@property (nonatomic, copy) NSString *detail_word;

@property (nonatomic, copy) NSString *user_capsule_toys_user_id;

@property (nonatomic, copy) NSString *user_capsule_toys_update_time;

@property (nonatomic, copy) NSString *user_capsule_toys_extra_category;

@end

