
#import <Foundation/Foundation.h>
#import "WHC_ModelSqlite.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_TTAPPLogModel : NSObject<WHC_SqliteInfo>


@property(nonatomic, copy) NSString *action_str;

@property(nonatomic, copy) NSString *response;

@property(nonatomic, copy) NSString *action_time;

+ (NSString *)whc_SqliteVersion;


@end

NS_ASSUME_NONNULL_END
