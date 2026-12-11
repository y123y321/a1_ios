
#import <Foundation/Foundation.h>

typedef enum : NSUInteger {
    PointPat,
    PointFindSing,
    PointFindGame,
    PointMusicQuickMatch,
    PointGameQuickOrder,
    PointMineParty,
    PointHostAuthentication,
    PointFrontPage,
    PointConfession_1,
    PointConfession_2
} PointType;

typedef enum : NSUInteger {
    PointRoomPopupWindow,
    PointRoomRecommend,
    PointRoomTable,
    PointRoomFriendEnter,
    PointRoomPageEnter,
    PointRoomBannerEnter,
    PointRoomInviteEnter,
    PointRoomRankListEnter,
    PointRoomPushEnter,
} PointRoomType;


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BuriedPointTool : NSObject


+ (void)insertPointType:(PointType)type;
+ (void)insertPointRoomType:(PointRoomType)type;


+ (NSString *)returnDataBaseLocalPath;
+ (void)uploadPointData;

+ (void)insertData:(NSString *)str;
+ (void)insertPointData:(NSString *)pageId isLeave:(BOOL)isLeave;

@end

NS_ASSUME_NONNULL_END
