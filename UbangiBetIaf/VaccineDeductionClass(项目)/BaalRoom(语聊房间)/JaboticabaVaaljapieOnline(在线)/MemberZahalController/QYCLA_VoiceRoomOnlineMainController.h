
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomOnlineMainController : UIViewController

@property (nonatomic, strong) void (^qyParm_onlineCountHandler)(void);

- (void)qyFunc_viewDidAppear;

- (void)qyFunc_setOnlineControllerDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;


@end

NS_ASSUME_NONNULL_END
