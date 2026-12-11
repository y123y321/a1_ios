

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    XZTagTypeRecommend,
    XZTagTypeMore,
    XZTagTypeAll,
    XZTagTypeHistory,
    XZTagTypeHot = 5
} XZTagType;

@interface XZTagModel : NSObject

@property (copy, nonatomic) NSString *short_posts_tag_id;

@property (copy, nonatomic) NSString *short_posts_tag_text;

@property (copy, nonatomic) NSString *short_posts_tag_bg;

@property (copy, nonatomic) NSString *short_posts_tag_image;

@property (copy, nonatomic) NSString *short_posts_tag_bg_image;


@property (copy, nonatomic) NSString *short_posts_num;

@property (copy, nonatomic) NSString *short_posts_tag_img;


@property (copy, nonatomic) NSString *posts_count;
@property (copy, nonatomic) NSString *short_posts_word;

@end


@interface WPostsMoodModel : NSObject

@property (copy, nonatomic) NSString *mood_id;
@property (copy, nonatomic) NSString *mood_word;
@property (copy, nonatomic) NSString *mood_icon;

@property(nonatomic, assign) BOOL isSelect;

@end


@interface QYCLA_TagViewModel : NSObject

+ (void)GetTagType:(XZTagType)tagType withKey:(NSString *)key qySucHandler:(void (^)(NSArray *arrData))successHandler;

+ (void)GetDynamicSuccessHandler:(void (^)(NSArray *arrData))successHandler;

+ (void)GetTagDetailWithID:(NSString *)tagId qySucHandler:(void (^)(XZTagModel *tagModel))successHandler;

+ (void)CreatTagWithTitle:(NSString *)content qySucHandler:(void (^)())successHandler;

+ (void)RemoveAllTagSuccessHandler:(void (^)())successHandler;
+ (void)CreatHotSuccessHandler:(void (^)(NSArray *titles, NSArray <NSDictionary *>*datas))successHandler;


+ (void)CreatLeaderHotSuccessHandler:(void (^)(NSArray *titles, NSArray <NSDictionary *>*datas))successHandler;


+ (void)qyFunc_PostsMoodConfigWithSuccessHandler:(void (^)(id responseObject))successHandler;

@end

NS_ASSUME_NONNULL_END
