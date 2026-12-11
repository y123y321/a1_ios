

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN


@class QYCLA_HomeCategoryModel;

@interface WQWHomeFollowRoomModel: NSObject
@property (nonatomic ,copy)NSString * user_avatar;

@property (nonatomic ,copy)NSString * room_cover;
@property (nonatomic ,copy)NSString * score;
@property (nonatomic ,copy)NSString * room_name;
@property (nonatomic ,copy)NSString * category_name;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * type;

@property (nonatomic ,copy)NSString * live_room_category_bg_image;

@property (nonatomic ,copy)NSString * room_category;
@property (nonatomic ,copy)NSString * room_welcome_word;

@end



@interface QYCLA_HomeFollowModel : NSObject
@property (nonatomic ,copy)NSArray<QYCLA_HomeCategoryModel *> * live_follow_user_room;
@property (nonatomic ,copy)NSArray<QYCLA_HomeCategoryModel *> * guess_you_like;
@property (nonatomic ,copy)NSArray<QYCLA_HomeCategoryModel *> * follow_room;
@property (nonatomic ,copy)NSString * has_follow_user;

@end

NS_ASSUME_NONNULL_END
