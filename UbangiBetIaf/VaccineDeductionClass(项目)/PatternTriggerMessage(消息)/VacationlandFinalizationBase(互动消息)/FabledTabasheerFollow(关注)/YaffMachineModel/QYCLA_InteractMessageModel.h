



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_InteractMessageModel : NSObject

@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *content;
@property (nonatomic, copy) NSString *type;
@property (nonatomic, assign) YZEAppTargetType targetType;
@property (nonatomic, copy) NSString *update_time;
@end

NS_ASSUME_NONNULL_END
