
#import <Foundation/Foundation.h>
#import "QYCLA_VoiceRoomBaseController.h"


@interface QYCLA_VoiceRoomTool : NSObject


+ (void)qyFunc_userEnterRoomWithCurrentController:(UIViewController *)currentVC   room_id:(NSString *)room_id room_password:(NSString *)room_password qySucHandler:(void (^)(void))qySucHandler ;


+ (void)qyFunc_userEnterRoomWithCurrentController:(UIViewController *)currentVC inviteUserId:(NSString *)inviteUserId room_id:(NSString *)room_id room_password:(NSString *)room_password qySucHandler:(void (^)(QYCLA_VoiceRoomBaseModel *qyParm_baseModel))qySucHandler;
+ (void)qyFunc_leaveRoomWithSuccessHandler:(void (^)(void))successHandle;
+ (void)qyFunc_leaveRoomWithSuccessHandler:(void (^)(void))qySucHandler needRequest:(BOOL)needRequest;



+ (void)qyFunc_closeSuspension;
+ (void)qyFunc_closeSuspensionWithSuccessHandler:(void (^)(void))qySucHandler;
+ (void)qyFunc_closeSuspensionWithSuccessHandler:(void (^)(void))qySucHandler needRequest:(BOOL)needRequest;


@end


