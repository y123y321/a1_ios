#import <UIKit/UIKit.h>
@class QYCLA_GameRoomBaseModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZGrabSingerBaseVC : UIViewController

@property (strong, nonatomic) QYCLA_GameRoomBaseModel *model;

@property (nonatomic, assign) BOOL qyParm_isHideNavBar;

- (void)loginOutZego;

@end

NS_ASSUME_NONNULL_END
