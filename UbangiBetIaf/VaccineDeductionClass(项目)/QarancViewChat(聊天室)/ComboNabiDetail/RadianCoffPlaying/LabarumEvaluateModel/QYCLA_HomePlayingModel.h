

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HomePlayingModel : NSObject

@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * light_show_name;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * user_birth;
@property (nonatomic ,copy)NSString * user_gender;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * user_number;
@property (nonatomic ,copy)NSString * user_enter_room_id;
@property (nonatomic ,copy)NSString * show_title;
@property (nonatomic ,copy)NSString * show_flg;


@property (nonatomic ,copy)NSString * room_cover;
@property (nonatomic ,copy)NSString * room_name;
@property (nonatomic ,copy)NSString * room_notice_word;
@property (nonatomic ,copy)NSString * verified_anchor;
@property (nonatomic ,copy)NSString * room_category;

@property (nonatomic ,copy)NSString * user_show_new;

@property (nonatomic ,assign)BOOL isWait;

@end

NS_ASSUME_NONNULL_END
