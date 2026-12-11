
#import "QYCLA_UserRelationBaseCell.h"
#import "QYCLA_VoiceRoomAdminLayout.h"
NS_ASSUME_NONNULL_BEGIN


@interface QYCLA_VoiceRoomAdminCell : QYCLA_UserRelationBaseCell

@property (nonatomic, copy) void (^setAdminHandler)(void);

@end

NS_ASSUME_NONNULL_END
