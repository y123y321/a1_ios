
#import "QYCLA_SearchTool.h"

static NSString * const qyParm_HISTORY_KEY = @"HISTORY_KEY";
static NSString * const qyParm_LEADERHISTORY_KEY = @"LEADERHISTORY_KEY";

@implementation QYCLA_SearchTool

+ (NSArray <NSString *> *)qyFunc_getHistory {
    
    NSData *data = [[NSUserDefaults standardUserDefaults] objectForKey:qyParm_HISTORY_KEY];
    return [NSKeyedUnarchiver unarchiveObjectWithData:data];
    
}

+ (void)qyFunc_deleteHistory {
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:@[]];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:qyParm_HISTORY_KEY];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

+ (void)qyFunc_storeHistory:(NSString *)qyParm_searchString {
    
    NSArray *array = [self qyFunc_getHistory];
    
    NSMutableArray *templeArray = [NSMutableArray arrayWithArray:array];
    
    
    for (NSString *history in array) {
        
        if ([history isEqualToString:qyParm_searchString]) {
            
            [templeArray removeObject:history];
        }
    }
    
    if (templeArray.count >= 10) {
        [templeArray removeLastObject];
    }
    
    [templeArray insertObject:qyParm_searchString atIndex:0];
    
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:[templeArray copy]];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:qyParm_HISTORY_KEY];
    [[NSUserDefaults standardUserDefaults] synchronize];
    
}


+ (NSArray <NSString *> *)qyFunc_getLeaderHistory {
    
    NSData *data = [[NSUserDefaults standardUserDefaults] objectForKey:qyParm_LEADERHISTORY_KEY];
    return [NSKeyedUnarchiver unarchiveObjectWithData:data];
    
}

+ (void)qyFunc_deleteLeaderHistory {
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:@[]];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:qyParm_LEADERHISTORY_KEY];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

+ (void)qyFunc_LeaderstoreHistory:(NSString *)qyParm_searchString {
    
    NSArray *array = [self qyFunc_getLeaderHistory];
    
    NSMutableArray *templeArray = [NSMutableArray arrayWithArray:array];
    
    
    for (NSString *history in array) {
        
        if ([history isEqualToString:qyParm_searchString]) {
            
            [templeArray removeObject:history];
        }
    }
    
    if (templeArray.count >= 10) {
        [templeArray removeLastObject];
    }
    
    [templeArray insertObject:qyParm_searchString atIndex:0];
    
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:[templeArray copy]];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:qyParm_LEADERHISTORY_KEY];
    [[NSUserDefaults standardUserDefaults] synchronize];
    
}

@end
