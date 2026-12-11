

#import <Foundation/Foundation.h>
#import "QYCLA_GameRoomModel.h"
#import "QYCLA_GameRoomBaseModel.h"
#import "QYCLA_RecentlyModel.h"
#import <ShareSDKExtension/ShareSDK+Extension.h>

typedef enum : NSUInteger {
    XZGrabSingTypeHall,
    XZGrabSingTypeCreate,
    XZGrabSingTypeFastmatch,
    XZGrabSingTypeProfile,
    XZGrabSingTypeShare, 
    XZGrabSingTypeReturn
} XZGrabSingType;


#define XZSharedMusicRoom [QYCLA_GrabSingViewModel sharedMusicRoom]

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GrabSingViewModel : NSObject

+ (instancetype)sharedMusicRoom;

@property (copy, nonatomic) NSString *roomId;

+ (void)CreatMatchRoomSuccessHandler:(void (^)(id result))successHandler;

+ (void)GetaTeamRoomListPage:(NSInteger)page url:(NSString *)url qySucHandler:(void (^)(NSArray *arrData,NSString *rule_href))successHandler tableView:(UITableView *)tableView;

+ (void)GoTeamRoomWithRoomId:(NSString *)roomId type:(XZGrabSingType)type qySucHandler:(void (^)(NSArray *arrData))successHandler;

+ (void)GoGameRoomId:(NSString *)roomId InvitationCode:(NSString *)invitationCode enter_type:(NSString *)enter_type qySucHandler:(void (^)(id model))successHandler;

+ (void)GetGameUserStatusGameId:(NSString *)gameId qySucHandler:(void (^)(id model))successHandler;

+ (void)readyActionWithType:(BOOL)isReady qySucHandler:(void (^)(NSArray *arrData))successHandler;

+ (void)exitTeamRoomSuccessHandler:(void (^)())successHandler;
+ (void)exitGameRoomSuccessHandler:(void (^)())successHandler;
+ (void)leaveGameRoomSuccessHandler:(void (^)())successHandler ;
+ (void)QuickStartFastSuccessHandler:(void (^)(id model))successHandler;



+ (void)NewQuickStartFastSuccessHandler:(void (^)(id model))successHandler;

+ (void)teamLeaveSeatSuccessHandler:(void (^)(id _Nonnull model))successHandler;
+ (void)teamEnterSeatSuccessHandler:(void (^)(id _Nonnull model))successHandler;

+ (void)StartGameSuccessHandler:(void (^)(id _Nonnull))successHandler;

+ (void)BegainStartSuccessHandler:(void (^)(id _Nonnull))successHandler;

+ (void)cannleFastSuccessHandler:(void (^)(id model))successHandler;

+ (void)GrabSingQuestion_id:(NSString *)question_id qySucHandler:(void (^)(id _Nonnull))successHandler;

+ (void)RemoveTeamUserId:(NSString *)userId qySucHandler:(void (^)(NSArray *arrData))successHandler;

+ (void)GetInvitationListPage:(NSInteger)page type:(NSString *)type qySucHandler:(void (^)(QYCLA_RecentlyModel *model))successHandler tableView:(UITableView *)tableView;

+ (void)GetOnlookerListPage:(NSInteger)page gameId:(nonnull NSString *)gameId  qySucHandler:(void (^)(NSArray *wgList))successHandler tableView:(UITableView *)tableView isTeam:(BOOL)isTeam;

+ (void)SendInvitationWithUserId:(NSString *)userId qySucHandler:(void (^)(id model))successHandler;

+ (void)ShareTextPlatform:(SSDKPlatformType)platform text:(NSString *)text qySucHandler:(void (^)(SSDKPlatformType type))successHandler;

+ (void)GetCodeTeamId:(NSString *)teamId UserId:(NSString *)userId invite:(NSString *)invite qySucHandler:(void (^)(NSDictionary *dict))successHandler;

+ (void)GetGameEndRankListWithGame_id:(NSString *)game_id qySucHandler:(void (^)(NSArray *game_user, XZRoomUserInfoModel *myRank, NSDictionary *data))successHandler;

+ (void)showCardWithUserId:(NSString *)userId qySucHandler:(void (^)(NSDictionary *d))successHandler;

+ (void)LockWheatWithUserId:(NSString *)userId type:(BOOL)type qySucHandler:(void (^)(NSDictionary *d))successHandler;

+ (void)AddSingerId:(NSString *)SingerId qySucHandler:(void (^)(NSDictionary *d))successHandler;

+ (void)BegainHeartbeatGameId:(NSString *)gameId type:(NSString *)type;


+ (void)ListBegainHeartbeatType:(NSString *)type;


+ (void)checkSelfISRoom;

NS_ASSUME_NONNULL_END

@end
