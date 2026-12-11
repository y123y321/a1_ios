

#import <Foundation/Foundation.h>

@class XZUserListModel;
@class XZShareModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_RecentlyModel : NSObject




@property (nonatomic, strong) XZShareModel *share;



@property (nonatomic, strong) NSArray <XZUserListModel *> *user_list;

@end

@interface XZShareModel : NSObject




@property (nonatomic, copy) NSString *share_url_prefix;



@property (nonatomic, copy) NSString *share_content;



@property (nonatomic, copy) NSString *url;



@property (nonatomic, copy) NSString *share_image;



@property (nonatomic, copy) NSString *share_title;

@property (nonatomic, copy) NSString *invite_code;

@end


@interface XZUserListModel : NSObject




@property (nonatomic, copy) NSString *user_avatar;



@property (nonatomic, copy) NSString *invite_status;



@property (nonatomic, copy) NSString *user_charm_level;



@property (nonatomic, copy) NSString *user_nobility_flg;



@property (nonatomic, copy) NSString *user_rich_level;



@property (nonatomic, copy) NSString *user_gender;



@property (nonatomic, copy) NSString *user_nickname;



@property (nonatomic, copy) NSString *game_status;



@property (nonatomic, copy) NSString *user_frame_source;



@property (nonatomic, copy) NSString *user_number;



@property (nonatomic, copy) NSString *user_nobility_level;



@property (nonatomic, copy) NSString *user_nobility_source;



@property (nonatomic, copy) NSString *user_id;



@property (nonatomic, copy) NSString *user_online_flg;



@property (nonatomic, copy) NSString *user_avatar_frame;

@end

NS_ASSUME_NONNULL_END
