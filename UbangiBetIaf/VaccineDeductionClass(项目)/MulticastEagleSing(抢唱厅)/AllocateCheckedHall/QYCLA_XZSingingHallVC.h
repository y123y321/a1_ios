
#import <UIKit/UIKit.h>
#import "QYCLA_JPSuspensionEntrance.h"

@class QYCLA_GameRoomBaseModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSingingHallVC : UIViewController<JPSuspensionEntranceProtocol>

@property (strong, nonatomic) QYCLA_GameRoomBaseModel *model;

@property (nonatomic, assign) BOOL qyParm_isHideNavBar;

@end

NS_ASSUME_NONNULL_END
