
#import "QYCLA_PrivateChatDetailBaseController.h"
#import "QYCLA_PrivateChatDetailBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MessagePrivateChatDetailController : QYCLA_PrivateChatDetailBaseController


@property (nonatomic, assign) BOOL qyParm_isDefaultVoice;
@property (nonatomic, copy) void (^qyParm_followHandler)(NSString *qyParm_isFollow);


@property (nonatomic, copy) void (^remarkHandler)(NSString *remark);
@end

NS_ASSUME_NONNULL_END
