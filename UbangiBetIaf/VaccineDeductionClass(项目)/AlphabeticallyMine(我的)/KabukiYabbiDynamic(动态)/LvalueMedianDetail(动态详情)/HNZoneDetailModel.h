

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class HNZoneModel, HNZoneDetailLikeModel, HNZoneDetailCommentListModel, HNZoneDetailGiftModel;
@interface HNZoneDetailModel : NSObject

@property (nonatomic, strong) HNZoneModel *posts_detail;
@property (nonatomic, copy) NSString *is_collect;
@property (nonatomic, copy) NSString *is_like;

@property (nonatomic, copy) NSString *is_like_user;
@property (nonatomic, copy) NSString *is_report;
@property (nonatomic, strong) NSArray <HNZoneDetailLikeModel *> *like_list;
@property (nonatomic, strong) NSArray <HNZoneDetailGiftModel *> *gift_list;
@property (nonatomic, strong) HNZoneDetailCommentListModel *first_comment_page;

@end

@interface HNZoneDetailCommentsModel : NSObject
@property (nonatomic, copy) NSString *user_avatar;

@property (nonatomic, copy) NSString *user_birth; 
@property (nonatomic, copy) NSString *user_age;

@property (nonatomic, strong) NSString *user_gender;

@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_charm_level;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *comment_like_num;
@property (nonatomic, assign) BOOL comment_like_id;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *comment_id;;
@property (nonatomic, copy) NSString *show_reply_user_nickname;
@property (nonatomic, copy) NSString *show_reply_content;
@property (nonatomic, copy) NSString *comment_content;
@property (nonatomic, copy) NSString *reply_num;
@property (nonatomic, copy) NSString *create_time;
@property (nonatomic, copy) NSString *user_is_member;

@end

@interface HNZoneDetailCommentListModel : NSObject
@property (nonatomic, strong) NSArray *items;



@end

@interface HNZoneDetailLikeModel : NSObject
@property (nonatomic, copy) NSString *like_id;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@end

@interface HNZoneDetailGiftModel : NSObject
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@end

NS_ASSUME_NONNULL_END
