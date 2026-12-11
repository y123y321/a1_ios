
static NSString * _Nullable const qyParm_MCO_INVITE_FRIEND_COUNT_DOWN_NOTIFICATION = @"YZE_INVITE_FRIEND_COUNT_DOWN_NOTIFICATION";

#import "QYCLA_UserRelationBaseCell.h"
#import "QYCLA_InviteFriendLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_InviteFriendCell : QYCLA_UserRelationBaseCell
@property (nonatomic, strong) NSIndexPath *indexPath;
@property (nonatomic, copy) void (^qyParm_inviteHandler)(NSIndexPath *indexPath);
@end

NS_ASSUME_NONNULL_END
