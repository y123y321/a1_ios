

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MindModel : NSObject

@property (copy, nonatomic) NSString *user_id;
@property (copy, nonatomic) NSString *user_nickname;
@property (copy, nonatomic) NSString *user_avatar;

@property (copy, nonatomic) NSString *gu_user_id;
@property (copy, nonatomic) NSString *gu_user_nickname;
@property (copy, nonatomic) NSString *gu_user_avatar;

@property (copy, nonatomic) NSString *total_coin;

@property (assign, nonatomic) NSInteger index;

@end

NS_ASSUME_NONNULL_END
