
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SearchTool : NSObject

+ (NSArray <NSString *> *)qyFunc_getHistory;

+ (void)qyFunc_storeHistory:(NSString *)qyParm_searchString;

+ (void)qyFunc_deleteHistory;



+ (NSArray <NSString *> *)qyFunc_getLeaderHistory;

+ (void)qyFunc_LeaderstoreHistory:(NSString *)qyParm_searchString;

+ (void)qyFunc_deleteLeaderHistory;



@end

NS_ASSUME_NONNULL_END
