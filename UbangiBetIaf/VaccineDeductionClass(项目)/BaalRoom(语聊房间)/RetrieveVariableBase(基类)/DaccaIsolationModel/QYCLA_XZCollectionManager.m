
#import "QYCLA_XZCollectionManager.h"

@implementation QYCLA_XZCollectionManager

YYCodingImplementation;

+ (QYCLA_XZCollectionManager *)qyFunc_getUserModelWithRoomId:(NSString *)roomId {
    NSData *data = [[NSUserDefaults standardUserDefaults] objectForKey:roomId];
    return [NSKeyedUnarchiver unarchiveObjectWithData:data];
}

+ (void)qyFunc_storeUserModel:(QYCLA_XZCollectionManager *)qyParm_roomModel WithRoomId:(NSString *)roomId {
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:qyParm_roomModel];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:roomId];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

@end
