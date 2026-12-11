
#import "QYCLA_UserRelationRefreshBaseController.h"
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomAddController : QYCLA_UserRelationBaseController
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, assign) BOOL qyParm_haveOperated;
@property (nonatomic, strong) void (^qyParm_updateHandler)(void);

- (NSString *)qyFunc_addLocationType;


@end

NS_ASSUME_NONNULL_END
