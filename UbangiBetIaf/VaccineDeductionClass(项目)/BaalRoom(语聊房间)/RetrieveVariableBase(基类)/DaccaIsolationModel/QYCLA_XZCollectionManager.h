
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZCollectionManager : NSObject

@property (copy, nonatomic) NSString *roomCover;
@property (copy, nonatomic) NSString *roomName;
@property (copy, nonatomic) NSString *roomId;
@property (assign, nonatomic) BOOL isCollection;
@property (assign, nonatomic) BOOL isNotRemind;

+ (QYCLA_XZCollectionManager *)qyFunc_getUserModelWithRoomId:(NSString *)roomId;
+ (void)qyFunc_storeUserModel:(QYCLA_XZCollectionManager *)qyParm_roomModel WithRoomId:(NSString *)roomId;

@end

NS_ASSUME_NONNULL_END
