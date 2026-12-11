
#import <Foundation/Foundation.h>
#import "WHC_ModelSqlite.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BuriedPointModel : NSObject


@property(nonatomic, copy) NSString *app_id;
@property(nonatomic, copy) NSString *user_id;
@property(nonatomic, copy) NSString *user_create_time;

@property(nonatomic, copy) NSString *page_id;
@property(nonatomic, copy) NSString *rand;
@property(nonatomic, copy) NSString *action_time;

@property(nonatomic, copy) NSString *action_category;



+ (NSString *)whc_SqliteVersion;
@end

NS_ASSUME_NONNULL_END
