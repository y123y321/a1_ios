
#import "QYCLA_UserRelationBaseCell.h"
#import "QYCLA_VoiceRoomOnlineLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomOnlineCell : QYCLA_UserRelationBaseCell
@property (nonatomic, assign) YZEUserRoleType qyParm_selfRoleType;
@property (nonatomic, copy) void (^qyParm_moreHandler)(void);


@end

NS_ASSUME_NONNULL_END
