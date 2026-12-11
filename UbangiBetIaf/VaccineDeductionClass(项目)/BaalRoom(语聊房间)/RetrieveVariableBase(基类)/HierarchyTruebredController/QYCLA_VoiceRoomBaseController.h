
#import <UIKit/UIKit.h>
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomBaseController : UIViewController<JPSuspensionEntranceProtocol>

@property (nonatomic, assign) BOOL qyParm_isHideNavBar;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

@property (nonatomic, assign) NSInteger currentPage;

- (CGRect)qyFunc_getHostSeatFrame ;
@end

NS_ASSUME_NONNULL_END
