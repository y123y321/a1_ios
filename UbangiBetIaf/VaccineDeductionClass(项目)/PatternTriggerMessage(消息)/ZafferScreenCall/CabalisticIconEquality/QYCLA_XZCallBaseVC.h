
#import <UIKit/UIKit.h>
#import "XZEnumHeader.h"
#import "QYCLA_JPSuspensionEntrance.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZCallBaseVC : UIViewController<JPSuspensionEntranceProtocol>

@property (assign, nonatomic) XZUserType qyParm_userType;

@property (assign, nonatomic) XZCallType callType;

@property (strong, nonatomic) QYCLA_UserModel *qyParm_userModel;

@property (copy, nonatomic) NSString *qyParm_match_call_id;


@property (nonatomic, assign) BOOL qyParm_isHideNavBar;

@end

NS_ASSUME_NONNULL_END
